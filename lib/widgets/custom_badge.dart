import 'package:flutter/material.dart';

enum BadgeVariant { info, success, warning, error }

class CustomBadge extends StatelessWidget {
  final String text;
  final BadgeVariant variant;

  const CustomBadge({
    super.key,
    required this.text,
    this.variant = BadgeVariant.info,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: _getBackgroundColor().withOpacity(0.3),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        text,
        style: TextStyle(
          color: _getTextColor(),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (variant) {
      case BadgeVariant.info:
        return const Color(0xFF2196F3);
      case BadgeVariant.success:
        return const Color(0xFF4CAF50);
      case BadgeVariant.warning:
        return const Color(0xFFFF9800);
      case BadgeVariant.error:
        return const Color(0xFFF44336);
    }
  }

  Color _getTextColor() {
    return Colors.white;
  }
}
