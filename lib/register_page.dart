import 'package:flutter/material.dart';
import 'package:form_auth_app/common_button.dart';
import 'package:form_auth_app/login_page.dart';
import 'common_password_field.dart';
import 'common_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
  TextEditingController();

  bool isNameEmpty = false;
  bool isEmailEmpty = false;
  bool isEmailInvalid = false;
  bool isPasswordEmpty = false;
  bool isPasswordInvalid = false;
  bool isConfirmPasswordError = false;

  void _validateAndSubmit() {
    setState(() {
      final name = nameController.text.trim();
      final email = emailController.text.trim();
      final password = passwordController.text;
      final confirmPassword = confirmPasswordController.text;

      isNameEmpty = name.isEmpty;

      isEmailEmpty = email.isEmpty;
      isEmailInvalid = email.isNotEmpty && !email.contains('@');

      isPasswordEmpty = password.isEmpty;
      isPasswordInvalid =
          password.isNotEmpty && password.length < 6;

      isConfirmPasswordError =
          confirmPassword.isNotEmpty &&
              confirmPassword != password;
    });

    if (!isNameEmpty &&
        !isEmailEmpty &&
        !isEmailInvalid &&
        !isPasswordEmpty &&
        !isPasswordInvalid &&
        !isConfirmPasswordError) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const LoginPage(),
        ),
      );
    }
  }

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
                padding:
                const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 40),

                    const Text(
                      "Register",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 50),

                    /// Name Field (Using modern style directly)
                    CommonTextField(
                      title: "Name",
                      hintText: "Enter your name",
                      iconData: Icons.person,
                      controller: nameController,
                      isEmailEmpty: isNameEmpty,
                      validEmail: false,
                      onChanged: (value) {
                        setState(() {
                          isNameEmpty = value.isEmpty;
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    /// Email
                    CommonTextField(
                      title: "Email",
                      hintText: "Enter your email",
                      iconData: Icons.email,
                      controller: emailController,
                      isEmailEmpty: isEmailEmpty,
                      validEmail: isEmailInvalid,
                      onChanged: (value) {
                        setState(() {
                          isEmailEmpty = value.isEmpty;
                          isEmailInvalid =
                              value.isNotEmpty &&
                                  !value.contains('@');
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    /// Password
                    CommonPasswordField(
                      title: "Password",
                      hintText: "Enter password",
                      iconData: Icons.lock,
                      controller: passwordController,
                      isPasswordEmpty: isPasswordEmpty,
                      isPasswordValid: isPasswordInvalid,
                      onChanged: (value) {
                        setState(() {
                          isPasswordEmpty = value.isEmpty;
                          isPasswordInvalid =
                              value.isNotEmpty &&
                                  value.length < 6;
                        });
                      },
                    ),

                    const SizedBox(height: 24),

                    /// Confirm Password
                    CommonPasswordField(
                      title: "Confirm Password",
                      hintText: "Re-enter password",
                      iconData: Icons.lock,
                      controller:
                      confirmPasswordController,
                      isPasswordEmpty: false,
                      isPasswordValid: false,
                      isConfirmPasswordError:
                      isConfirmPasswordError,
                      onChanged: (value) {
                        setState(() {
                          isConfirmPasswordError =
                              value !=
                                  passwordController.text;
                        });
                      },
                    ),

                    const SizedBox(height: 40),

                    SizedBox(
                      height: 52,
                      child: CommonButton(
                        text: "Register",
                        callback: _validateAndSubmit,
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