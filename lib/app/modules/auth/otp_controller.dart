import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:school_core/school_core.dart';
import '../../routes/app_pages.dart';

class OtpController extends GetxController {
  final FirebaseAuthService _authService = Get.find<FirebaseAuthService>();

  final otpController = TextEditingController();

  final RxBool isLoading = false.obs;
  late final String parentEmail;
  late final String parentCode;
  late final String parentPhone;
  late final String expectedOtp;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments as Map<String, dynamic>?;
    if (args != null) {
      parentEmail = args['email'] ?? '';
      parentCode = args['code'] ?? '';
      parentPhone = args['phone'] ?? '';
      expectedOtp = args['otp'] ?? '';
    } else {
      parentEmail = '';
      parentCode = '';
      parentPhone = '';
      expectedOtp = '';
      Get.snackbar("Error", "Missing verification credentials. Redirecting back.");
      Get.offAllNamed(Routes.LOGIN);
    }
  }

  @override
  void onClose() {
    otpController.dispose();
    super.onClose();
  }

  Future<void> verifyOtp() async {
    final enteredOtp = otpController.text.trim();

    if (enteredOtp.length != 6) {
      Get.snackbar("Field Check", "Please enter a 6-digit OTP code.");
      return;
    }

    if (enteredOtp != expectedOtp) {
      Get.snackbar("Auth Fail", "Invalid verification code entered. Please try again.");
      return;
    }

    try {
      isLoading.value = true;

      // Authenticate in Firebase under the hood with default credentials
      final user = await _authService.signIn(parentEmail, "123456");

      if (user != null) {
        Get.snackbar("Success", "Authenticated successfully!");
        Get.offAllNamed(Routes.STUDENT_SELECTION);
      } else {
        Get.snackbar("Auth Error", "Failed to sign in. Please contact administration.");
      }
    } catch (e) {
      Get.snackbar("Auth Error", "Under the hood authentication failed: $e");
    } finally {
      isLoading.value = false;
    }
  }

  void resendOtp() {
    // Simply show the expected mock OTP in a snackbar again
    Get.snackbar(
      "SIMULATED SMS (Resend)",
      "Your verification OTP code is: $expectedOtp",
      duration: const Duration(seconds: 8),
      backgroundColor: Colors.indigo,
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
    );
  }
}
