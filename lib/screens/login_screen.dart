import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../theme.dart';
import '../widgets/curved_header.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';
import '../core/constants.dart';
import '../core/validators.dart';
import '../bloc/auth/auth_bloc.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool remember = true;
  bool showPass = false;

  // 1. New state variable to control the navigation loader
  bool _isNavigating = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(formKey.currentState?.validate() ?? false)) return;
    context.read<AuthBloc>().add(AuthLoginSubmitted(
      emailCtrl.text.trim(),
      passCtrl.text,
    ));
  }

  // 2. New function to handle the sign-up navigation with a temporary loader
  void _navigateToSignup() async {
    // Show loader
    setState(() {
      _isNavigating = true;
    });

    // We add a tiny delay to ensure the loader is painted before navigation
    // You can adjust or remove this if not needed, but it helps for very fast navigation
    await Future.delayed(const Duration(milliseconds: 100));

    // Navigate to the signup screen
    if (mounted) {
      Navigator.pushNamed(context, '/signup').then((_) {
        // Hide loader once navigation is complete (i.e., when user comes back
        // or the new screen is fully pushed)
        if (mounted) {
          setState(() {
            _isNavigating = false;
          });
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // --- START MEDIAQUERY USAGE ---
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;

    // Set responsive header height (e.g., 25% of screen height)
    final headerHeight = screenHeight * 0.28;
    // Set responsive horizontal padding (e.g., 5% of screen width)
    final horizontalPadding = screenWidth * 0.05;
    // --- END MEDIAQUERY USAGE ---

    return Scaffold(
      // 3. Wrap the main content with a Stack
      body: Stack(
        children: [
          // 4. Original BlocConsumer content
          BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state.error != null && state.error!.isNotEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(state.error!)),
                );
              }
              if (state.isAuthenticated) {
                Navigator.pushReplacementNamed(context, '/home');
              }
            },
            builder: (context, state) {
              return SafeArea(
                top: false,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Using responsive height
                      CurvedHeader(height: headerHeight, imageAsset: 'assets/images/updatheader.png'),
                      const SizedBox(height: 25),
                      Padding(
                        // Using responsive horizontal padding
                        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
                        child: Form(
                          key: formKey,
                          autovalidateMode: AutovalidateMode.onUserInteraction,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text('Welcome Back',
                                  style: Theme.of(context).textTheme.headlineMedium),
                              const SizedBox(height: 6),
                              const Text('Hello there, sign in to continue',
                                  style: TextStyle(color: AppColors.textSecondary,fontSize: 18,fontWeight: FontWeight.w500)),
                              const SizedBox(height: 22),

                              // --- MODIFIED EMAIL INPUT FIELD ---
                              InputField(
                                controller: emailCtrl,
                                hint: 'Email address',
                                keyboardType: TextInputType.emailAddress,

                                // Replaced Icon with custom Image asset and added placeholder
                                prefix: Padding(
                                  padding: const EdgeInsets.only(right: 8.0),
                                  child: Image.asset(
                                    'assets/images/gmailicon.png', // ⚠️ Custom image path
                                    errorBuilder: (context, error, stackTrace) =>
                                    const Icon(Icons.email_rounded, color: AppColors.primary), // Placeholder if asset fails
                                    width: 24,
                                    height: 24,
                                  ),
                                ),

                                moveIconToRight: true,
                                validator: Validators.email,

                                // Styling for focus/text (border color is handled inside InputField)
                                fillOnFocusOrHasText: true,
                                activeFillColor: AppColors.chipMale,
                                inactiveFillColor: Colors.transparent,
                                margin: EdgeInsets.zero,
                              ),
                              const SizedBox(height: 12),

                              InputField(
                                controller: passCtrl,
                                hint: 'Password',
                                obscure: !showPass,
                                fillOnFocusOrHasText: true,
                                activeFillColor: AppColors.chipMale,
                                inactiveFillColor: Colors.transparent,

                                // provide a compact right-side row with lock + toggle
                                suffix: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [

                                    const SizedBox(width: 6),
                                    GestureDetector(
                                      onTap: () => setState(() => showPass = !showPass),
                                      child: Image.asset(
                                        showPass ? 'assets/images/eye-off.png' : 'assets/images/eye.png',
                                        width: 21, height: 21, fit: BoxFit.contain,
                                      ),
                                    ),
                                  ],
                                ),
                                moveIconToRight: true,
                                validator: Validators.password,
                              ),

                              const SizedBox(height: 6),
                              Row(
                                children: [
                                  Checkbox(
                                    value: remember,
                                    onChanged: (v) => setState(() => remember = v ?? false),
                                    activeColor: AppColors.warning,
                                  ),
                                  const Text('Remember me'),
                                  const Spacer(),
                                  TextButton(
                                    onPressed: () {},
                                    child: const Text(
                                      'Forgot password?',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 30),
                              PrimaryButton(
                                label: state.isLoading ? 'Signing in...' : 'Sign In',
                                onPressed: state.isLoading ? null : _submit,
                              ),
                              const SizedBox(height: 270),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text("Don't have an account? "),
                                  GestureDetector(
                                    // 5. Call the new navigation function
                                    onTap: _navigateToSignup,
                                    child: const Text(
                                      'Sign up',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),

          // 6. Conditional Loader Overlay
          if (_isNavigating)
          // ModalBarrier creates a translucent, non-interactive overlay
            ModalBarrier(
              dismissible: false,
              color: Colors.black.withOpacity(0.3),
            ),

          if (_isNavigating)
            const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              ),
            ),
        ],
      ),
    );
  }
}