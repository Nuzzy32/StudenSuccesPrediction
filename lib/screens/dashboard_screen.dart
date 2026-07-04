import 'package:flutter/material.dart';
import '../theme/premium_theme.dart';
import '../widgets/double_bezel_card.dart';
import '../models/predictor.dart';

class DashboardScreen extends StatelessWidget {
  final Predictor predictor;

  const DashboardScreen({super.key, required this.predictor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent, // Allow radial glows from background
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(
            PremiumTheme.space24,
            PremiumTheme.space24,
            PremiumTheme.space24,
            PremiumTheme.space48 + 80, // Padding to avoid floating bottom nav bar
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Eyebrow & Page Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                decoration: BoxDecoration(
                  color: PremiumTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(30.0),
                  border: Border.all(
                    color: PremiumTheme.primary.withOpacity(0.2),
                    width: 1.0,
                  ),
                ),
                child: Text(
                  'ACADEMIC INTELLIGENCE HUB',
                  style: PremiumTheme.labelMicro.copyWith(
                    color: PremiumTheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: PremiumTheme.space12),
              Text(
                'Student Analytics',
                style: PremiumTheme.display,
              ),
              const SizedBox(height: PremiumTheme.space8),
              Text(
                'Monitor risk profiles, predict academic failure, and optimize student success models.',
                style: PremiumTheme.bodyMedium,
              ),
              const SizedBox(height: PremiumTheme.space32),

              // 2. Bento Grid Metrics
              Row(
                children: [
                  Expanded(
                    flex: 6,
                    child: DoubleBezelCard(
                      outerRadius: 20.0,
                      innerPadding: 16.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DATASET SIZE',
                            style: PremiumTheme.labelMicro,
                          ),
                          const SizedBox(height: PremiumTheme.space8),
                          Text(
                            '4,424',
                            style: PremiumTheme.headingLarge.copyWith(
                              fontSize: 28.0,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: PremiumTheme.space4),
                          Text(
                            'Undergrad records',
                            style: PremiumTheme.bodyMedium.copyWith(fontSize: 12.0),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: PremiumTheme.space12),
                  Expanded(
                    flex: 5,
                    child: DoubleBezelCard(
                      outerRadius: 20.0,
                      innerPadding: 16.0,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TRANSFORMER F1',
                            style: PremiumTheme.labelMicro,
                          ),
                          const SizedBox(height: PremiumTheme.space8),
                          Text(
                            '71.74%',
                            style: PremiumTheme.headingLarge.copyWith(
                              fontSize: 28.0,
                              color: PremiumTheme.accentCyan,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: PremiumTheme.space4),
                          Text(
                            'Advanced model F1',
                            style: PremiumTheme.bodyMedium.copyWith(fontSize: 12.0),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: PremiumTheme.space12),
              DoubleBezelCard(
                outerRadius: 20.0,
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'DNN ACCURACY',
                            style: PremiumTheme.labelMicro,
                          ),
                          const SizedBox(height: PremiumTheme.space4),
                          Text(
                            '69.75%',
                            style: PremiumTheme.headingLarge.copyWith(
                              fontSize: 24.0,
                              color: PremiumTheme.primary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      width: 1.0,
                      height: 40.0,
                      color: PremiumTheme.cardBorder,
                    ),
                    const SizedBox(width: PremiumTheme.space16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'MODEL RUNTIME',
                            style: PremiumTheme.labelMicro,
                          ),
                          const SizedBox(height: PremiumTheme.space4),
                          Text(
                            '<0.2 ms',
                            style: PremiumTheme.headingLarge.copyWith(
                              fontSize: 24.0,
                              color: PremiumTheme.success,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: PremiumTheme.space24),

              // 3. Class Distribution Visual Section
              Text(
                'Cohort Class Distribution',
                style: PremiumTheme.headingMedium,
              ),
              const SizedBox(height: PremiumTheme.space12),
              DoubleBezelCard(
                outerRadius: 20.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Segmented Ratio Bar
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10.0),
                      child: SizedBox(
                        height: 20.0,
                        child: Row(
                          children: [
                            // Graduate (50%)
                            Expanded(
                              flex: 50,
                              child: Container(
                                color: PremiumTheme.success,
                                child: const Center(
                                  child: Text(
                                    '50%',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Enrolled (18%)
                            Expanded(
                              flex: 18,
                              child: Container(
                                color: PremiumTheme.warning,
                                child: const Center(
                                  child: Text(
                                    '18%',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            // Dropout (32%)
                            Expanded(
                              flex: 32,
                              child: Container(
                                color: PremiumTheme.danger,
                                child: const Center(
                                  child: Text(
                                    '32%',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.0,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: PremiumTheme.space16),
                    // Legend details
                    _buildLegendItem(
                      color: PremiumTheme.success,
                      title: 'Graduate (2,209 students)',
                      description: 'Students who successfully completed their degree.',
                    ),
                    const Divider(color: PremiumTheme.dividerColor, height: 16.0),
                    _buildLegendItem(
                      color: PremiumTheme.warning,
                      title: 'Enrolled (794 students)',
                      description: 'Students currently active and completing coursework.',
                    ),
                    const Divider(color: PremiumTheme.dividerColor, height: 16.0),
                    _buildLegendItem(
                      color: PremiumTheme.danger,
                      title: 'Dropout (1,421 students)',
                      description: 'Students who left the institution before graduation.',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: PremiumTheme.space24),

              // 4. Matrix Evaluation Overview
              Text(
                'Performance Validation',
                style: PremiumTheme.headingMedium,
              ),
              const SizedBox(height: PremiumTheme.space12),
              DoubleBezelCard(
                outerRadius: 20.0,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CONFUSION MATRIX CONFIDENCE',
                      style: PremiumTheme.labelMicro,
                    ),
                    const SizedBox(height: PremiumTheme.space12),
                    Row(
                      children: [
                        _buildConfusionMatrixCell(
                          title: 'True Graduate',
                          percentage: '91.2%',
                          color: PremiumTheme.success,
                        ),
                        const SizedBox(width: PremiumTheme.space8),
                        _buildConfusionMatrixCell(
                          title: 'True Dropout',
                          percentage: '83.4%',
                          color: PremiumTheme.danger,
                        ),
                        const SizedBox(width: PremiumTheme.space8),
                        _buildConfusionMatrixCell(
                          title: 'True Enrolled',
                          percentage: '41.2%',
                          color: PremiumTheme.warning,
                        ),
                      ],
                    ),
                    const SizedBox(height: PremiumTheme.space12),
                    Text(
                      'Note: Stratified SMOTE over-sampling helps increase minority class performance on Enrolled and Dropout categories during neural training.',
                      style: PremiumTheme.bodyMedium.copyWith(
                        fontSize: 12.0,
                        color: PremiumTheme.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLegendItem({
    required Color color,
    required String title,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(top: 4.0),
          width: 12.0,
          height: 12.0,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4.0),
          ),
        ),
        const SizedBox(width: PremiumTheme.space12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: PremiumTheme.bodyLarge.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14.0,
                ),
              ),
              const SizedBox(height: 2.0),
              Text(
                description,
                style: PremiumTheme.bodyMedium.copyWith(fontSize: 12.0),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildConfusionMatrixCell({
    required String title,
    required String percentage,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(PremiumTheme.space12),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.015),
          borderRadius: BorderRadius.circular(12.0),
          border: Border.all(
            color: Colors.white.withOpacity(0.04),
            width: 1.0,
          ),
        ),
        child: Column(
          children: [
            Text(
              title,
              style: PremiumTheme.labelMicro.copyWith(fontSize: 9.0),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: PremiumTheme.space8),
            Text(
              percentage,
              style: PremiumTheme.headingMedium.copyWith(
                color: color,
                fontSize: 18.0,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: PremiumTheme.space4),
            Text(
              'Prediction recall',
              style: PremiumTheme.bodyMedium.copyWith(
                fontSize: 10.0,
                color: PremiumTheme.textMuted,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
