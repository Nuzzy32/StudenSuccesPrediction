import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/premium_theme.dart';
import '../widgets/double_bezel_card.dart';
import '../widgets/interactive_button.dart';
import '../models/predictor.dart';

class PredictionScreen extends StatefulWidget {
  final Predictor predictor;

  const PredictionScreen({super.key, required this.predictor});

  @override
  State<PredictionScreen> createState() => _PredictionScreenState();
}

class _PredictionScreenState extends State<PredictionScreen> {
  int _currentStep = 0;
  final int _totalSteps = 3;
  bool _calculating = false;

  // Form Field State Values
  double _course = 9500; // Default: Nursing
  double _daytimeEvening = 1; // 1: Daytime, 0: Evening
  double _ageAtEnrollment = 20.0;
  double _gender = 0; // 0: Female, 1: Male
  double _displaced = 0; // 0: No, 1: Yes
  double _debtor = 0; // 0: No, 1: Yes
  double _tuitionFeesUpToDate = 1; // 1: Yes, 0: No
  double _scholarshipHolder = 0; // 0: No, 1: Yes
  double _admissionGrade = 120.0;
  double _sem1Approved = 5.0;
  double _sem1Grade = 12.0;
  double _sem2Approved = 5.0;
  double _sem2Grade = 12.0;
  double _international = 0; // 0: No, 1: Yes

  final Map<double, String> _coursesMap = {
    33: 'Biofuel Production Technologies',
    171: 'Animation and Multimedia Design',
    8014: 'Social Service (Evening)',
    9003: 'Agronomy',
    9070: 'Communication Design',
    9085: 'Veterinary Nursing',
    9119: 'Informatics Engineering',
    9130: 'Journalism and Communication',
    9147: 'Management',
    9238: 'Social Service',
    9254: 'Tourism',
    9500: 'Nursing',
    9556: 'Oral Hygiene',
    9670: 'Management (Evening)',
    9773: 'Dental Hygiene',
    9853: 'Basic Education',
    9991: 'Equiniculture',
  };

