import 'package:flutter/material.dart';

class CommonPasswordField extends StatefulWidget {
  const CommonPasswordField({
    super.key,
    required this.title,
    required this.iconData,
    required this.hintText,
    required this.controller,
    this.onChanged,
    this.isPasswordEmpty = false,
    this.isPasswordValid = false,
    this.isConfirmPasswordError = false,
  });

  final String title;
  final IconData iconData;
  final String hintText;
  final TextEditingController controller;
  final Function(String)? onChanged;
  final bool isPasswordEmpty;
  final bool isPasswordValid;
  final bool isConfirmPasswordError;

  @override
  State<CommonPasswordField> createState() => _CommonPasswordFieldState();
}

class _CommonPasswordFieldState extends State<CommonPasswordField> {
  bool _isObscure = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// Label
        Row(
          children: [
            Icon(
              widget.iconData,
              size: 20,
              color: Colors.black87,
            ),
            const SizedBox(width: 8),
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),

        const SizedBox(height: 8),

        /// Password Field
        TextFormField(
          controller: widget.controller,
          obscureText: _isObscure,
          onChanged: widget.onChanged,
          decoration: InputDecoration(
            hintText: widget.hintText,
            filled: true,
            fillColor: Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),

            /// Error Handling
            errorText: widget.isConfirmPasswordError
                ? "Passwords do not match"
                : widget.isPasswordEmpty
                ? "Password is required"
                : widget.isPasswordValid
                ? "Minimum length is 6 characters"
                : null,

            errorStyle: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),

            /// Borders
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.blue,
                width: 1.5,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 1.2,
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Colors.red,
                width: 1.5,
              ),
            ),

            /// Visibility Toggle
            suffixIcon: IconButton(
              icon: Icon(
                _isObscure
                    ? Icons.visibility_off
                    : Icons.visibility,
                color: Colors.grey,
              ),
              onPressed: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}