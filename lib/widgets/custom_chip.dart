import 'package:flutter/material.dart';

enum ChipVariant { defaultChip, outlined, colored }

class CustomChip extends StatelessWidget {
  final String label;
  final ChipVariant variant;
  final VoidCallback? onDeleted;
  final bool selected;

  const CustomChip({
    super.key,
    required this.label,
    this.variant = ChipVariant.defaultChip,
    this.onDeleted,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return _buildChip();
  }

  Widget _buildChip() {
    switch (variant) {
      case ChipVariant.defaultChip:
        return _buildDefaultChip();
      case ChipVariant.outlined:
        return _buildOutlinedChip();
      case ChipVariant.colored:
        return _buildColoredChip();
    }
  }

  Widget _buildDefaultChip() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: onDeleted != null ? 12 : 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF2196F3) : const Color(0xFFE0E0E0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : const Color(0xFF424242),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDeleted,
              child: Icon(
                Icons.close,
                size: 16,
                color: selected ? Colors.white : const Color(0xFF757575),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildOutlinedChip() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: onDeleted != null ? 12 : 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: selected
            ? const Color(0xFF2196F3).withOpacity(0.1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: selected ? const Color(0xFF2196F3) : const Color(0xFFBDBDBD),
          width: 1.5,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected
                  ? const Color(0xFF2196F3)
                  : const Color(0xFF424242),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDeleted,
              child: Icon(
                Icons.close,
                size: 16,
                color: selected
                    ? const Color(0xFF2196F3)
                    : const Color(0xFF757575),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildColoredChip() {
    final colors = [
      const Color(0xFF4CAF50),
      const Color(0xFF9C27B0),
      const Color(0xFFFF9800),
      const Color(0xFFF44336),
    ];
    final colorIndex = label.hashCode.abs() % colors.length;
    final chipColor = colors[colorIndex];

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: onDeleted != null ? 12 : 16,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: selected ? chipColor : chipColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              color: selected ? Colors.white : chipColor,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (onDeleted != null) ...[
            const SizedBox(width: 8),
            GestureDetector(
              onTap: onDeleted,
              child: Icon(
                Icons.close,
                size: 16,
                color: selected ? Colors.white : chipColor,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
