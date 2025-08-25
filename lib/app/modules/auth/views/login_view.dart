import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../../theme/app_theme.dart';

class LoginView extends GetView<AuthController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 60),
              
              // Logo et titre
              _buildHeader(),
              const SizedBox(height: 60),
              
              // Formulaire de connexion
              _buildLoginForm(),
              const SizedBox(height: 24),
              
              // Bouton de connexion
              _buildLoginButton(),
              const SizedBox(height: 24),
              
              // Lien vers l'inscription
              _buildRegisterLink(),
              const SizedBox(height: 40),
              
              // Options alternatives
              _buildAlternativeOptions(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        // Logo
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: AppTheme.primaryColor,
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.shopping_bag,
            size: 40,
            color: Colors.white,
          ),
        ),
        const SizedBox(height: 24),
        
        // Titre
        const Text(
          'Bienvenue sur Vinted Clone',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimaryColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        
        const Text(
          'Connectez-vous pour continuer',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondaryColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        // Champ email
        TextField(
          onChanged: controller.setEmail,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            hintText: 'votre@email.com',
            prefixIcon: Icon(Icons.email_outlined),
          ),
        ),
        const SizedBox(height: 16),
        
        // Champ mot de passe
        TextField(
          onChanged: controller.setPassword,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Mot de passe',
            hintText: 'Votre mot de passe',
            prefixIcon: Icon(Icons.lock_outlined),
          ),
        ),
        const SizedBox(height: 16),
        
        // Lien mot de passe oublié
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              Get.snackbar(
                'Mot de passe oublié',
                'Fonctionnalité à implémenter',
                snackPosition: SnackPosition.BOTTOM,
              );
            },
            child: const Text(
              'Mot de passe oublié ?',
              style: TextStyle(
                color: AppTheme.primaryColor,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildLoginButton() {
    return Obx(() => SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: controller.canSubmit && !controller.isLoading.value 
            ? controller.login 
            : null,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryColor,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: controller.isLoading.value
            ? const SizedBox(
                height: 20,
                width: 20,
                child: CircularProgressIndicator(
                  color: Colors.white,
                  strokeWidth: 2,
                ),
              )
            : const Text(
                'Se connecter',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    ));
  }

  Widget _buildRegisterLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Pas encore de compte ? ',
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
          ),
        ),
        TextButton(
          onPressed: controller.toggleMode,
          child: const Text(
            'S\'inscrire',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAlternativeOptions() {
    return Column(
      children: [
        const Row(
          children: [
            Expanded(child: Divider()),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                'Ou',
                style: TextStyle(
                  color: AppTheme.textSecondaryColor,
                ),
              ),
            ),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 24),
        
        // Bouton Google
        OutlinedButton.icon(
          onPressed: () {
            Get.snackbar(
              'Connexion Google',
              'Fonctionnalité à implémenter',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
          icon: const Icon(Icons.g_mobiledata, size: 24),
          label: const Text('Continuer avec Google'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.textPrimaryColor,
            side: const BorderSide(color: AppTheme.textSecondaryColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
        const SizedBox(height: 12),
        
        // Bouton Facebook
        OutlinedButton.icon(
          onPressed: () {
            Get.snackbar(
              'Connexion Facebook',
              'Fonctionnalité à implémenter',
              snackPosition: SnackPosition.BOTTOM,
            );
          },
          icon: const Icon(Icons.facebook, size: 24, color: Colors.blue),
          label: const Text('Continuer avec Facebook'),
          style: OutlinedButton.styleFrom(
            foregroundColor: AppTheme.textPrimaryColor,
            side: const BorderSide(color: AppTheme.textSecondaryColor),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            padding: const EdgeInsets.symmetric(vertical: 12),
          ),
        ),
      ],
    );
  }
}
