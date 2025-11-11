import 'package:flutter/material.dart';

enum ProgressVariant { linear, circular, custom }

class CustomProgress extends StatelessWidget {
  final double? value;
  final ProgressVariant variant;
  final Color? color;
  final Color? backgroundColor;
  final bool isAnimated;

  const CustomProgress({
    super.key,
    this.value,
    this.variant = ProgressVariant.linear,
    this.color,
    this.backgroundColor,
    this.isAnimated = false,
  });

  @override
  Widget build(BuildContext context) {
    return _buildProgress();
  }

  Widget _buildProgress() {
    switch (variant) {
      case ProgressVariant.linear:
        return _buildLinearProgress();
      case ProgressVariant.circular:
        return _buildCircularProgress();
      case ProgressVariant.custom:
        return _buildCustomProgress();
    }
  }

  Widget _buildLinearProgress() {
    return SizedBox(
      height: 8,
      child: LinearProgressIndicator(
        value: value,
        color: color ?? const Color(0xFF2196F3),
        backgroundColor: backgroundColor ?? const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }

  Widget _buildCircularProgress() {
    return SizedBox(
      width: 48,
      height: 48,
      child: CircularProgressIndicator(
        value: value,
        color: color ?? const Color(0xFF2196F3),
        backgroundColor: backgroundColor ?? const Color(0xFFE0E0E0),
        strokeWidth: 4,
      ),
    );
  }

  Widget _buildCustomProgress() {
    return Container(
      width: 200,
      height: 12,
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: [
          if (value != null)
            Container(
              width: 200 * value!,
              height: 12,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    color ?? const Color(0xFF4CAF50),
                    (color ?? const Color(0xFF4CAF50)).withOpacity(0.8),
                  ],
                ),
                borderRadius: BorderRadius.circular(6),
                boxShadow: [
                  BoxShadow(
                    color: (color ?? const Color(0xFF4CAF50)).withOpacity(0.3),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            )
          else
            Container(
              width: 200,
              height: 12,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(6)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  color: color ?? const Color(0xFF4CAF50),
                  backgroundColor: Colors.transparent,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
