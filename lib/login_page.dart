import 'package:flutter/material.dart';
import 'package:form_auth_app/common_button.dart';
import 'package:form_auth_app/register_page.dart';
import 'package:form_auth_app/success_page.dart';

import 'common_password_field.dart';
import 'common_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  String email = '';
  String password = '';
  bool isPasswordValid = false;
  bool isPasswordEmpty = false;
  bool validEmail = false;
  bool isEmailEmpty = false;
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
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),

                    /// Main Title
                    const Text(
                      "Login",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 60),

                    /// Email Field
                    CommonTextField(
                      title: "Email",
                      hintText: "Enter your email",
                      iconData: Icons.email,
                      controller: emailController,
                      isEmailEmpty: isEmailEmpty,
                      validEmail: validEmail,
                      onChanged: (value) {
                        setState(() {
                          isEmailEmpty = value.isEmpty;
                          validEmail =
                              value.isNotEmpty && !value.contains('@');
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    /// Password Field
                    CommonPasswordField(
                      title: "Password",
                      hintText: "Enter your password",
                      iconData: Icons.lock,
                      controller: passwordController,
                      onChanged: (value) {
                        setState(() {
                          isPasswordEmpty = value.isEmpty;
                          isPasswordValid =
                              value.isNotEmpty && value.length < 6;
                        });
                      },
                      isPasswordEmpty: isPasswordEmpty,
                      isPasswordValid: isPasswordValid,
                    ),

                    const SizedBox(height: 40),

                    /// Login Button
                    SizedBox(
                      height: 52,
                      child: CommonButton(
                        text: "Login",
                        callback: (!isEmailEmpty &&
                            !validEmail &&
                            !isPasswordValid &&
                            !isPasswordEmpty)
                            ? () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) =>
                              const SuccessPage(),
                            ),
                          );
                        }
                            : null,
                      ),
                    ),

                    const SizedBox(height: 30),

                    /// Register Section
                    Center(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (context) =>
                              const RegisterPage(),
                            ),
                          );
                        },
                        child: RichText(
                          text: const TextSpan(
                            style: TextStyle(fontSize: 15),
                            children: [
                              TextSpan(
                                text: "Don't have an account? ",
                                style: TextStyle(color: Colors.black87),
                              ),
                              TextSpan(
                                text: "Register",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
