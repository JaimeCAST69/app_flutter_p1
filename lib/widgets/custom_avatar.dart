import 'package:flutter/material.dart';

enum AvatarVariant { circular, rounded, square }

class CustomAvatar extends StatelessWidget {
  final String? imageUrl;
  final String? initials;
  final AvatarVariant variant;
  final double size;
  final Color? backgroundColor;

  const CustomAvatar({
    super.key,
    this.imageUrl,
    this.initials,
    this.variant = AvatarVariant.circular,
    this.size = 48.0,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size, child: _buildAvatar());
  }

  Widget _buildAvatar() {
    final Color bgColor = backgroundColor ?? _getDefaultBackgroundColor();
    final Widget content = _buildAvatarContent();

    switch (variant) {
      case AvatarVariant.circular:
        return _buildCircularAvatar(content, bgColor);
      case AvatarVariant.rounded:
        return _buildRoundedAvatar(content, bgColor);
      case AvatarVariant.square:
        return _buildSquareAvatar(content, bgColor);
    }
  }

  Widget _buildAvatarContent() {
    if (imageUrl != null && imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: _getBorderRadius(),
        child: Image.network(
          imageUrl!,
          fit: BoxFit.cover,
          width: size,
          height: size,
          errorBuilder: (context, error, stackTrace) {
            return _buildInitialsContent();
          },
        ),
      );
    } else {
      return _buildInitialsContent();
    }
  }

  Widget _buildInitialsContent() {
    return Center(
      child: Text(
        initials ?? '?',
        style: TextStyle(
          color: Colors.white,
          fontSize: size * 0.4,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildCircularAvatar(Widget content, Color bgColor) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: content,
    );
  }

  Widget _buildRoundedAvatar(Widget content, Color bgColor) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(12), child: content),
    );
  }

  Widget _buildSquareAvatar(Widget content, Color bgColor) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bgColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: content,
    );
  }

  BorderRadius _getBorderRadius() {
    switch (variant) {
      case AvatarVariant.circular:
        return BorderRadius.circular(size / 2);
      case AvatarVariant.rounded:
        return BorderRadius.circular(12);
      case AvatarVariant.square:
        return BorderRadius.zero;
    }
  }

  Color _getDefaultBackgroundColor() {
    final colors = [
      const Color(0xFF2196F3),
      const Color(0xFF4CAF50),
      const Color(0xFFFF9800),
      const Color(0xFF9C27B0),
      const Color(0xFFF44336),
    ];
    // Use hash of initials to get consistent color
    final hash = initials?.hashCode ?? 0;
    return colors[hash.abs() % colors.length];
  }
}
