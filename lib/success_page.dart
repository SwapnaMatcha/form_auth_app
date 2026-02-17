import 'package:flutter/material.dart';
import 'package:form_auth_app/login_page.dart';

import 'common_button.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key});

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /// Success Icon
                Image.asset(
                  'assets/Success-PNG-Image.png',
                  height: 100,
                ),

                const SizedBox(height: 30),

                /// Main Title
                const Text(
                  "Login Successful!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 12),

                /// Subtitle
                const Text(
                  "Welcome back 👋",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 40),

                /// Button
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: CommonButton(
                    text: "Go to Home",
                    callback: () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                            (route) => false,
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
