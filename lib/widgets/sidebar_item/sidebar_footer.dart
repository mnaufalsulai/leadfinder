import 'package:flutter/material.dart';
import '../../theme/app_text_styles.dart';

class SidebarFooter extends StatelessWidget {
  const SidebarFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Divider(),
        ListTile(
          leading: const Icon(Icons.settings, color: Colors.black54),
          title: Text('Settings', style: AppTextStyles.bodyMedium),
          dense: true,
          onTap: () {},
        ),
      ],
    );
  }
}
