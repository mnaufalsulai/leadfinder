import 'package:flutter/material.dart';
import '../../theme/app_text_styles.dart';

class SidebarItem extends StatefulWidget {
  final Widget icon;
  final Widget label; // bukan String
  final bool active;
  final VoidCallback? onTap; // ubah jadi nullable
  final double iconSize; // <— tambahkan properti baru
  final Color? backgroundColor;
  final Color? hoverColor;

  const SidebarItem({
    super.key,
    required this.icon,
    required this.label,
    this.active = false,
    this.onTap,
    this.iconSize = 20.0, // <— default size
    this.backgroundColor, // ✅ bisa dikirim dari luar
    this.hoverColor,       // ✅ opsional, hover custom
  });

  @override
  State<SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<SidebarItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isActive = widget.active;
    final bool isHovered = _isHovered;
    
    final bgColor = widget.backgroundColor ??
        (isActive
            ? const Color(0xFFF5F6F8)
            : isHovered
                ? (widget.hoverColor ?? const Color(0xFFF9FAFB))
                : Colors.white);

    final iconColor = isActive || isHovered
        ? const Color(0xFF0BBB4F)
        : Colors.black54;

    final textColor = isActive || isHovered
        ? Colors.black87
        : Colors.black54;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          margin: const EdgeInsets.only(bottom: 6),
          decoration: BoxDecoration(
  color: bgColor,
  borderRadius: BorderRadius.circular(8),
),
child: ListTile(
  leading: IconTheme(
    data: IconThemeData(
      color: iconColor,
      size: widget.iconSize,
    ),
    child: widget.icon,
  ),
  title: DefaultTextStyle.merge(
  style: AppTextStyles.bodyMedium.copyWith(color: textColor),
  child: widget.label,
),

  contentPadding: const EdgeInsets.symmetric(horizontal: 12),
  dense: true,
),

        ),
      ),
    );
  }
}
