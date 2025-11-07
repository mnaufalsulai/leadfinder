import 'package:flutter/material.dart';
import '../../theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'dart:math' as math;


class GreenButton extends StatefulWidget {
  final String label;
  final VoidCallback ? onTap;

  const GreenButton({
    super.key,
    required this.label,
    this.onTap,
  });

  @override
  State < GreenButton > createState() => _GreenButtonState();
}

class _GreenButtonState extends State < GreenButton > {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
            curve: Curves.easeInOut,
            transform: Matrix4.translationValues(0, _isHovered ? -1.0 : 0, 0),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: _isHovered ?
                const Color(0xFF0AAA45): const Color(0xFF0BBB4F),
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: _isHovered ?
                  [
                    BoxShadow(
                      color: const Color(0xFF0BBB4F).withOpacity(0.1),
                        blurRadius: 2,
                        offset: const Offset(0, 4),
                    )
                  ] :
                  [],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Transform.rotate(
  angle: math.pi / 2, // rotasi 90° ke kanan
  child: const PhosphorIcon(
    PhosphorIconsLight.paperPlane,
    color: Colors.white,
    size: 18,
  ),
),
                    const SizedBox(width: 8),
                      Text(
                        widget.label,
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                ],
              ),
        ),
      ),
    );
  }
}