import pandas as pd
import numpy as np
from sklearn.model_selection import train_test_split
from sklearn.preprocessing import StandardScaler, LabelEncoder
from sklearn.metrics import accuracy_score, precision_score, recall_score, f1_score, confusion_matrix
import tensorflow as tf
from tensorflow.keras.models import Sequential, Model
from tensorflow.keras.layers import Dense, ReLU, Flatten, Dropout, Input, Softmax, LayerNormalization, MultiHeadAttention
import matplotlib.pyplot as plt
import seaborn as sns
import os
import random

# Mengunci Random Seed agar output selalu konsisten (reproducible)
seed_value = 42
os.environ['PYTHONHASHSEED'] = str(seed_value)
random.seed(seed_value)
np.random.seed(seed_value)
tf.random.set_seed(seed_value)

print("Memulai proses Machine Learning Pipeline...")

# 1. Input Data
data_path = "data.csv"
df = pd.read_csv(data_path, sep=";")
print(f"Data awal dimuat: {df.shape}")

# 2. Preprocessing & Transformation
selected_features = [
    'Course',
    'Daytime/evening attendance\t',
    'Age at enrollment',
    'Gender',
    'Displaced',
    'Debtor',
    'Tuition fees up to date',
    'Scholarship holder',
    'Admission grade',
    'Curricular units 1st sem (approved)',
    'Curricular units 1st sem (grade)',
    'Curricular units 2nd sem (approved)',
    'Curricular units 2nd sem (grade)',
    'International'
]
target_col = 'Target'

df = df[selected_features + [target_col]].dropna()

# Membersihkan data string yang korup (misal format angka '13.428.571.428.571.400' dari Excel)
def fix_corrupted_floats(x):
    if isinstance(x, str) and x.count('.') > 1:
        parts = x.split('.')
        return float(parts[0] + '.' + ''.join(parts[1:]))
    return x

for col in selected_features:
    df[col] = df[col].apply(fix_corrupted_floats).astype(float)

label_encoder = LabelEncoder()
df[target_col] = label_encoder.fit_transform(df[target_col])
print("Kelas target:", label_encoder.classes_)

X = df[selected_features].values
y = df[target_col].values

scaler = StandardScaler()
X_scaled = scaler.fit_transform(X)

# 3. Data Splitting (80% Train, 10% Val, 10% Test)
X_train, X_temp, y_train, y_temp = train_test_split(X_scaled, y, test_size=0.2, random_state=42, stratify=y)
X_val, X_test, y_val, y_test = train_test_split(X_temp, y_temp, test_size=0.5, random_state=42, stratify=y_temp)

# pyrefly: ignore [missing-import]
from imblearn.over_sampling import SMOTE
smote = SMOTE(random_state=42)
X_train, y_train = smote.fit_resample(X_train, y_train)

print(f"Ukuran Data (Setelah SMOTE) - Train: {X_train.shape}, Val: {X_val.shape}, Test: {X_test.shape}")

num_classes = len(np.unique(y))
input_dim = X_train.shape[1]

# 4. Pelatihan Model Paralel

# Model 1: Baseline (DNN)
print("\n--- Training Baseline Model (DNN) ---")
model_dnn = Sequential([
    Input(shape=(input_dim,)),
    Dense(64, activation='relu'),
    Dense(32, activation='relu'),
    Dense(16, activation='relu'),
    Dense(num_classes, activation='softmax')
])
model_dnn.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])
history_dnn = model_dnn.fit(X_train, y_train, validation_data=(X_val, y_val), epochs=40, batch_size=32, verbose=1)

# Model 2: Advanced Model (Tabular Transformer)
print("\n--- Training Advanced Model (Tabular Transformer) ---")
inputs_C = Input(shape=(input_dim,))
x = tf.keras.layers.Reshape((input_dim, 1))(inputs_C)
x = Dense(16)(x) 
attn_out = MultiHeadAttention(num_heads=4, key_dim=16)(x, x)
x = LayerNormalization()(x + attn_out)
x = Flatten()(x)
x = Dense(64, activation='relu')(x)
x = Dropout(0.3)(x)
x = Dense(32, activation='relu')(x)
outputs_C = Dense(num_classes, activation='softmax')(x)

