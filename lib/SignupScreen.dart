import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_1/Services/HttpService';


class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with TickerProviderStateMixin {
  final _lastNameController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  
  bool _isPasswordVisible = false;
  bool _isLoading = false;
  
  // Instance du service
  final HttpService  _httpService = HttpService ();
  
  late AnimationController _animationController;
  late AnimationController _floatingController;
  late AnimationController _flashController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _floatingAnimation;
  late Animation<double> _flashAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    
    _floatingController = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
    
    _flashController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    ));
    
    _floatingAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _floatingController,
      curve: Curves.easeInOut,
    ));
    
    _flashAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _flashController,
      curve: Curves.easeInOut,
    ));
    
    _animationController.forward();
    _floatingController.repeat(reverse: true);
    _flashController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    _floatingController.dispose();
    _flashController.dispose();
    _lastNameController.dispose();
    _firstNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      // Consommation du service d'inscription
      try {
        final result = await _httpService.signup(
          _emailController.text.trim(),
          _passwordController.text,
          _lastNameController.text.trim(), // name
          _firstNameController.text.trim(), // prenom
        );
        
        setState(() => _isLoading = false);
        
        if (mounted) {
          if (result['success'] == true) {
            // Inscription réussie
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(result['message'] ?? 'Inscription réussie!'),
                backgroundColor: const Color(0xFFFF9800),
              ),
            );
            
            // Optionnel: naviguer vers l'écran principal ou de connexion
            Navigator.pop(context);
          } else {
            // Erreur d'inscription
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(result['message'] ?? 'Erreur lors de l\'inscription'),
                backgroundColor: Colors.red,
              ),
            );
          }
        }
      } catch (e) {
        setState(() => _isLoading = false);
        
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Une erreur inattendue s\'est produite'),
              backgroundColor: Colors.red,
            ),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(134, 173, 173, 173),
      body: SafeArea(
        child: Stack(
          children: [
            // Background animé
            _buildAnimatedBackground(),
            
            // Contenu principal avec SingleChildScrollView
            FadeTransition(
              opacity: _fadeAnimation,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24.0),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height - 
                               MediaQuery.of(context).padding.top - 48,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Espace flexible en haut
                        const Expanded(flex: 1, child: SizedBox()),
                        
                        // Logo et titre
                        _buildHeader(),
                        
                        const SizedBox(height: 40),
                        
                        // Formulaire
                        _buildSignUpForm(),
                        
                        // Espace flexible en bas
                        const Expanded(flex: 1, child: SizedBox()),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAnimatedBackground() {
    return Positioned.fill(
      child: Stack(
        children: [
          // Éléments flottants animés
          _buildFloatingElement(0.1, 0.15, 1.0, const Color(0xFFFF9800)),
          _buildFloatingElement(0.9, 0.1, 1.5, const Color(0xFFFF9800)),
          _buildFloatingElement(0.4, 0.2, 1.2, const Color(0xFFFF9800)),
          _buildFloatingElement(0.6, 0.25, 1.8, const Color(0xFF2c2c2c)),
          _buildFloatingElement(0.05, 0.5, 2.2, const Color(0xFFFF9800)),
          _buildFloatingElement(0.95, 0.45, 2.8, const Color(0xFF2c2c2c)),
          _buildFloatingElement(0.3, 0.4, 2.0, const Color(0xFFFF9800)),
          _buildFloatingElement(0.7, 0.35, 2.5, const Color(0xFFFF9800)),
          _buildFloatingElement(0.15, 0.8, 3.2, const Color(0xFFFF9800)),
          _buildFloatingElement(0.85, 0.75, 3.8, const Color(0xFF2c2c2c)),
          _buildFloatingElement(0.4, 0.7, 3.0, const Color(0xFFFF9800)),
          _buildFloatingElement(0.6, 0.8, 3.5, const Color(0xFFFF9800)),

          // Formes géométriques améliorées
          AnimatedBuilder(
            animation: _floatingAnimation,
            builder: (context, child) {
              return Positioned(
                top: 60 + (20 * _floatingAnimation.value),
                left: 20,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9800).withOpacity(0.15),
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFF9800).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
          AnimatedBuilder(
            animation: _floatingAnimation,
            builder: (context, child) {
              return Positioned(
                bottom: 120 + (15 * (1 - _floatingAnimation.value)),
                right: 30,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2c2c2c).withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF2c2c2c).withOpacity(0.4),
                        blurRadius: 15,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFloatingElement(double left, double top, double delay, Color color) {
    return AnimatedBuilder(
      animation: _floatingAnimation,
      builder: (context, child) {
        double offset = 15 * (_floatingAnimation.value * 2 - 1);
        return Positioned(
          left: MediaQuery.of(context).size.width * left,
          top: MediaQuery.of(context).size.height * top,
          child: Transform.translate(
            offset: Offset(0, offset),
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: color.withOpacity(0.4),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.6),
                    blurRadius: 8,
                    spreadRadius: 1,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Logo
        Container(
          width: 90,
          height: 90,
          decoration: const BoxDecoration(
            color: Color(0xFFFF9800),
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 15,
                offset: Offset(0, 8),
                spreadRadius: 2,
              ),
            ],
          ),
          child: const Icon(
            Icons.local_parking,
            size: 45,
            color: Color(0xFF2c2c2c),
          ),
        ),
        
        const SizedBox(height: 16),
        
        // Titre
        const Text(
          'ParkEasy',
          style: TextStyle(
            fontSize: 34,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2c2c2c),
            letterSpacing: 1.2,
          ),
        ),
        
        const SizedBox(height: 8),
        
        const Text(
          'Créez votre compte',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF2c2c2c),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 30,
            offset: const Offset(0, 15),
            spreadRadius: 5,
          ),
        ],
        border: Border.all(
          color: const Color(0xFFFF9800).withOpacity(0.3),
          width: 2,
        ),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Champ Nom de famille
            _buildInputField(
              controller: _lastNameController,
              label: 'Nom de famille',
              hint: 'Entrez votre nom de famille',
              icon: Icons.person,
              inputType: TextInputType.name,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Veuillez saisir votre nom de famille';
                }
                return null;
              },
            ),
            
            const SizedBox(height: 20),
            
            // Champ Prénom
            _buildInputField(
              controller: _firstNameController,
              label: 'Prénom',
              hint: 'Entrez votre prénom',
              icon: Icons.person,
              inputType: TextInputType.name,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Veuillez saisir votre prénom';
                }
                return null;
              },
            ),
            
            const SizedBox(height: 20),
            
            // Champ Email
            _buildInputField(
              controller: _emailController,
              label: 'Email',
              hint: 'Entrez votre email',
              icon: Icons.email,
              inputType: TextInputType.emailAddress,
              validator: (value) {
                if (value?.isEmpty ?? true) {
                  return 'Veuillez saisir votre email';
                }
                if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(value!)) {
                  return 'Veuillez saisir un email valide';
                }
                return null;
              },
            ),
            
            const SizedBox(height: 20),
            
            // Champ Mot de passe
            _buildPasswordField(),
            
            const SizedBox(height: 32),
            
            // Bouton Inscription sans effet flash
            _buildSignUpButton(),
            
            const SizedBox(height: 24),
            
            // Lien connexion
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Déjà un compte ? ',
                  style: TextStyle(
                    color: Color(0xFF2c2c2c),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context); // Retour à l'écran de connexion
                  },
                  child: const Text(
                    'Se connecter',
                    style: TextStyle(
                      color: Color(0xFFFF9800),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    required TextInputType inputType,
    required String? Function(String?) validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2c2c2c),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          keyboardType: inputType,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color.fromARGB(255, 192, 190, 190)),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: Icon(
              icon,
              color: const Color(0xFF2c2c2c),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFFF9800), width: 3),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          validator: validator,
        ),
      ],
    );
  }

  Widget _buildPasswordField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Mot de passe',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF2c2c2c),
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: _passwordController,
          obscureText: !_isPasswordVisible,
          decoration: InputDecoration(
            hintText: 'Entrez votre mot de passe',
            hintStyle: const TextStyle(color: Color.fromARGB(255, 192, 190, 190)),
            filled: true,
            fillColor: Colors.white,
            prefixIcon: const Icon(
              Icons.lock,
              color: Color(0xFF2c2c2c),
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[300]!, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFFF9800), width: 3),
            ),
            suffixIcon: IconButton(
              icon: Icon(
                _isPasswordVisible ? Icons.visibility_off : Icons.visibility,
                color: const Color(0xFF2c2c2c),
              ),
              onPressed: () {
                setState(() {
                  _isPasswordVisible = !_isPasswordVisible;
                });
              },
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
          ),
          validator: (value) {
            if (value?.isEmpty ?? true) {
              return 'Veuillez saisir votre mot de passe';
            }
            if (value!.length < 6) {
              return 'Le mot de passe doit contenir au moins 6 caractères';
            }
            return null;
          },
        ),
      ],
    );
  }

  Widget _buildSignUpButton() {
    return ElevatedButton(
      onPressed: _isLoading ? null : _handleSignUp,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFF9800),
        foregroundColor: const Color(0xFF2c2c2c),
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 8,
        shadowColor: const Color(0xFFFF9800).withOpacity(0.5),
      ),
      child: _isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF2c2c2c)),
              ),
            )
          : const Text(
              'S\'inscrire',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
    );
  }
}