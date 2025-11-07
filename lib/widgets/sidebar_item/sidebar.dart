import 'package:flutter/material.dart';
import 'sidebar_header.dart';
import 'sidebar_item.dart';
import 'sidebar_footer.dart';
import '../../theme/app_text_styles.dart';
import 'green_button.dart';
import 'dart:math'
as math;
import 'package:phosphor_flutter/phosphor_flutter.dart';





class Sidebar extends StatefulWidget {
  const Sidebar({
    super.key
  });

  @override
  State < Sidebar > createState() => _SidebarState();
}

class _SidebarState extends State < Sidebar > {
  String _activeMenu = 'Dashboard';

  void _setActive(String label) {
    setState(() {
      _activeMenu = label;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 270,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(
              right: BorderSide(
                color: Color(0xFFF9FAFB),
                width: 2, // tipis aja, 200px itu terlalu tebal
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SidebarHeader(),
                const SizedBox(height: 20),

                  GreenButton(
                    label: 'Create new campaign',
                    onTap: () {
                      print('Create campaign clicked!');
                    },
                  ),


                  const SizedBox(height: 24),

                    SidebarItem(
                      icon: Transform.rotate(
                        angle: math.pi / 2,
                        child: const PhosphorIcon(
                          PhosphorIconsLight.squaresFour,
                          color: Colors.green,
                          size: 22,
                        ),
                      ),
                      label: 'Dashboard',
                      active: _activeMenu == 'Dashboard',
                      onTap: () => _setActive('Dashboard'),
                      iconSize: 440, // ubah sesuai selera
                    ),

                    SidebarItem(
                      icon: Transform.rotate(
                        angle: 0,
                        child: const PhosphorIcon(
                          PhosphorIconsLight.chats,
                          color: Colors.black87,
                          size: 22,
                        ),
                      ),
                        label: 'Chats',
                        active: _activeMenu == 'Chats',
                        onTap: () => _setActive('Chats'),
                    ),
                    SidebarItem(
                       icon: Transform.rotate(
                        angle: 0,
                        child: const PhosphorIcon(
                          PhosphorIconsLight.addressBook,
                          color: Colors.black87,
                          size: 22,
                        ),
                      ),
                        label: 'Contacts',
                        active: _activeMenu == 'Contacts',
                        onTap: () => _setActive('Contacts'),
                    ),
                    SidebarItem(
                      icon: const Icon(Icons.event_note_outlined),
                        label: 'Events',
                        active: _activeMenu == 'Events',
                        onTap: () => _setActive('Events'),
                    ),
                    SidebarItem(
                      icon: const Icon(Icons.campaign_outlined),
                        label: 'Campaigns',
                        active: _activeMenu == 'Campaigns',
                        onTap: () => _setActive('Campaigns'),
                    ),
                    SidebarItem(
                      icon: const Icon(Icons.calendar_today_outlined),
                        label: 'Appointment',
                        active: _activeMenu == 'Appointment',
                        onTap: () => _setActive('Appointment'),
                    ),
                    SidebarItem(
                      icon: const Icon(Icons.phone_outlined),
                        label: 'Phone Numbers',
                        active: _activeMenu == 'Phone Numbers',
                        onTap: () => _setActive('Phone Numbers'),
                    ),


                    const Spacer(),
                      const SidebarFooter(),
            ],
          ),
    );
  }
}