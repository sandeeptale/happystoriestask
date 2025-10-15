import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/curved_header.dart';
import '../widgets/primary_button.dart';
import '../core/constants.dart';
import '../data/auth_repository.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _lang = 'en';
  final _repo = AuthRepository();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            children: [
              CurvedHeader(height: 280, imageAsset: 'assets/images/updatheader.png'),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    Text('Choose Language',
                        style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 6),
                    const Text('Choose language which you prefer',
                        style: TextStyle(color: AppColors.textSecondary,fontSize: 18,fontWeight: FontWeight.w500)),
                    const SizedBox(height: 20),
                    _LangTile(
                      title: 'English',
                      value: 'en',
                      groupValue: _lang,
                      onChanged: (v) => setState(() => _lang = v!),
                      selectedColor: AppColors.primary,
                    ),
                    const SizedBox(height: 20),
                    _LangTile(
                      title: 'हिंदी',
                      value: 'hi',
                      groupValue: _lang,
                      onChanged: (v) => setState(() => _lang = v!),
                      selectedColor: AppColors.primary,
                    ),
                    const SizedBox(height: 50),
                    PrimaryButton(
                      label: 'Continue',
                      onPressed: () async {
                        await _repo.setLanguage(_lang);
                        if (!mounted) return;
                        Navigator.pushNamed(context, '/login');
                      },
                    ),
                    const SizedBox(height: 50),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangTile extends StatelessWidget {
  final String title;
  final String value;
  final String groupValue;
  final ValueChanged<String?> onChanged;
  final Color selectedColor;

  // Assuming you have defined AppColors.chipMale, AppColors.subtle, etc.
  // Make sure to define the asset paths for your images
  final String selectedIconPath = 'assets/images/selectedimg.png'; // ⚠️ Replace with your actual asset path
  final String unselectedIconPath = 'assets/images/notselected.png'; // ⚠️ Replace with your actual asset path

  const _LangTile({
    required this.title,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.selectedColor,
  });

  @override
  Widget build(BuildContext context) {
    final selected = value == groupValue;

    return GestureDetector(
      onTap: () => onChanged(value), // Call the change handler when tapped
      child: Container(
        height: 60, // Give it a fixed height for better visual spacing
        decoration: BoxDecoration(
          color: selected ? AppColors.chipMale : AppColors.subtle,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? selectedColor : AppColors.inputBorder,
            width: 1.2,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Title Text
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
            ),
            // Custom Icon Image
            Image.asset(
              selected ? selectedIconPath : unselectedIconPath,
              width: 24, // Set an appropriate size for your icon
              height: 24,
            ),
          ],
        ),
      ),
    );
  }
}