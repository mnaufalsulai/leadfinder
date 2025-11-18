import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class SidebarHeader extends StatefulWidget {
  final VoidCallback? onCollapse;
  const SidebarHeader({super.key, this.onCollapse});

  @override
  State<SidebarHeader> createState() => _SidebarHeaderState();
}

class _SidebarHeaderState extends State<SidebarHeader> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Bagian kiri: Logo + Nama Brand
          Row(
            children: [
              Image.asset(
                'assets/image/dmchamp_logo.png',
                height: 32,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 10),
            ],
          ),

          // Bagian kanan: Tombol collapse (ikon <<)
          MouseRegion(
            onEnter: (_) => setState(() => isHovered = true),
            onExit: (_) => setState(() => isHovered = false),
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: widget.onCollapse ?? () {},
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color:
                      isHovered  ? const Color(0xFFF9FAFB) : Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Center(
                  child: PhosphorIcon(
                    PhosphorIconsLight.caretCircleDoubleLeft,
                    size: 24,
                    color: Colors.black87,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
