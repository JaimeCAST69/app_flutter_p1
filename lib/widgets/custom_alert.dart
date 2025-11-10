import 'package:flutter/material.dart';

enum AlertVariant { info, success, warning, error }

class CustomAlert extends StatelessWidget {
  final String message;
  final AlertVariant variant;
  final IconData? icon;
  final VoidCallback? onClose;

  const CustomAlert({
    super.key,
    required this.message,
    this.variant = AlertVariant.info,
    this.icon,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _getBackgroundColor(),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: _getBorderColor(), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon ?? _getDefaultIcon(), color: _getIconColor(), size: 24),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                color: _getTextColor(),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (onClose != null) ...[
            const SizedBox(width: 12),
            GestureDetector(
              onTap: onClose,
              child: Icon(Icons.close, color: _getIconColor(), size: 20),
            ),
          ],
        ],
      ),
    );
  }

  Color _getBackgroundColor() {
    switch (variant) {
      case AlertVariant.info:
        return const Color(0xFFE3F2FD);
      case AlertVariant.success:
        return const Color(0xFFE8F5E8);
      case AlertVariant.warning:
        return const Color(0xFFFFF3E0);
      case AlertVariant.error:
        return const Color(0xFFFFEBEE);
    }
  }

  Color _getBorderColor() {
    switch (variant) {
      case AlertVariant.info:
        return const Color(0xFF2196F3);
      case AlertVariant.success:
        return const Color(0xFF4CAF50);
      case AlertVariant.warning:
        return const Color(0xFFFF9800);
      case AlertVariant.error:
        return const Color(0xFFF44336);
    }
  }

  Color _getIconColor() {
    return _getBorderColor();
  }

  Color _getTextColor() {
    switch (variant) {
      case AlertVariant.info:
        return const Color(0xFF1565C0);
      case AlertVariant.success:
        return const Color(0xFF2E7D32);
      case AlertVariant.warning:
        return const Color(0xFFE65100);
      case AlertVariant.error:
        return const Color(0xFFC62828);
    }
  }

  IconData _getDefaultIcon() {
    switch (variant) {
      case AlertVariant.info:
        return Icons.info_outline;
      case AlertVariant.success:
        return Icons.check_circle_outline;
      case AlertVariant.warning:
        return Icons.warning_outlined;
      case AlertVariant.error:
        return Icons.error_outline;
    }
  }
}
