import 'package:flutter/material.dart';
import 'theme/premium_theme.dart';
import 'models/predictor.dart';
import 'screens/main_navigation.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Academic Predictive Insights',
      debugShowCheckedModeBanner: false,
      theme: PremiumTheme.themeData,
      home: const ModelInitializerScreen(),
    );
  }
}

class ModelInitializerScreen extends StatefulWidget {
  const ModelInitializerScreen({super.key});

  @override
  State<ModelInitializerScreen> createState() => _ModelInitializerScreenState();
}

class _ModelInitializerScreenState extends State<ModelInitializerScreen> with SingleTickerProviderStateMixin {
  final Predictor _predictor = Predictor();
  bool _loading = true;
  String _loadingStatus = 'Initializing academic parameters...';
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    
    // Smooth intro fade animation
    _fadeController = AnimationController(
      vsync: this,
      duration: PremiumTheme.animationDurationSlow,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: PremiumTheme.fluidCurve),
    );

    _fadeController.forward();
    _loadPredictor();
  }

  Future<void> _loadPredictor() async {
    try {
      await Future.delayed(const Duration(milliseconds: 600)); // Ensure premium fade-in feel
      if (!mounted) return;
      setState(() => _loadingStatus = 'Injecting neural network weights...');
      
      await _predictor.loadModel();
      await Future.delayed(const Duration(milliseconds: 400));
      
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
      
      // Navigate to Main Navigation Shell with transition
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => MainNavigation(predictor: _predictor),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          transitionDuration: PremiumTheme.animationDurationSlow,
        ),
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _loadingStatus = 'Error loading intelligence model: $e';
        });
      }
    }
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PremiumTheme.background,
      body: Stack(
        children: [
          // Ambient back mesh glows
          Positioned(
            top: -100,
            left: -100,
            width: 400,
            height: 400,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: PremiumTheme.primary.withOpacity(0.08),
              ),
            ),
          ),
          
          Center(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo / Icon enclosure
                  Container(
                    width: 72.0,
                    height: 72.0,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.02),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withOpacity(0.08),
                        width: 1.0,
                      ),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.insights_rounded,
                        size: 32.0,
                        color: PremiumTheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space24),
                  
                  Text(
                    'ACADEMIC INTELLIGENCE',
                    style: PremiumTheme.labelMicro.copyWith(
                      color: PremiumTheme.primary,
                      letterSpacing: 3.0,
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space8),
                  Text(
                    'Outcome Predictor',
                    style: PremiumTheme.headingLarge.copyWith(
                      fontSize: 28.0,
                    ),
                  ),
                  const SizedBox(height: PremiumTheme.space48),
                  
                  if (_loading) ...[
                    const SizedBox(
                      width: 24.0,
                      height: 24.0,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.0,
                        valueColor: AlwaysStoppedAnimation<Color>(PremiumTheme.primary),
                      ),
                    ),
                    const SizedBox(height: PremiumTheme.space16),
                  ],
                  
                  Text(
                    _loadingStatus,
                    style: PremiumTheme.bodyMedium.copyWith(
                      color: PremiumTheme.textMuted,
                      fontSize: 12.0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
