import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChatItem extends StatelessWidget {
  final String initials;
  final String name;
  final String message;
  final String date;
  final bool isSelected;
  final bool isHovered;
  final VoidCallback onTap;

  const ChatItem({
    super.key,
    required this.initials,
    required this.name,
    required this.message,
    required this.date,
    required this.isSelected,
    required this.isHovered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = isSelected
        ? const Color(0x1925D366)
        : isHovered
            ? const Color(0xFFF5F7FA)
            : Colors.white;

    return GestureDetector(                          // <-- DIPINDAH KE PALING ATAS
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: bgColor,
          border: const Border(
            bottom: BorderSide(width: 0.5, color: Color(0xFFDDDDDD)),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =====================================================
            // FIRST ROW (avatar + name + date + message)
            // =====================================================
            Row(
              children: [
                // Avatar
                Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: isSelected
                        ? const LinearGradient(
                            colors: [Color(0xFF00B045), Color(0xFF25D366)],
                          )
                        : const LinearGradient(
                            colors: [Color(0xFFE5E7EB), Color(0xFFE5E7EB)],
                          ),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    initials,
                    style: TextStyle(
                      color: isSelected ? Colors.white : const Color(0xFF566F8F),
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                // Name + message
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(                                // FIX TAMBAHAN
                            child: Text(
                              name,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFF111928),
                                fontSize: 14,
                                fontFamily: 'Inter',
                              ),
                            ),
                          ),

                          const SizedBox(width: 8),

                          Text(
                            date,
                            style: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF8899A8),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 4),

                      Text(
                        message,
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF566F8F),
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),

            const SizedBox(height: 10),

            // =====================================================
            // ACTION ICONS (selalu muncul)
            // =====================================================
            Padding(
              padding: const EdgeInsets.only(left: 50),
              child: Row(
                children: const [
                  _ActionIcon(PhosphorIconsLight.archive),
                  SizedBox(width: 14),
                  _ActionIcon(PhosphorIconsLight.trash),
                  SizedBox(width: 14),
                  _ActionIcon(PhosphorIconsLight.phone),
                  SizedBox(width: 14),
                  _ActionIcon(PhosphorIconsLight.warningCircle),
                  SizedBox(width: 14),
                  _ActionIcon(PhosphorIconsLight.chatCenteredDots),
                  SizedBox(width: 14),
                  _ActionIcon(PhosphorIconsLight.image),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionIcon extends StatelessWidget {
  final IconData icon;
  const _ActionIcon(this.icon);

  @override
  Widget build(BuildContext context) {
    return Icon(
      icon,
      size: 14,
      color: const Color(0xFF566F8F),
    );
  }
}
