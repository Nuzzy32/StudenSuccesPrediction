import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/services.dart' show rootBundle;

class PredictionResult {
  final String predictedClass;
  final double confidence;
  final Map<String, double> probabilities;

  PredictionResult({
    required this.predictedClass,
    required this.confidence,
    required this.probabilities,
  });

  @override
  String toString() {
    return 'PredictionResult(predictedClass: $predictedClass, confidence: ${confidence.toStringAsFixed(2)}, probabilities: $probabilities)';
  }
}

class Predictor {
  bool _isLoaded = false;
  bool get isLoaded => _isLoaded;

  late List<String> _classes;
  late List<String> _features;
  late List<double> _mean;
  late List<double> _scale;

  // We store weights as List<List<double>> (inputDim x outputDim)
  // biases as List<double>
  final List<List<List<double>>> _weights = [];
  final List<List<double>> _biases = [];
  final List<String> _activations = [];

  List<String> get features => _features;
  List<String> get classes => _classes;

  /// Loads the model weights and scaler statistics from the JSON asset.
  Future<void> loadModel() async {
    if (_isLoaded) return;
    try {
      final jsonString = await rootBundle.loadString('assets/dnn_model.json');
      final Map<String, dynamic> data = jsonDecode(jsonString);

      // Parse metadata
      _classes = List<String>.from(data['classes']);
      _features = List<String>.from(data['features']);

      // Parse scaler
      final Map<String, dynamic> scaler = data['scaler'];
      _mean = List<double>.from(scaler['mean'].map((x) => x.toDouble()));
      _scale = List<double>.from(scaler['scale'].map((x) => x.toDouble()));

      // Parse layers
      final List<dynamic> layers = data['layers'];
      for (var layerData in layers) {
        // Parse weights: shape inputDim x outputDim
        final List<dynamic> wRaw = layerData['weights'];
        final List<List<double>> w = wRaw.map((row) {
          return List<double>.from(row.map((val) => val.toDouble()));
        }).toList();

        // Parse biases
        final List<dynamic> bRaw = layerData['biases'];
        final List<double> b = List<double>.from(bRaw.map((val) => val.toDouble()));

        _weights.add(w);
        _biases.add(b);
        _activations.add(layerData['activation']);
      }

      _isLoaded = true;
      print('Neural network model weights loaded successfully.');
    } catch (e) {
      print('Error loading neural network model: $e');
      rethrow;
    }
  }

  /// Predicts the class based on input values.
  /// Map keys should match the exact feature names in [_features].
  PredictionResult predict(Map<String, double> inputs) {
    if (!_isLoaded) {
      throw StateError('Model is not loaded. Call loadModel() first.');
    }

    // 1. Arrange raw inputs in the correct feature order
    final List<double> rawInput = List.filled(_features.length, 0.0);
    for (int i = 0; i < _features.length; i++) {
      final featureName = _features[i];
      if (!inputs.containsKey(featureName)) {
        throw ArgumentError('Missing required feature input: "$featureName"');
      }
      rawInput[i] = inputs[featureName]!;
    }

    // 2. Standardize features: x_scaled = (x - mean) / scale
    final List<double> scaledInput = List.filled(_features.length, 0.0);
    for (int i = 0; i < _features.length; i++) {
      scaledInput[i] = (rawInput[i] - _mean[i]) / _scale[i];
    }

    // 3. Forward pass through network layers
    List<double> currentActivations = scaledInput;

    for (int l = 0; l < _weights.length; l++) {
      final List<List<double>> W = _weights[l];
      final List<double> b = _biases[l];
      final String activation = _activations[l];

      final int inputDim = W.length;
      final int outputDim = b.length;

      // Compute dot product and add bias: logits[j] = sum(currentActivations[k] * W[k][j]) + b[j]
      final List<double> logits = List.filled(outputDim, 0.0);
      for (int j = 0; j < outputDim; j++) {
        double sum = 0.0;
        for (int k = 0; k < inputDim; k++) {
          sum += currentActivations[k] * W[k][j];
        }
        logits[j] = sum + b[j];
      }

      // Apply activation function
      if (activation == 'relu') {
        currentActivations = List.filled(outputDim, 0.0);
        for (int j = 0; j < outputDim; j++) {
          currentActivations[j] = math.max(0.0, logits[j]);
        }
      } else if (activation == 'softmax') {
        currentActivations = _softmax(logits);
      } else {
        // Linear/Default
        currentActivations = logits;
      }
    }

    // 4. Extract outputs and match to classes
    final Map<String, double> probs = {};
    String predictedClass = '';
    double maxProb = -1.0;

    for (int i = 0; i < _classes.length; i++) {
      final className = _classes[i];
      final prob = currentActivations[i];
      probs[className] = prob;

      if (prob > maxProb) {
        maxProb = prob;
        predictedClass = className;
      }
    }

    return PredictionResult(
      predictedClass: predictedClass,
      confidence: maxProb,
      probabilities: probs,
    );
  }

  /// Calculates stable Softmax activations for a list of logits.
  List<double> _softmax(List<double> logits) {
    // Subtract max logit for numerical stability (prevents overflow)
    final double maxLogit = logits.reduce(math.max);
    
    double sum = 0.0;
    final List<double> expValues = List.filled(logits.length, 0.0);
    for (int i = 0; i < logits.length; i++) {
      final double expVal = math.exp(logits[i] - maxLogit);
      expValues[i] = expVal;
      sum += expVal;
    }

    final List<double> probabilities = List.filled(logits.length, 0.0);
    for (int i = 0; i < logits.length; i++) {
      probabilities[i] = expValues[i] / sum;
    }

    return probabilities;
  }
}
