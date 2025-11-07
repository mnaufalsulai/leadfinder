import 'package:flutter/material.dart';
import 'widgets/sidebar_item/sidebar.dart';
import 'widgets/chat_list.dart';
import 'widgets/chat_area.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

void main() {
  runApp(const MyApp());
   print(PhosphorIcons); // kalau error di sini, package belum ke-load
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ChatLayoutPage(),
    );
  }
}

class ChatLayoutPage extends StatelessWidget {
  const ChatLayoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Row(
        children: [
          Sidebar(),
          ChatList(),
          Expanded(child: ChatArea()),
        ],
      ),
    );
  }
}
