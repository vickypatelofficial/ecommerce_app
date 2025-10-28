import 'package:ecommerce/widgets/custom_otp.dart';
import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import 'bottom_nav_screen.dart';

class OtpScreen extends StatefulWidget {
  final String phone;
  const OtpScreen({super.key, required this.phone});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  String? errorText;
  bool isValid = false;

  String? validateOtp(String? input) {
    if (input == null || input.isEmpty) return 'Please enter OTP';
    if (input.length != 4) return 'OTP must be 4 digits';
    if (!RegExp(r'^[0-9]+$').hasMatch(input)) return 'Only digits allowed';
    return null;
  }

  void verify() {
    final otp = pinController.text.trim();
    final error = validateOtp(otp);
    if (error != null) {
      setState(() => errorText = error);
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const BottomNavScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: AppColors.primaryColor,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Verify OTP",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 40),
        child: Column(
          children: [
            Text(
              "OTP sent to +91 ${widget.phone}",
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),
            OtpFields(
              focusNode: focusNode,
              pinController: pinController,
              onChanged: (value) {
                setState(() {
                  errorText = validateOtp(value);
                  isValid = errorText == null && value.length == 4;
                });
              },
              onCompleted: (otp) {
                setState(() {
                  errorText = validateOtp(otp);
                  isValid = errorText == null;
                });
                if (isValid) verify();
              },
            ),
            if (errorText != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  errorText!,
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                  textAlign: TextAlign.center,
                ),
              ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: isValid ? verify : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                disabledBackgroundColor: Colors.grey[400],
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text(
                "Verify",
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}