import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/auth_controller.dart';
import '../../../theme/app_theme.dart';

class RegisterView extends GetView<AuthController> {
  const RegisterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Inscription'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Get.back(),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 40),
              
              // Logo et titre
              _buildHeader(),
              const SizedBox(height: 40),
              
              // Formulaire d'inscription
              _buildRegisterForm(),
              const SizedBox(height: 24),
              
              // Bouton d'inscription
              _buildRegisterButton(),
              const SizedBox(height: 24),
              
              // Lien vers la connexion
              _buildLoginLink(),
              const SizedBox(height: 40),
              
              // Conditions d'utilisation
              _buildTermsAndConditions(),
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
          'Créer un compte',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: AppTheme.textPrimaryColor,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 8),
        
        const Text(
          'Rejoignez la communauté Vinted Clone',
          style: TextStyle(
            fontSize: 16,
            color: AppTheme.textSecondaryColor,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildRegisterForm() {
    return Column(
      children: [
        // Champ nom
        TextField(
          onChanged: controller.setName,
          decoration: const InputDecoration(
            labelText: 'Nom complet',
            hintText: 'Votre nom complet',
            prefixIcon: Icon(Icons.person_outlined),
          ),
        ),
        const SizedBox(height: 16),
        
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
            hintText: 'Créez un mot de passe',
            prefixIcon: Icon(Icons.lock_outlined),
          ),
        ),
        const SizedBox(height: 16),
        
        // Champ confirmation mot de passe
        Obx(() => TextField(
          onChanged: controller.setConfirmPassword,
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Confirmer le mot de passe',
            hintText: 'Confirmez votre mot de passe',
            prefixIcon: const Icon(Icons.lock_outlined),
            suffixIcon: controller.confirmPassword.value.isNotEmpty
                ? Icon(
                    controller.password.value == controller.confirmPassword.value
                        ? Icons.check_circle
                        : Icons.error,
                    color: controller.password.value == controller.confirmPassword.value
                        ? AppTheme.successColor
                        : AppTheme.errorColor,
                  )
                : null,
          ),
        )),
        const SizedBox(height: 16),
        
        // Indicateur de force du mot de passe
        Obx(() => _buildPasswordStrengthIndicator()),
      ],
    );
  }

  Widget _buildPasswordStrengthIndicator() {
    if (controller.password.value.isEmpty) return const SizedBox.shrink();
    
    final password = controller.password.value;
    int strength = 0;
    
    if (password.length >= 8) strength++;
    if (password.contains(RegExp(r'[A-Z]'))) strength++;
    if (password.contains(RegExp(r'[a-z]'))) strength++;
    if (password.contains(RegExp(r'[0-9]'))) strength++;
    if (password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'))) strength++;
    
    String strengthText = '';
    Color strengthColor = AppTheme.errorColor;
    
    if (strength <= 2) {
      strengthText = 'Faible';
      strengthColor = AppTheme.errorColor;
    } else if (strength <= 3) {
      strengthText = 'Moyen';
      strengthColor = AppTheme.warningColor;
    } else {
      strengthText = 'Fort';
      strengthColor = AppTheme.successColor;
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: LinearProgressIndicator(
                value: strength / 5,
                backgroundColor: AppTheme.backgroundColor,
                valueColor: AlwaysStoppedAnimation<Color>(strengthColor),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              strengthText,
              style: TextStyle(
                color: strengthColor,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Le mot de passe doit contenir au moins 8 caractères',
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return Obx(() => SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: controller.canSubmit && !controller.isLoading.value 
            ? controller.register 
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
                'Créer un compte',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    ));
  }

  Widget _buildLoginLink() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Déjà un compte ? ',
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
          ),
        ),
        TextButton(
          onPressed: controller.toggleMode,
          child: const Text(
            'Se connecter',
            style: TextStyle(
              color: AppTheme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTermsAndConditions() {
    return Column(
      children: [
        const Text(
          'En créant un compte, vous acceptez nos',
          style: TextStyle(
            color: AppTheme.textSecondaryColor,
            fontSize: 12,
          ),
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Get.snackbar(
                  'Conditions d\'utilisation',
                  'Fonctionnalité à implémenter',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: const Text(
                'Conditions d\'utilisation',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontSize: 12,
                ),
              ),
            ),
            const Text(
              ' et notre ',
              style: TextStyle(
                color: AppTheme.textSecondaryColor,
                fontSize: 12,
              ),
            ),
            TextButton(
              onPressed: () {
                Get.snackbar(
                  'Politique de confidentialité',
                  'Fonctionnalité à implémenter',
                  snackPosition: SnackPosition.BOTTOM,
                );
              },
              child: const Text(
                'Politique de confidentialité',
                style: TextStyle(
                  color: AppTheme.primaryColor,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
