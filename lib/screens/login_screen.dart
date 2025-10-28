import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'otp_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneController = TextEditingController();
  final formKey = GlobalKey<FormState>();
  String? errorText;

  String? validatePhone(String? input) {
    if (input == null || input.isEmpty) return 'Please enter phone number';
    if (input.length != 10) return 'Phone number must be 10 digits';
    if (!RegExp(r'^[0-9]+$').hasMatch(input)) return 'Only digits allowed';
    return null;
  }

  void submit() {
    setState(() => errorText = null);
    final phone = phoneController.text.trim();
    final error = validatePhone(phone);
    if (error != null) {
      setState(() => errorText = error);
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OtpScreen(phone: phone)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isValid = validatePhone(phoneController.text) == null && phoneController.text.length == 10;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 40),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("Welcome", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: InputDecoration(
                  counterText: "",
                  labelText: "Enter Phone Number",
                  prefixIcon: const Icon(Icons.phone),
                  errorText: errorText,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
                  ),
                ),
                onChanged: (value) => setState(() => errorText = validatePhone(value)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: isValid ? submit : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryColor,
                  disabledBackgroundColor: Colors.grey[400],
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Send OTP", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}