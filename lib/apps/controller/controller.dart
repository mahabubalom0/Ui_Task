import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ui_task/apps/view/buttom_navBar.dart';
import 'package:ui_task/apps/view/loginView.dart';

class AuthController extends GetxController {
  RxBool ispassword = RxBool(false);
  final TextEditingController emailclt = TextEditingController();
  final TextEditingController passwordclt = TextEditingController();
  final auth = FirebaseAuth.instance;
  final loginkey = GlobalKey<FormState>();
  final registerkey = GlobalKey<FormState>();
  RxBool isloding = RxBool(false);

  void togglePassword() {
    ispassword.value = !ispassword.value;
  }

  void getegister() async {
    if (registerkey.currentState!.validate()) {
      try {
        isloding.value = true;

        final credential = await auth.createUserWithEmailAndPassword(
          email: emailclt.text.trim(),
          password: passwordclt.text.trim(),
        );
        Get.to(Loginview());
        Get.snackbar("Success", "Your account created successfully");
      } catch (e) {
        Exception(e.toString());
      } finally {
        isloding.value = false;
        passwordclt.clear();
        emailclt.clear();
      }
    }
  }

  Future<void> getlogin() async {
    if (!loginkey.currentState!.validate()) {
      Get.snackbar("Error", "Check your email and password");
      return;
    }

    isloding.value = true;

    try {
      await auth.signInWithEmailAndPassword(
        email: emailclt.text.trim(),
        password: passwordclt.text.trim(),
      );
      Get.to(ButtomNavbar());
      Get.snackbar(
        "Success",
        "Your Login Successfully",
        backgroundColor: Colors.purple,
        icon: Icon(Icons.check_circle),
      );
    } on FirebaseAuthException catch (e) {
      Get.snackbar(
        "Login Failed",
        "Something went wrong",
        duration: Duration(seconds: 5),
      );
    } finally {
      isloding.value = false;
      passwordclt.clear();
      emailclt.clear();
    }
  }

  Future<void> forgetPassword(String email) async {
    if (email.isEmpty) {
      Get.snackbar(
        "Error",
        "Please enter your email",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return;
    }

    try {
      await auth.sendPasswordResetEmail(email: email.trim());
      Get.snackbar(
        "Success",
        "Password reset link sent to your email!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        "Error",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
