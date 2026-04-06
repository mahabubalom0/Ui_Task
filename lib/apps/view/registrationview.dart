import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ui_task/apps/controller/controller.dart';
import 'package:ui_task/apps/customeWidget/customeTextfilled.dart';
import 'package:get/get.dart';

class Registrationview extends StatelessWidget {
  const Registrationview({super.key});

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
                    "Welcome to DeskPilot!",
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "Create  in to your account to begin.",
                    style: GoogleFonts.inter(color: Colors.grey, fontSize: 14),
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 45),

                  Form(
                    key: authController.registerkey,
                    child: Column(
                      children: [
                        Custometextfilled(
                          obscureText: true,
                          controller: authController.emailclt,
                          Validator: (value) {
                            if (value!.isEmpty) {
                              return "Enter Your Email";
                            }
                            if (!GetUtils.isEmail(value)) {
                              return "";
                            }
                          },
                          hintText: 'm@example.com',
                          text: 'Email',
                        ),
                        const SizedBox(height: 20),
                        Obx(
                          () => Custometextfilled(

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
                                  authController.getegister();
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
                                "Registration",
                                style: TextStyle(
                                  fontWeight: FontWeight.w900,
                                  fontSize: 17,
                                ),
                              ),
                            ),
                    ),
                  ),

                  const SizedBox(height: 15),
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
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.2)
      ..strokeWidth = 1.2;

    double spacing = 18.0;

    for (double i = 0; i < size.width; i += spacing) {
      for (double j = 0; j < size.height; j += spacing) {
        canvas.drawCircle(Offset(i, j), 0.8, paint);
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
