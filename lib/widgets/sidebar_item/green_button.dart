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
 gradient: const LinearGradient(
  colors: [
    Color(0xFF00B045), // hijau tua di atas
    Color(0xFF25D366), // hijau muda di bawah
  ],
  begin: Alignment.topCenter,    // ⬆️ mulai dari atas
  end: Alignment.bottomCenter,   // ⬇️ berakhir di bawah
),
  borderRadius: BorderRadius.circular(8),
  boxShadow: [
    BoxShadow(
      color: const Color(0xFF25D366).withOpacity(0.2),
      blurRadius: 6,
      offset: const Offset(0, 4),
    ),
  ],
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