model_transformer = Model(inputs_C, outputs_C)
model_transformer.compile(optimizer='adam', loss='sparse_categorical_crossentropy', metrics=['accuracy'])
history_transformer = model_transformer.fit(X_train, y_train, validation_data=(X_val, y_val), epochs=40, batch_size=32, verbose=1)

# 5. Evaluasi & Komparasi Model
def evaluate_model(model, X_t, y_t, model_name):
    y_pred_prob = model.predict(X_t)
    y_pred = np.argmax(y_pred_prob, axis=1)
    
    acc = accuracy_score(y_t, y_pred)
    prec = precision_score(y_t, y_pred, average='weighted')
    rec = recall_score(y_t, y_pred, average='weighted')
    f1 = f1_score(y_t, y_pred, average='weighted')
    
    print(f"\n{model_name} Evaluation Metrics:")
    print(f"Accuracy : {acc:.4f}")
    print(f"Precision: {prec:.4f}")
    print(f"Recall   : {rec:.4f}")
    print(f"F1-Score : {f1:.4f}")
    return acc, f1, y_pred

acc_dnn, f1_dnn, y_pred_dnn = evaluate_model(model_dnn, X_test, y_test, "Baseline (DNN)")
acc_trans, f1_trans, y_pred_trans = evaluate_model(model_transformer, X_test, y_test, "Advanced (Tabular Transformer)")

# Visualisasi dan Penyimpanan
os.makedirs("output_visualisasi", exist_ok=True)

# Plot Accuracy
plt.figure(figsize=(12, 5))
plt.subplot(1, 2, 1)
plt.plot(history_dnn.history['accuracy'], label='DNN Train Acc')
plt.plot(history_dnn.history['val_accuracy'], label='DNN Val Acc')
plt.plot(history_transformer.history['accuracy'], label='Transformer Train Acc')
plt.plot(history_transformer.history['val_accuracy'], label='Transformer Val Acc')
plt.title('Model Accuracy')
plt.ylabel('Accuracy')
plt.xlabel('Epoch')
plt.legend()

# Plot Loss
plt.subplot(1, 2, 2)
plt.plot(history_dnn.history['loss'], label='DNN Train Loss')
plt.plot(history_dnn.history['val_loss'], label='DNN Val Loss')
plt.plot(history_transformer.history['loss'], label='Transformer Train Loss')
plt.plot(history_transformer.history['val_loss'], label='Transformer Val Loss')
plt.title('Model Loss')
plt.ylabel('Loss')
plt.xlabel('Epoch')
plt.legend()

plt.tight_layout()
plt.savefig("output_visualisasi/model_performance.png")
print("Grafik performa disimpan di output_visualisasi/model_performance.png")

# Tentukan Model Terbaik
best_model = None
best_model_name = ""
if f1_trans > f1_dnn:
    best_model = model_transformer
    best_model_name = "Advanced (Tabular Transformer)"
    best_y_pred = y_pred_trans
else:
    best_model = model_dnn
    best_model_name = "Baseline (DNN)"
    best_y_pred = y_pred_dnn
    
print(f"\nModel Terbaik Berdasarkan F1-Score: {best_model_name}")

# Confusion Matrix
cm = confusion_matrix(y_test, best_y_pred)
plt.figure(figsize=(6, 5))
sns.heatmap(cm, annot=True, fmt='d', cmap='Blues', 
            xticklabels=label_encoder.classes_, 
            yticklabels=label_encoder.classes_)
plt.title(f'Confusion Matrix - {best_model_name}')
plt.ylabel('True Label')
plt.xlabel('Predicted Label')
plt.tight_layout()
plt.savefig("output_visualisasi/confusion_matrix.png")
print("Confusion Matrix disimpan di output_visualisasi/confusion_matrix.png")

# 6. Output & Export ke TFLite
converter = tf.lite.TFLiteConverter.from_keras_model(best_model)
converter.optimizations = [tf.lite.Optimize.DEFAULT]

# Mengizinkan operasi Select TF (diperlukan untuk Transformer Layer)
converter.target_spec.supported_ops = [
    tf.lite.OpsSet.TFLITE_BUILTINS, 
    tf.lite.OpsSet.SELECT_TF_OPS
]

tflite_model = converter.convert()

with open('best_model.tflite', 'wb') as f:
    f.write(tflite_model)
    
print("Model diekspor ke best_model.tflite")
print("Selesai!")
