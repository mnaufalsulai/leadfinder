import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'chat_list_item/chat_item.dart';

class Chats extends StatefulWidget {
  final List chats;
  final int selectedIndex;
  final Function(int) onSelect;

  const Chats({
    super.key,
    required this.chats,
    required this.selectedIndex,
    required this.onSelect,
  });

  @override
  State<Chats> createState() => _ChatsState();
}

class _ChatsState extends State<Chats> {
  int? hoveredIndex;

  @override
  Widget build(BuildContext context) {
    // ROOT is Container (not Expanded) — Expanded inside Column is allowed.
    return Container(
      width: double.infinity,
      decoration: ShapeDecoration(
        color: Colors.white,
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFEFEFEF)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER (tetap sama)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              border: Border(
                bottom: BorderSide(width: 0.5, color: Color(0xFFDDDDDD)),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'All chats',
                      style: TextStyle(
                        color: Color(0xFF111928),
                        fontSize: 18,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      PhosphorIconsRegular.caretDown,
                      size: 20,
                      color: Colors.grey[700],
                    )
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    border: Border.all(width: 0.5, color: const Color(0xFFDDDDDD)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        PhosphorIconsRegular.magnifyingGlass,
                        size: 20,
                        color: Colors.grey[700],
                      ),
                      const SizedBox(width: 10),
                      const Expanded(
                        child: Text(
                          "Search a campaign..",
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.black54,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "10 Chats",
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF566F8F),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFFDDDDDD)),
                      ),
                      child: Icon(
                        PhosphorIconsRegular.funnel,
                        size: 20,
                        color: Colors.grey[700],
                      ),
                    )
                  ],
                )
              ],
            ),
          ),

          // CHAT LIST
          Expanded(
            child: ListView.builder(
              itemCount: widget.chats.length,
              itemBuilder: (context, i) {
                final item = widget.chats[i];

                return MouseRegion(
                  onEnter: (_) => setState(() => hoveredIndex = i),
                  onExit: (_) => setState(() => hoveredIndex = null),
                  child: ChatItem(
                    initials: item["initials"],
                    name: item["name"],
                    message: item["messages"].last["text"],
                    date: item["lastActive"],
                    isSelected: widget.selectedIndex == i,
                    isHovered: hoveredIndex == i,
                    onTap: () => widget.onSelect(i),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
