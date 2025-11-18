import 'package:flutter/material.dart';
import 'widgets/sidebar_item/sidebar.dart';
import 'widgets/chat_list.dart';
import 'widgets/chat_area.dart';
import 'widgets/chat_header.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainLayout(),
    );
  }
}

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int selectedIndex = 0;

  final List<Map<String, dynamic>> chats = [
    {
      "initials": "MN",
      "name": "Muhammad Naufal Sulaiman",
      "lastActive": "10 months ago",
      "messages": [
        {"from": "user", "text": "Hi, I’m having trouble connecting my Mailchimp account."},
        {"from": "me", "text": "Sure, I can help you with that!"},
      ],
    },
    {
      "initials": "KW",
      "name": "Kristin Watson",
      "lastActive": "2 days ago",
      "messages": [
        {"from": "me", "text": "Hello Kristin, how can I help?"},
        {"from": "user", "text": "Can you check my account issue?"},
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Background container
        decoration: const BoxDecoration(
          color: Color(0xFFDDDDDD),
        ),
        child: Row(
          children: [
            // Sidebar
            const Sidebar(),

            Expanded(
              child: Container(
                color: const Color(0xFFF8F8F8),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1200),
                  child: Column(
                    children: [
                      // Header
                      const ChatHeader(),

                      // CHAT SECTION (ChatList + ChatArea)
                      Expanded(
                        child: Row(
                          children: [
                            // CHAT LIST (Left Panel)
                            SizedBox (
                              width: 350,
                              child: Chats(
                                chats: chats,
                                selectedIndex: selectedIndex,
                                onSelect: (i) {
                                  setState(() {
                                    selectedIndex = i;
                                  });
                                },
                              ),
                            ),

                            const SizedBox(width: 24),

                            // CHAT AREA (Right Panel)
                            Expanded(
                              child: ChatArea(
                                data: chats[selectedIndex],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