  void _nextStep() {
    if (_currentStep < _totalSteps - 1) {
      setState(() {
        _currentStep++;
      });
    } else {
      _runPrediction();
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() {
        _currentStep--;
      });
    }
  }

  void _runPrediction() {
    setState(() {
      _calculating = true;
    });

    // Simulate short network delay for premium feel
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _calculating = false;
      });

      // Prepare inputs map
      final Map<String, double> inputs = {
        'Course': _course,
        'Daytime/evening attendance\t': _daytimeEvening,
        'Age at enrollment': _ageAtEnrollment,
        'Gender': _gender,
        'Displaced': _displaced,
        'Debtor': _debtor,
        'Tuition fees up to date': _tuitionFeesUpToDate,
        'Scholarship holder': _scholarshipHolder,
        'Admission grade': _admissionGrade,
        'Curricular units 1st sem (approved)': _sem1Approved,
        'Curricular units 1st sem (grade)': _sem1Grade,
        'Curricular units 2nd sem (approved)': _sem2Approved,
        'Curricular units 2nd sem (grade)': _sem2Grade,
        'International': _international,
      };

      final result = widget.predictor.predict(inputs);
      _showResultDialog(result);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Sticky Form Header with progress indicator
            Padding(
              padding: const EdgeInsets.fromLTRB(PremiumTheme.space24, PremiumTheme.space24, PremiumTheme.space24, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                    decoration: BoxDecoration(
                      color: PremiumTheme.accentPurple.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(30.0),
                      border: Border.all(
                        color: PremiumTheme.accentPurple.withOpacity(0.2),
                        width: 1.0,
                      ),
                    ),
                    child: Text(
                      'PREDICTOR ASSISTANT',
                      style: PremiumTheme.labelMicro.copyWith(
                        color: PremiumTheme.accentPurple,
                      ),
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space12),
                  Text(
                    'Student Profile Intake',
                    style: PremiumTheme.headingLarge,
                  ),
                  const SizedBox(height: PremiumTheme.space12),
                  // Progress indicators
                  Row(
                    children: List.generate(_totalSteps, (index) {
                      final isActive = index <= _currentStep;
                      final isCurrent = index == _currentStep;
                      return Expanded(
                        child: Container(
                          height: 4.0,
                          margin: EdgeInsets.only(
                            right: index < _totalSteps - 1 ? 8.0 : 0.0,
                          ),
                          decoration: BoxDecoration(
                            color: isCurrent
                                ? PremiumTheme.accentPurple
                                : isActive
                                    ? PremiumTheme.primary.withOpacity(0.6)
                                    : Colors.white.withOpacity(0.08),
                            borderRadius: BorderRadius.circular(2.0),
                            boxShadow: isCurrent ? [
                              BoxShadow(
                                color: PremiumTheme.accentPurple.withOpacity(0.4),
                                blurRadius: 4.0,
                                spreadRadius: 1.0,
                              )
                            ] : null,
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              ),
            ),

            // Scrollable fields
            Expanded(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(
                  PremiumTheme.space24,
                  PremiumTheme.space24,
                  PremiumTheme.space24,
                  PremiumTheme.space48 + 90, // Padding to avoid navigation bar
                ),
                child: Column(
                  children: [
                    AnimatedCrossFade(
                      firstChild: _buildStep1(),
                      secondChild: _currentStep == 1 ? _buildStep2() : _buildStep3(),
                      crossFadeState: _currentStep == 0
                          ? CrossFadeState.showFirst
                          : CrossFadeState.showSecond,
                      duration: PremiumTheme.animationDurationNormal,
                      firstCurve: PremiumTheme.fluidCurve,
                      secondCurve: PremiumTheme.fluidCurve,
                    ),
                    const SizedBox(height: PremiumTheme.space24),
                    // Navigation controls
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        if (_currentStep > 0)
                          IconButton(
                            onPressed: _prevStep,
                            icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                            style: IconButton.styleFrom(
                              backgroundColor: Colors.white.withOpacity(0.04),
                              padding: const EdgeInsets.all(16.0),
                              shape: const CircleBorder(),
                            ),
                          )
                        else
                          const SizedBox(width: 48.0),
                        InteractiveButton(
                          label: _currentStep == _totalSteps - 1 ? 'Run Prediction' : 'Continue',
                          icon: _currentStep == _totalSteps - 1 ? Icons.bolt_rounded : Icons.arrow_forward_rounded,
                          isLoading: _calculating,
                          onPressed: _nextStep,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Step 1: Academic Enrollment & Demographics ---
  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Step 1: Background Profile', 'Input basic academic registration and demographic indicators.'),
        const SizedBox(height: PremiumTheme.space16),
        DoubleBezelCard(
          outerRadius: 20.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildDropdownField(
                label: 'Selected Course Program',
                value: _course,
                items: _coursesMap.entries.map((e) {
                  return DropdownMenuItem<double>(
                    value: e.key,
                    child: Text(e.value, style: const TextStyle(fontSize: 13.0)),
                  );
                }).toList(),
                onChanged: (val) => setState(() => _course = val!),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildSliderField(
                label: 'Age at Enrollment',
                value: _ageAtEnrollment,
                min: 17,
                max: 70,
                divisions: 53,
                suffix: 'years',
                onChanged: (val) => setState(() => _ageAtEnrollment = val),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildSliderField(
                label: 'Prior Admission Grade',
                value: _admissionGrade,
                min: 95,
                max: 190,
                divisions: 95,
                suffix: 'pts',
                onChanged: (val) => setState(() => _admissionGrade = val),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'Gender Classification',
                value: _gender == 1,
                activeLabel: 'Male',
                inactiveLabel: 'Female',
                onChanged: (val) => setState(() => _gender = val ? 1 : 0),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'Attendance Type',
                value: _daytimeEvening == 1,
                activeLabel: 'Daytime',
                inactiveLabel: 'Evening',
                onChanged: (val) => setState(() => _daytimeEvening = val ? 1 : 0),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'International Student Status',
                value: _international == 1,
                activeLabel: 'Yes',
                inactiveLabel: 'No',
                onChanged: (val) => setState(() => _international = val ? 1 : 0),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Step 2: Financial & Administrative ---
  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Step 2: Financial Standing', 'Provide scholarship, debt registry, and displaced demographic records.'),
        const SizedBox(height: PremiumTheme.space16),
        DoubleBezelCard(
          outerRadius: 20.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildToggleRow(
                label: 'Displaced Student Status',
                info: 'Has the student moved from another region?',
                value: _displaced == 1,
                activeLabel: 'Yes',
                inactiveLabel: 'No',
                onChanged: (val) => setState(() => _displaced = val ? 1 : 0),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'Current Debtor Registry',
                info: 'Does the student have outstanding debts?',
                value: _debtor == 1,
                activeLabel: 'Yes',
                inactiveLabel: 'No',
                onChanged: (val) => setState(() => _debtor = val ? 1 : 0),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'Tuition Fees Paid & Up to Date',
                info: 'Are semester administrative tuition charges settled?',
                value: _tuitionFeesUpToDate == 1,
                activeLabel: 'Yes',
                inactiveLabel: 'No',
                onChanged: (val) => setState(() => _tuitionFeesUpToDate = val ? 1 : 0),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildToggleRow(
                label: 'Scholarship Recipient',
                info: 'Is the student currently receiving financial scholarship support?',
                value: _scholarshipHolder == 1,
                activeLabel: 'Yes',
                inactiveLabel: 'No',
                onChanged: (val) => setState(() => _scholarshipHolder = val ? 1 : 0),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Step 3: Academic Performance ---
  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader('Step 3: Academic Performance', 'Verify approved curricular units and average grades for both semesters.'),
        const SizedBox(height: PremiumTheme.space16),
        DoubleBezelCard(
          outerRadius: 20.0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStepCountField(
                label: '1st Semester: Approved Curricular Units',
                value: _sem1Approved.toInt(),
                min: 0,
                max: 26,
                onChanged: (val) => setState(() => _sem1Approved = val.toDouble()),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildSliderField(
                label: '1st Semester: Average Grade',
                value: _sem1Grade,
                min: 0,
                max: 20,
                divisions: 40,
                suffix: 'pts',
                onChanged: (val) => setState(() => _sem1Grade = val),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildStepCountField(
                label: '2nd Semester: Approved Curricular Units',
                value: _sem2Approved.toInt(),
                min: 0,
                max: 20,
                onChanged: (val) => setState(() => _sem2Approved = val.toDouble()),
              ),
              const Divider(color: PremiumTheme.dividerColor, height: 24.0),
              _buildSliderField(
                label: '2nd Semester: Average Grade',
                value: _sem2Grade,
                min: 0,
                max: 20,
                divisions: 40,
                suffix: 'pts',
                onChanged: (val) => setState(() => _sem2Grade = val),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Helper Layout Elements ---

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: PremiumTheme.headingMedium.copyWith(color: PremiumTheme.textPrimary),
        ),
        const SizedBox(height: 4.0),
        Text(
          subtitle,
          style: PremiumTheme.bodyMedium,
        ),
      ],
    );
  }

  Widget _buildDropdownField({
    required String label,
    required double value,
    required List<DropdownButtonValue<double>> items,
    required ValueChanged<double?> onChanged,
  }) {
    // Standard workaround to cast items mapping
    final dropdownItems = items.cast<DropdownMenuItem<double>>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label.toUpperCase(), style: PremiumTheme.labelMicro),
        const SizedBox(height: 8.0),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.015),
            borderRadius: BorderRadius.circular(12.0),
            border: Border.all(
              color: Colors.white.withOpacity(0.06),
              width: 1.0,
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<double>(
              value: value,
              items: dropdownItems,
              onChanged: onChanged,
              dropdownColor: PremiumTheme.surfaceOuter,
              isExpanded: true,
              style: PremiumTheme.bodyMedium.copyWith(color: PremiumTheme.textPrimary),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, color: Colors.white70),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSliderField({
    required String label,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required String suffix,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label.toUpperCase(), style: PremiumTheme.labelMicro),
            Text(
              '${value.toStringAsFixed(1)} $suffix',
              style: PremiumTheme.bodyMedium.copyWith(
                color: PremiumTheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4.0),
        SliderTheme(
          data: SliderThemeData(
            activeTrackColor: PremiumTheme.primary,
            inactiveTrackColor: Colors.white.withOpacity(0.08),
            thumbColor: Colors.white,
            overlayColor: PremiumTheme.primary.withOpacity(0.12),
            trackHeight: 4.0,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }

  Widget _buildToggleRow({
    required String label,
    String? info,
    required bool value,
    required String activeLabel,
    required String inactiveLabel,
    required ValueChanged<bool> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label.toUpperCase(), style: PremiumTheme.labelMicro),
                  if (info != null) ...[
                    const SizedBox(height: 2.0),
                    Text(
                      info,
                      style: PremiumTheme.bodyMedium.copyWith(
                        fontSize: 11.0,
                        color: PremiumTheme.textMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: PremiumTheme.space16),
            // Custom glass switch toggle
            GestureDetector(
              onTap: () => onChanged(!value),
              child: Container(
                padding: const EdgeInsets.all(4.0),
                width: 130.0,
                height: 38.0,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.02),
                  borderRadius: BorderRadius.circular(20.0),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.06),
                    width: 1.0,
                  ),
                ),
                child: Stack(
                  children: [
                    // Moving background selection slider
                    AnimatedAlign(
                      alignment: value ? Alignment.centerRight : Alignment.centerLeft,
                      duration: PremiumTheme.animationDurationFast,
                      curve: Curves.easeOutCubic,
                      child: Container(
                        width: 60.0,
                        height: 30.0,
                        decoration: BoxDecoration(
                          color: PremiumTheme.primary.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(16.0),
                          border: Border.all(
                            color: PremiumTheme.primary.withOpacity(0.4),
                            width: 1.0,
                          ),
                        ),
                      ),
                    ),
                    // Labels
                    Row(
                      children: [
                        Expanded(
                          child: Center(
                            child: Text(
                              inactiveLabel,
                              style: TextStyle(
                                color: !value ? Colors.white : PremiumTheme.textMuted,
                                fontSize: 11.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Center(
                            child: Text(
                              activeLabel,
                              style: TextStyle(
                                color: value ? Colors.white : PremiumTheme.textMuted,
                                fontSize: 11.0,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildStepCountField({
    required String label,
    required int value,
    required int min,
    required int max,
    required ValueChanged<int> onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(label.toUpperCase(), style: PremiumTheme.labelMicro),
        ),
        const SizedBox(width: PremiumTheme.space16),
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.02),
            borderRadius: BorderRadius.circular(16.0),
            border: Border.all(
              color: Colors.white.withOpacity(0.06),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              IconButton(
                onPressed: value > min ? () => onChanged(value - 1) : null,
                icon: const Icon(Icons.remove, size: 16.0),
                color: Colors.white,
                disabledColor: Colors.white24,
              ),
              Container(
                alignment: Alignment.center,
                width: 32.0,
                child: Text(
                  value.toString(),
                  style: PremiumTheme.bodyLarge.copyWith(
                    fontWeight: FontWeight.bold,
                    color: PremiumTheme.primary,
                  ),
                ),
              ),
              IconButton(
                onPressed: value < max ? () => onChanged(value + 1) : null,
                icon: const Icon(Icons.add, size: 16.0),
                color: Colors.white,
                disabledColor: Colors.white24,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- Show Results Modal Bottom Sheet ---

  void _showResultDialog(PredictionResult result) {
    Color themeColor;
    String recommendationText = '';
    String headerText = '';

    if (result.predictedClass == 'Dropout') {
      themeColor = PremiumTheme.danger;
      headerText = 'AT-RISK PROFILE DETECTED';
      recommendationText =
          'Potential indicators for early dropout detected (often tied to high debt, tuition arrears, or low approvals). We highly recommend arranging a counseling session with the student assistance team, verifying availability of scholarship grants, and proposing flexible tuition installation schemes.';
    } else if (result.predictedClass == 'Enrolled') {
      themeColor = PremiumTheme.warning;
      headerText = 'STEADY COURSE PROGRESS';
      recommendationText =
          'The student is enrolled and active. Encourage maintaining average semester grades above 10-12 points, and tracking approved credits carefully to secure timely graduation path options.';
    } else {
      themeColor = PremiumTheme.success;
      headerText = 'EXCELLENT PROGRESSION PROJECTION';
      recommendationText =
          'Excellent scholastic standing! The model predicts a high likelihood of successful graduation. Continue the current path, and explore options for research assistants or student tutor mentorship roles.';
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) {
        return ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30.0)),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20.0, sigmaY: 20.0),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: PremiumTheme.space24, vertical: PremiumTheme.space32),
              decoration: BoxDecoration(
                color: const Color(0xFF07070A).withOpacity(0.92),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(30.0)),
                border: Border(
                  top: BorderSide(
                    color: themeColor.withOpacity(0.3),
                    width: 1.5,
                  ),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Center drag pill
                  Center(
                    child: Container(
                      width: 40.0,
                      height: 5.0,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space24),

                  // Prediction state badge
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 4.0),
                        decoration: BoxDecoration(
                          color: themeColor.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(30.0),
                          border: Border.all(
                            color: themeColor.withOpacity(0.3),
                            width: 1.0,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 8.0,
                              height: 8.0,
                              decoration: BoxDecoration(
                                color: themeColor,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: themeColor.withOpacity(0.5),
                                    blurRadius: 4.0,
                                    spreadRadius: 1.0,
                                  )
                                ],
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            Text(
                              headerText,
                              style: PremiumTheme.labelMicro.copyWith(
                                color: themeColor,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: PremiumTheme.space16),

                  // Display Class Name & Confidence
                  Text(
                    result.predictedClass.toUpperCase(),
                    style: PremiumTheme.display.copyWith(
                      fontSize: 38.0,
                      color: themeColor,
                      letterSpacing: -1.0,
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space4),
                  Text(
                    'Predicted with ${(result.confidence * 100).toStringAsFixed(1)}% model certainty',
                    style: PremiumTheme.bodyMedium,
                  ),

                  const SizedBox(height: PremiumTheme.space24),

                  // Probability Bar Visuals
                  Text('PROBABILITY BREAKDOWN', style: PremiumTheme.labelMicro),
                  const SizedBox(height: PremiumTheme.space12),
                  DoubleBezelCard(
                    outerRadius: 16.0,
                    innerPadding: 12.0,
                    child: Column(
                      children: [
                        _buildProbabilityRow('Graduate', result.probabilities['Graduate'] ?? 0.0, PremiumTheme.success),
                        const SizedBox(height: 12.0),
                        _buildProbabilityRow('Enrolled', result.probabilities['Enrolled'] ?? 0.0, PremiumTheme.warning),
                        const SizedBox(height: 12.0),
                        _buildProbabilityRow('Dropout', result.probabilities['Dropout'] ?? 0.0, PremiumTheme.danger),
                      ],
                    ),
                  ),

                  const SizedBox(height: PremiumTheme.space24),

                  // Recommendations
                  Text('ADVISOR INSIGHTS', style: PremiumTheme.labelMicro),
                  const SizedBox(height: PremiumTheme.space8),
                  Text(
                    recommendationText,
                    style: PremiumTheme.bodyMedium.copyWith(
                      color: PremiumTheme.textPrimary,
                      fontSize: 13.5,
                      height: 1.6,
                    ),
                  ),

                  const SizedBox(height: PremiumTheme.space32),

                  // Close button
                  Center(
                    child: SizedBox(
                      width: double.infinity,
                      child: InteractiveButton(
                        label: 'Acknowledge Insights',
                        onPressed: () => Navigator.pop(context),
                        buttonColor: Colors.white.withOpacity(0.04),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProbabilityRow(String label, double val, Color color) {
    return Row(
      children: [
        SizedBox(
          width: 80.0,
          child: Text(
            label,
            style: PremiumTheme.bodyMedium.copyWith(fontWeight: FontWeight.bold, fontSize: 12.0),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4.0),
            child: Container(
              height: 8.0,
              color: Colors.white.withOpacity(0.04),
              child: Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: val,
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(4.0),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: PremiumTheme.space12),
        SizedBox(
          width: 45.0,
          child: Text(
            '${(val * 100).toStringAsFixed(1)}%',
            style: PremiumTheme.bodyMedium.copyWith(
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
              color: color,
            ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}

// Inline workaround types since Flutter has no direct built-in dropdown item casting types
typedef DropdownButtonValue<T> = DropdownMenuItem<T>;
