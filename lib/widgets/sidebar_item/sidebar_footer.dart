import 'package:flutter/material.dart';
import 'sidebar_item.dart';
import '../../theme/app_text_styles.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

const Color sidebarBackground = Color(0xFFF9FAFB);


class SidebarFooter extends StatelessWidget {

  const SidebarFooter({

    super.key
  });


  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
        color: sidebarBackground,
      ),
      padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        child: Column(
          children: [
            SidebarItem(
              icon: Transform.rotate(
                angle: 0,
                child: const PhosphorIcon(
                  PhosphorIconsRegular.bell,
                  size: 22,
                ),
              ),
              label: const Text('Notifications'),
                backgroundColor: sidebarBackground,
            ),
            SidebarItem(
              icon: Transform.rotate(
                angle: 0,
                child: const PhosphorIcon(
                  PhosphorIconsRegular.copyright,
                  size: 22,
                ),
              ),
              label: const Text('1500 Credits'),
                backgroundColor: sidebarBackground,
            ),
            SidebarItem(
              icon: Transform.rotate(
                angle: 0,
                child: const PhosphorIcon(
                  PhosphorIconsRegular.user,
                  size: 22,
                ),
              ),
              label: const Text('Sohaib Ahmad'),
                backgroundColor: sidebarBackground,
            ),
            SidebarItem(
              icon: Transform.rotate(
                angle: 0,
                child: const PhosphorIcon(
                  PhosphorIconsRegular.usersThree,
                  size: 22,
                ),
              ),
              label: Text.rich(
                TextSpan(
                  children: [
                    const TextSpan(
                        text: 'sohaib.ahmad.1998@gmail.com ',
                        style: TextStyle(
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      WidgetSpan(
                        alignment: PlaceholderAlignment.middle,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          size: 20,
                          color: Colors.grey,
                        ),
                      ),
                  ],
                ),
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
                softWrap: false,
              ),
              backgroundColor: sidebarBackground,
            ),
          ],
        )
    );
  }
}