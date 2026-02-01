import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pharmacy/app_features/auth/domain/usecases/google_login_usecase.dart';
import 'package:pharmacy/app_features/auth/presentation/controller/auth_cubit/auth_cubit.dart';
import 'package:pharmacy/app_features/auth/presentation/controller/auth_cubit/auth_states.dart';
import 'package:pharmacy/config/services/injection_container.dart';
import 'package:pharmacy/config/services/translation_helper.dart';
import 'package:pharmacy/core/utils/app_strings.dart';
import 'package:pharmacy/core/utils/styles.dart';
import 'package:pharmacy/screens/main/main_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          AuthCubit(kGoogleLoginUseCase: sl<GoogleLoginUseCase>()),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7F8),
        body: SafeArea(
          child: Stack(
            children: [
              // Next Button at top right
              Positioned(
                top: 20,
                right: 20,
                child: FadeInDown(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: IconButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF004D40),
                      ),
                    ),
                  ),
                ),
              ),

              // Main Content
              Center(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: FadeInUp(
                      duration: const Duration(milliseconds: 800),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 40,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(40),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.03),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            // Title
                            Text(
                              Loc.tr(context, AppStrings.createAccount),
                              style: TextStyles.stylePrimaryBold28(),
                            ),
                            const SizedBox(height: 8),
                            // Subtitle
                            Text(
                              Loc.tr(context, AppStrings.registerSubtitle),
                              textAlign: TextAlign.center,
                              style: TextStyles.styleGrey600Regular14(),
                            ),
                            const SizedBox(height: 32),

                            // Step Indicator
                            Text(
                              Loc.tr(context, AppStrings.stepIndicator),

                              style: TextStyles.styleTealLightSemiBold16(),
                            ),
                            const SizedBox(height: 40),

                            // Name Input Label
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                Loc.tr(context, AppStrings.fullName),
                                style: TextStyles.stylePrimaryMedium14(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Name Input Field
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F8FA),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: TextField(
                                controller: _nameController,
                                textAlign: TextAlign.right,
                                decoration: InputDecoration(
                                  hintText: Loc.tr(
                                    context,

                                    AppStrings.enterFullName,
                                  ),
                                  hintStyle: TextStyles.styleGrey400Regular14(),
                                  suffixIcon: Icon(
                                    Icons.person_outline,
                                    color: const Color(0xFF00BFA5),
                                    size: 24,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 18,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),

                            // Email Input Label
                            Align(
                              alignment: Alignment.centerRight,
                              child: Text(
                                Loc.tr(context, AppStrings.email),
                                style: TextStyles.stylePrimaryMedium14(),
                              ),
                            ),
                            const SizedBox(height: 12),
                            // Email Input Field
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFF7F8FA),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: TextField(
                                controller: _emailController,
                                textAlign: TextAlign.right,
                                keyboardType: TextInputType.emailAddress,
                                decoration: InputDecoration(
                                  hintText: 'example@email.com',
                                  hintStyle: TextStyles.styleGrey400Regular14(),
                                  suffixIcon: Icon(
                                    Icons.email_outlined,
                                    color: const Color(0xFF00BFA5),
                                    size: 24,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 18,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 48),

                            // "Or continue with" text
                            Text(
                              Loc.tr(context, AppStrings.orContinueWith),
                              style: TextStyles.styleGrey500Regular12(),
                            ),
                            const SizedBox(height: 24),

                            // Social Login Buttons
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                BlocConsumer<AuthCubit, AuthState>(
                                  listener: (context, state) {
                                    if (state is GoogleLoginSucssesState) {
                                      Navigator.of(context).pushReplacement(
                                        MaterialPageRoute(
                                          builder: (_) => const MainScreen(),
                                        ),
                                      );
                                    }

                                    if (state is GoogleLoginErrorState) {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Google login failed'),
                                        ),
                                      );
                                    }
                                  },
                                  builder: (context, state) {
                                    final cubit = AuthCubit.get(context);

                                    return _buildSocialButton(
                                      isGoogle: true,
                                      icon: Icons.g_mobiledata,
                                      onTap: state is GoogleLoginLoadingState
                                          ? () {}
                                          : () async {
                                              // 1️⃣ Firebase Google Sign-In
                                              await cubit.signInWithGoogle(
                                                context,
                                              );

                                              // 2️⃣ Call backend login
                                              cubit.googleLoginMithode();
                                            },
                                    );
                                  },
                                ),
                                const SizedBox(width: 20),
                                _buildSocialButton(
                                  onTap: () {
                                    Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const MainScreen(),
                                      ),
                                    );
                                  },
                                  icon: Icons.apple,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required VoidCallback onTap,
    required IconData icon,
    bool isGoogle = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: isGoogle
              ? Image.network(
                  'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/1200px-Google_%22G%22_logo.svg.png',
                  height: 24,
                )
              : Icon(icon, size: 28, color: Colors.black),
        ),
      ),
    );
  }
}
