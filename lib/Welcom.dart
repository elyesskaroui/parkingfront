import 'package:flutter/material.dart';
import 'package:flutter_application_1/Sign%20in%20Screen.dart';
import 'package:video_player/video_player.dart' as vp;
import 'dart:ui';

class SplashScreen extends StatefulWidget {
  final VoidCallback onComplete;

  const SplashScreen({Key? key, required this.onComplete}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  vp.VideoPlayerController? _videoController;
  late AnimationController _logoAnimationController;
  late AnimationController _fadeAnimationController;
  late AnimationController _loadingAnimationController;
  late AnimationController _buttonAnimationController;
  late AnimationController _pulseAnimationController;
  late AnimationController _slideAnimationController;
  late AnimationController _shineAnimationController;

  late Animation<double> _bounceAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _rotationAnimation;
  late Animation<double> _buttonScaleAnimation;
  late Animation<double> _buttonOpacityAnimation;
  late Animation<double> _pulseAnimation;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _titleSlideAnimation;
  late Animation<double> _shineAnimation;

  bool _isVideoInitialized = false;
  bool _hasVideoError = false;
  bool _showButton = false;
  bool _isLoading = false; // Nouvel état pour le chargement

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _startAnimationSequence();
  }

  void _initializeAnimations() {
    // Animation du logo avec bounce
    _logoAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _logoAnimationController,
      curve: Curves.elasticOut,
    ));

    // Animation de fade globale
    _fadeAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeAnimationController,
      curve: Curves.easeInOut,
    ));

    // Animation de rotation pour le loading
    _loadingAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    _rotationAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _loadingAnimationController,
      curve: Curves.easeInOut,
    ));

    // Animation du bouton
    _buttonAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    );

    _buttonScaleAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.elasticOut,
    ));

    _buttonOpacityAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _buttonAnimationController,
      curve: Curves.easeInOut,
    ));

    // Animation de pulsation pour le bouton
    _pulseAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _pulseAnimationController,
      curve: Curves.easeInOut,
    ));

    // Animation de slide pour le titre
    _slideAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideAnimationController,
      curve: Curves.elasticOut,
    ));

    _titleSlideAnimation = Tween<double>(
      begin: 50.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _slideAnimationController,
      curve: Curves.elasticOut,
    ));

    // Animation pour l'effet brillant
    _shineAnimationController = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    );

    _shineAnimation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _shineAnimationController,
      curve: Curves.easeInOut,
    ));
  }

  void _startAnimationSequence() {
    // Démarrer les animations en séquence
    _fadeAnimationController.forward();
    
    Future.delayed(const Duration(milliseconds: 300), () {
      _slideAnimationController.forward();
    });
    
    Future.delayed(const Duration(milliseconds: 500), () {
      _logoAnimationController.forward();
    });

    Future.delayed(const Duration(milliseconds: 800), () {
      _loadingAnimationController.repeat();
    });

    // Afficher le bouton après 2 secondes
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        setState(() {
          _showButton = true;
        });
        _buttonAnimationController.forward();
        _pulseAnimationController.repeat(reverse: true);
        _shineAnimationController.repeat();
      }
    });

    // Timer pour fermer automatiquement après 5 secondes
    Future.delayed(const Duration(seconds: 5), () {
      if (mounted && !_isLoading) {
        _navigateToSignIn();
      }
    });
  }

  void _navigateToSignIn() async {
    if (_isLoading) return; // Empêcher les clics multiples
    
    setState(() {
      _isLoading = true;
    });

    // Simuler un délai de chargement
    await Future.delayed(const Duration(milliseconds: 1500));

    if (mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const SignInScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _videoController?.dispose();
    _logoAnimationController.dispose();
    _fadeAnimationController.dispose();
    _loadingAnimationController.dispose();
    _buttonAnimationController.dispose();
    _pulseAnimationController.dispose();
    _slideAnimationController.dispose();
    _shineAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // Fond orange dégradé comme dans votre image
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFF9800), // Orange principal
              Color(0xFFFF8F00), // Orange légèrement plus foncé
              Color(0xFFFF6F00), // Orange plus foncé en bas
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 100), // Espacement du haut
              
              // Logo de parking comme dans votre image
              AnimatedBuilder(
                animation: Listenable.merge([_bounceAnimation, _pulseAnimation]),
                builder: (context, child) {
                  return Transform.scale(
                    scale: _bounceAnimation.value * (_showButton ? _pulseAnimation.value : 1.0),
                    child: Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 25,
                            offset: const Offset(0, 12),
                            spreadRadius: 2,
                          ),
                          BoxShadow(
                            color: Colors.orange.withOpacity(0.3),
                            blurRadius: 40,
                            offset: const Offset(0, 20),
                            spreadRadius: -5,
                          ),
                        ],
                      ),
                      child: Center(
                        child: Container(
                          width: 70,
                          height: 70,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Pin de localisation orange
                              Container(
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFF9800),
                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(30),
                                    topRight: Radius.circular(30),
                                    bottomLeft: Radius.circular(30),
                                    bottomRight: Radius.circular(0),
                                  ),
                                ),
                              ),
                              // Cercle blanc pour la lettre P
                              Container(
                                width: 30,
                                height: 30,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    'P',
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFFF9800),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 60),

              // Titre EsayParkingApp
              SlideTransition(
                position: _slideAnimation,
                child: AnimatedBuilder(
                  animation: _titleSlideAnimation,
                  builder: (context, child) {
                    return Transform.translate(
                      offset: Offset(0, _titleSlideAnimation.value),
                      child: FadeTransition(
                        opacity: _fadeAnimation,
                        child: Text(
                          'EsayParkingApp',
                          style: TextStyle(
                            fontSize: 32,
                            fontWeight: FontWeight.w300,
                            color: Colors.white,
                            letterSpacing: 1.5,
                            fontFamily: 'Roboto',
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 30),

              // Texte "Chargement..." ou affichage du chargement du bouton
              AnimatedBuilder(
                animation: _fadeAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, 10 * (1 - _fadeAnimation.value)),
                    child: Opacity(
                      opacity: _fadeAnimation.value * 0.8,
                      child: Text(
                        _isLoading ? 'Chargement en cours...' : 'Chargement...',
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),

              // Barre de progression simple comme dans votre image
              _buildSimpleLoadingBar(),

              const Spacer(),

              // Bouton "Passer" en bas
              if (_showButton) _buildAnimatedBottomButton(),

              const SizedBox(height: 60),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSimpleLoadingBar() {
    return AnimatedBuilder(
      animation: _loadingAnimationController,
      builder: (context, child) {
        return Container(
          width: 120,
          height: 4,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Stack(
            children: [
              Container(
                width: 120 * _loadingAnimationController.value,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAnimatedBottomButton() {
    return AnimatedBuilder(
      animation: Listenable.merge([_buttonScaleAnimation, _buttonOpacityAnimation]),
      builder: (context, child) {
        return Transform.scale(
          scale: _buttonScaleAnimation.value,
          child: Opacity(
            opacity: _buttonOpacityAnimation.value,
            child: GestureDetector(
              onTap: _isLoading ? null : _navigateToSignIn, // Désactiver si en cours de chargement
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                decoration: BoxDecoration(
                  // Couleur grise au lieu de blanc transparent
                  color: _isLoading 
                      ? Colors.grey.withOpacity(0.6) 
                      : Colors.grey.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(35),
                  border: Border.all(
                    color: _isLoading 
                        ? Colors.grey.withOpacity(0.8)
                        : Colors.grey.withOpacity(0.6),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Afficher un spinner de chargement ou l'icône normale
                    _isLoading
                        ? Container(
                            width: 22,
                            height: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Colors.white.withOpacity(0.9),
                              ),
                            ),
                          )
                        : Icon(
                            Icons.skip_next,
                            color: Colors.white.withOpacity(0.9),
                            size: 22,
                          ),
                    const SizedBox(width: 12),
                    Text(
                      _isLoading ? 'En cours...' : 'Passer',
                      style: TextStyle(
                        color: Colors.white.withOpacity(_isLoading ? 0.7 : 0.9),
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// Le reste du code reste identique...
class ParkEasyApp extends StatefulWidget {
  @override
  State<ParkEasyApp> createState() => _ParkEasyAppState();
}

class _ParkEasyAppState extends State<ParkEasyApp> {
  bool _showSplash = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EsayParkingApp',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        fontFamily: 'Roboto',
      ),
      debugShowCheckedModeBanner: false,
      home: _showSplash
          ? SplashScreen(
              onComplete: () {
                setState(() {
                  _showSplash = false;
                });
              },
            )
          : const MainScreen(),
    );
  }
}

class MainScreen extends StatelessWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'EsayParkingApp',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Color(0xFFFF9800),
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: Color(0xFFFDD835),
                borderRadius: BorderRadius.circular(50),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Icon(
                Icons.local_parking,
                size: 50,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Bienvenue dans EsayParkingApp!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Votre solution de parking intelligente',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}