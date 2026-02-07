import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomTextField extends StatefulWidget {
  final String hintText;
  final bool passWordTestField;
  final TextEditingController controller;
  const CustomTextField({
    super.key,
    required this.hintText,
    required this.passWordTestField,
    required this.controller,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool obscureText = false;
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      obscureText: widget.passWordTestField ? obscureText : false,
      decoration: InputDecoration(
        labelText: widget.hintText,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0.r)),
        suffixIcon: widget.passWordTestField
            ? IconButton(
                onPressed: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.remove_red_eye,
                ),
              )
            : null,
      ),
    );
  }
}
