import 'package:flutter/material.dart';

enum InputVariant { standard, outlined, filled }

class CustomInput extends StatelessWidget {
  final String hintText;
  final InputVariant variant;
  final IconData? prefixIcon;
  final bool obscureText;
  final TextEditingController? controller;

  const CustomInput({
    super.key,
    required this.hintText,
    this.variant = InputVariant.standard,
    this.prefixIcon,
    this.obscureText = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return _buildInput();
  }

  Widget _buildInput() {
    switch (variant) {
      case InputVariant.standard:
        return _buildStandardInput();
      case InputVariant.outlined:
        return _buildOutlinedInput();
      case InputVariant.filled:
        return _buildFilledInput();
    }
  }

  Widget _buildStandardInput() {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        enabledBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFFBDBDBD), width: 1),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF2196F3), width: 2),
        ),
        hintStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 16),
        prefixIconColor: const Color(0xFF757575),
      ),
      style: const TextStyle(fontSize: 16, color: Color(0xFF212121)),
    );
  }

  Widget _buildOutlinedInput() {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFFBDBDBD), width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        hintStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 16),
        prefixIconColor: const Color(0xFF757575),
      ),
      style: const TextStyle(fontSize: 16, color: Color(0xFF212121)),
    );
  }

  Widget _buildFilledInput() {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        hintText: hintText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        filled: true,
        fillColor: const Color(0xFFF5F5F5),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF2196F3), width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        hintStyle: const TextStyle(color: Color(0xFF9E9E9E), fontSize: 16),
        prefixIconColor: const Color(0xFF757575),
      ),
      style: const TextStyle(fontSize: 16, color: Color(0xFF212121)),
    );
  }
}
