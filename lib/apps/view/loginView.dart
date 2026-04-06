import 'dart:ui';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui_task/apps/controller/controller.dart';
import 'package:ui_task/apps/customeWidget/customeTextfilled.dart';
import 'package:get/get.dart';
import 'package:ui_task/apps/data/allcolor.dart';
import 'package:ui_task/apps/view/forgetview.dart';
import 'package:ui_task/apps/view/registrationview.dart';

class Loginview extends StatelessWidget {
  const Loginview({super.key});

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.put(AuthController());
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0.0, -1.2),
                radius: 1.3,
                colors: [Color(0xFF1F1F1F), Colors.black],
              ),
            ),
          ),
          Positioned(
            left: 7,
            right: -40,
            child: Transform.rotate(
              angle: 0.1,
              child: ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 22.0, sigmaY: 22.0),
                child: SvgPicture.asset(
                  "assets/image/topdesign.svg",
                  height: 388.57,
                  width: 485,
                ),
              ),
            ),
          ),

          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 250,
            child: CustomPaint(painter: DotPatternPainter()),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30.0),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  Text(
                    "Welcome to\nPrecise Clock!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Log in to your account to begin.",
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
                  ),

                  const SizedBox(height: 45),

                  Form(
                    key: authController.loginkey,
                    child: Column(
                      children: [
                        Custometextfilled(
                          keyboardType: TextInputType.emailAddress,
                          Validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your Email";
                            }
                            if(!GetUtils.isEmail(value)){
                              return "";
                            }
                          },
                          controller: authController.emailclt,
                          hintText: 'm@example.com',
                          text: 'Email',
                        ),
                        const SizedBox(height: 20),
                        Obx(
                          () => Custometextfilled(
                            keyboardType: TextInputType.visiblePassword,
                            controller: authController.passwordclt,
                            hintText: '••••••••••••',
                            text: 'Password',
                            icons: InkWell(
                              onTap: () {
                                authController.togglePassword();
                              },
                              child: authController.ispassword.value
                                  ? Icon(Icons.visibility_outlined)
                                  : Icon(Icons.visibility_off_outlined),
                            ),

                            obscureText: authController.ispassword.value,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 35),

                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: Obx(
                      () => authController.isloding.value
                          ? Center(child: CircularProgressIndicator())
                          : ElevatedButton(
                              onPressed: () {
                                if (authController.emailclt.text.isNotEmpty &&
                                    authController
                                        .passwordclt
                                        .text
                                        .isNotEmpty) {
                                  authController.getlogin();
                                }else{
                                  SizedBox();
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: const Text(
                                "Login",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                    ),
                  ),
                  SizedBox(height: 15),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.inter(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                      children: [
                        TextSpan(
                          text: "Don't have an account? ",
                          style: GoogleFonts.inter(
                            fontSize: 14,
                            color: Allcolor.whitecolor,
                          ),
                        ),
                        TextSpan(
                          text: "Sign Up",
                          style: GoogleFonts.inter(
                            color: Allcolor.secondarycolor,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                            fontSize: 16,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              Get.to(() => const Registrationview());
                            },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),
                  TextButton(
                    onPressed: () {
                      Get.to(ForgetView());
                    },
                    child: Text(
                      "Forget Your Password",
                      style: GoogleFonts.inter(
                        color: Colors.grey,
                        decoration: TextDecoration.underline,
                        fontSize: 14,
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),

                  SvgPicture.asset(
                    "assets/image/text.svg",
                    height: 40,
                    width: 140,
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DotPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double spacing = 20.0;
    double dotRadius = 0.8;

    Offset center = Offset(size.width / 2, size.height / 1.1);

    double maxRadius = size.width * 0.5;

    for (double i = 0; i < size.width; i += spacing) {
      for (double j = 0; j < size.height; j += spacing) {
        Offset dotPosition = Offset(i, j);

        double distance = (dotPosition - center).distance;

        if (distance < maxRadius) {
          double opacity = (1.0 - (distance / maxRadius)).clamp(0.0, 0.15);

          final paint = Paint()
            ..color = Colors.white.withOpacity(opacity)
            ..style = PaintingStyle.fill;

          canvas.drawCircle(dotPosition, dotRadius, paint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
