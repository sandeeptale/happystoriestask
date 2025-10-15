import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/curved_header.dart';
import '../widgets/input_field.dart';
import '../widgets/primary_button.dart';
import '../core/validators.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey<FormState>(); // add form key for validation
  final nameCtrl = TextEditingController(text: 'Hela');
  final emailCtrl = TextEditingController();
  final phoneCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  bool isMale = true;
  bool agree = false;
  bool showPass = false;
  bool showConfirm = false;

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    phoneCtrl.dispose();
    passCtrl.dispose();
    confirmCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: 100,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      child: Image.asset(
                        'assets/images/singnup.png',
                        height: 300,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ],
                ),
              ),
              // const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Form(
                  key: formKey,
                  autovalidateMode: AutovalidateMode.onUserInteraction, //
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Hi welcome there',
                          style: Theme.of(context).textTheme.headlineMedium),
                      const SizedBox(height: 6),
                      const Text('Please create your new account',
                          style: TextStyle(color: AppColors.textSecondary, fontSize: 18, fontWeight: FontWeight.w500)),
                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Upload profile picture',
                            style: TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
                          ),
                          // Replace icon with image preview; you can swap profile.png with the user's chosen image later
                          const CircleAvatar(
                            radius: 32,
                            backgroundImage: AssetImage('assets/images/profile.png'),
                            backgroundColor: AppColors.subtle,
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),

                      InputField(
                        controller: nameCtrl,
                        hint: 'Full name',
                        prefix: Image.asset('assets/images/user.png', width: 20, height: 20, fit: BoxFit.contain),
                        moveIconToRight: true,
                        validator: (v) => Validators.nonEmpty(v, label: 'Full name'),
                        // only fill when focused or input has text
                        fillOnFocusOrHasText: true,
                        activeFillColor: AppColors.chipMale,
                        inactiveFillColor: Colors.transparent,
                        margin: EdgeInsets.zero,
                      ),
                      const SizedBox(height: 12),

                      InputField(
                        controller: emailCtrl,
                        hint: 'Email address',
                        keyboardType: TextInputType.emailAddress,
                        prefix: Image.asset('assets/images/email.png', width: 20, height: 20, fit: BoxFit.contain),
                        moveIconToRight: true,
                        validator: Validators.email,
                        fillOnFocusOrHasText: true,
                        activeFillColor: AppColors.chipMale,
                        inactiveFillColor: Colors.transparent,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child: InputField(
                              controller: phoneCtrl,
                              hint: 'Mobile number',
                              keyboardType: TextInputType.phone,

                              // Custom Widget for the Country Code Picker part (Prefix)
                              prefix: Row(
                                mainAxisSize: MainAxisSize.min,
                                // Using a Center/Align widget around the content of the prefix
                                // can sometimes help with vertical alignment if the InputField
                                // doesn't manage it automatically.
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 12.0),
                                    child: Row(
                                      // Use CrossAxisAlignment.center to align the '1' and the icon vertically
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        // Text '1' is the baseline
                                        const Text(
                                          '1',
                                          style: TextStyle(fontSize: 16),
                                        ),
                                        const SizedBox(width: 10),
                                        // Dropdown icon with black circular background
                                        // We can slightly nudge this down if needed, but centering should help.
                                        Container(
                                          width: 20,
                                          height: 20,
                                          decoration: const BoxDecoration(
                                            color: Colors.black,
                                            shape: BoxShape.circle,
                                          ),
                                          child: const Icon(
                                            Icons.keyboard_arrow_down,
                                            color: Colors.white,
                                            size: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Separator/Space
                                  Container(
                                    height: 24, // Use a fixed, aligned height for the separator
                                    margin: const EdgeInsets.symmetric(horizontal: 12.0),
                                  ),
                                ],
                              ),

                              // The phone image asset on the right (Suffix)
                              suffix: Padding(
                                padding: const EdgeInsets.only(right: 12.0),
                                child: Image.asset(
                                  'assets/images/phone.png',
                                  width: 20,
                                  height: 20,
                                  fit: BoxFit.contain,
                                ),
                              ),

                              validator: (v) => Validators.nonEmpty(v, label: 'Mobile number'),
                              fillOnFocusOrHasText: true,
                              activeFillColor: AppColors.chipMale,
                              inactiveFillColor: Colors.transparent,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      Row(
                        children: [
                          _GenderChip(
                            label: 'Male',
                            selected: isMale,
                            onTap: () => setState(() => isMale = true),
                          ),
                          const SizedBox(width: 12),
                          _GenderChip(
                            label: 'Female',
                            selected: !isMale,
                            onTap: () => setState(() => isMale = false),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      InputField(
                        controller: passCtrl,
                        hint: 'Password',
                        obscure: !showPass,
                        suffix: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(width: 6),
                            GestureDetector(
                              onTap: () => setState(() => showPass = !showPass),
                              child: Image.asset(
                                showPass ? 'assets/images/eye-off.png' : 'assets/images/eye.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                        moveIconToRight: true,
                        validator: Validators.password,
                        fillOnFocusOrHasText: true,
                        activeFillColor: AppColors.chipMale,
                        inactiveFillColor: Colors.transparent,
                      ),
                      InputField(
                        controller: confirmCtrl,
                        hint: 'Confirm Password',
                        obscure: !showConfirm,
                        suffix: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(width: 6),
                            GestureDetector(
                              onTap: () => setState(() => showConfirm = !showConfirm),
                              child: Image.asset(
                                showConfirm ? 'assets/images/eye-off.png' : 'assets/images/eye.png',
                                width: 20,
                                height: 20,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                        moveIconToRight: true,
                        validator: (v) {
                          final err = Validators.password(v);
                          if (err != null) return err;
                          if (v != passCtrl.text) return 'Passwords do not match';
                          return null;
                        },
                        fillOnFocusOrHasText: true,
                        activeFillColor: AppColors.chipMale,
                        inactiveFillColor: Colors.transparent,
                      ),
                      const SizedBox(height: 12),

                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 0.0),
                            child: Checkbox(
                              value: agree,
                              onChanged: (v) => setState(() => agree = v ?? false),
                              // Minimized built-in space
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                          const Expanded(
                            child: Text(
                              'By Signing up, you agree to our Terms & Privacy Policy.',
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      PrimaryButton(
                        label: 'Sign Up',
                        onPressed: agree
                            ? () {
                          if (formKey.currentState?.validate() ?? false) {
                            // Proceed with your signup flow here
                            Navigator.pushReplacementNamed(context, '/home');
                          }
                        }
                            : null,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('Already have an account? '),
                          GestureDetector(
                            onTap: () => Navigator.pop(context),
                            child: const Text(
                              'Sign in',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GenderChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;
  const _GenderChip({required this.label, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? AppColors.chipMale : AppColors.subtle,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: selected ? AppColors.primary : AppColors.inputBorder,
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              Text(
                label,
                style: const TextStyle(fontWeight: FontWeight.w600, color: AppColors.textPrimary),
              ),
              const Spacer(),
              Image.asset(
                selected ? 'assets/images/selectedimg.png' : 'assets/images/notselected.png',
                width: 20,
                height: 20,
                fit: BoxFit.contain,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
