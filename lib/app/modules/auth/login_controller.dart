import 'dart:math';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../routes/app_pages.dart';

class LoginController extends GetxController {

  final codeController = TextEditingController();
  final phoneController = TextEditingController();

  final RxBool isLoading = false.obs;

  @override
  void onClose() {
    codeController.dispose();
    phoneController.dispose();
    super.onClose();
  }

  Future<void> handleAuth() async {
    final code = codeController.text.trim().toLowerCase();
    final phone = phoneController.text.trim();

    if (code.isEmpty || phone.isEmpty) {
      Get.snackbar("Field Check", "Please enter both Unique Parent Code and Mobile Number.");
      return;
    }

    try {
      isLoading.value = true;

      // Query the 'parents' collection for matching credentials
      final parentSnap = await FirebaseFirestore.instance
          .collection('parents')
          .where('parentCode', isEqualTo: code)
          .where('primaryPhone', isEqualTo: phone)
          .limit(1)
          .get();

      if (parentSnap.docs.isEmpty) {
        Get.snackbar("Auth Fail", "No parent profile matches the entered Code and Mobile number.");
        return;
      }

      final parentDoc = parentSnap.docs.first;
      final parentEmail = parentDoc.data()['email'] ?? '';

      if (parentEmail.isEmpty) {
        Get.snackbar("Auth Error", "Your profile email is missing in the registry. Please contact admin staff.");
        return;
      }

      // Generate a mock 6-digit OTP
      final random = Random();
      final mockOtp = (100000 + random.nextInt(900000)).toString();

      // Simulate sending SMS via SnackBar/Dialog
      Get.snackbar(
        "SIMULATED SMS",
        "Your verification OTP code is: $mockOtp",
        duration: const Duration(seconds: 8),
        backgroundColor: Colors.indigo,
        colorText: Colors.white,
        snackPosition: SnackPosition.BOTTOM,
      );

      // Navigate to OTP page, passing credentials and generated OTP
      Get.toNamed(
        Routes.OTP,
        arguments: {
          'email': parentEmail,
          'code': code,
          'phone': phone,
          'otp': mockOtp,
        },
      );
    } catch (e) {
      Get.snackbar("Error", "Authentication check failed: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
