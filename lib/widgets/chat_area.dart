import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ChatArea extends StatelessWidget {
  final Map<String,
  dynamic>data;

  const ChatArea( {
      super.key, required this.data
    }

  );

  @override Widget build(BuildContext context) {
    return Container(width: double.infinity,
      decoration: ShapeDecoration(color: Colors.white,
        shape: RoundedRectangleBorder(side: const BorderSide(width: 1, color: Color(0xFFEFEFEF)),
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Column(children: [ _buildHeader(),
        const Divider(height: 1,
                  thickness: 1,
                  color: Color.fromARGB(255, 237, 237, 237),
                ),
        Expanded(child: _buildChatMessages()),
        _buildInputField(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [ // ==== LEFT : Avatar + name ====
        Row(children: [ Container(width: 38,
            height: 38,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: const Color(0xFFE5E7EB),
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text(data["initials"],
              style: const TextStyle(color: Color(0xFF566F8F),
                fontSize: 12,
                fontFamily: 'Inter',
              ),
            ),
          ),

          const SizedBox(width: 12),

          Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [ Text(data["name"],
              style: const TextStyle(fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
            Text("Last active : ${data["lastActive"]}",
              style: const TextStyle(fontSize: 12,
                color: Color(0xFF566F8F),
              ),
            )],
          ),
          ],
        ),

        // ==== RIGHT : Language + More ====
        Row(children: [ // LANGUAGE BOX
          Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(gradient: const LinearGradient(begin: Alignment(0.5, 1.2),
                end: Alignment(0.5, -0.2),
                colors: [ Color(0xFFEFEFEF),
                Colors.white,
                ],
              ),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xFFDDDDDD)),
            ),
            child: Row(children: const [ Text("France",
                style: TextStyle(fontSize: 14,
                  fontFamily: 'Inter',
                  color: Color(0xFF111928),
                ),
              ),
              SizedBox(width: 6),
              Icon(Icons.keyboard_arrow_down, size: 18, color: Color(0xFF111928)),
              ],
            ),
          ),

          const SizedBox(width: 12),

          // MORE BUTTON
          Container(padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(color: Colors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: Color(0xFFDDDDDD)),
            ),
            child: const Icon(Icons.more_vert, size: 20, color: Color(0xFF566F8F)),
          ),
          ],
        ),
        ],
      ),
    );
  }

  Widget _buildChatMessages() {
    final messages=data["messages"] as List;

    return ListView(padding: const EdgeInsets.all(16),
      children: [ for (final m in messages) _bubble(m),
      ],
    );
  }

  Widget _bubble(Map m) {
    final sender=m["from"];

    if (sender=="ai") return _bubbleAI(m);
    if (sender=="me") return _bubbleMe(m);

    // default → user lain
    return _bubbleUser(m);
  }

Widget _bubbleMe(Map m) {
    return Align(
    alignment: Alignment.centerRight,
    child: Container(
      width: 380,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFD6FFE5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: const [
                 Icon(
                      PhosphorIconsRegular.robot,
                      size: 20,
                      color: Color(0xFF0BBB4F)
                    ),
                  SizedBox(width: 4),
                  Text(
                    "Helana Assistant",
                    style: TextStyle(
                      color: Color(0xFF111928),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  )
                ],
              ),
              Text(
                m["time"] ?? "12:30 AM",
                style: const TextStyle(
                  color: Color(0xFF566F8F),
                  fontSize: 12,
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Text(
            m["text"],
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF0F172A),
            ),
          ),

          const SizedBox(height: 12),

          Container(
            height: 0.5,
            width: double.infinity,
            color: const Color(0x7F0BBB4F),
          ),

          const SizedBox(height: 12),

          Row(
            children: const [
              Icon(
                      PhosphorIconsRegular.thumbsUp,
                      size: 16,
                      color: Color(0xFF0BBB4F)
                    ),
              SizedBox(width: 12),
              Icon(
                      PhosphorIconsRegular.thumbsDown,
                      size: 16,
                      color: Color(0xFF0BBB4F)
                    ),

            ],
          )
        ],
      ),
    ),
  );
  }
Widget _bubbleAI(Map m) {
  return Align(alignment: Alignment.centerRight,
      child: Container(width: 380, // sedikit lebih lebar supaya layout match Figma
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(color: const Color(0xFFD6FFE5),
          borderRadius: BorderRadius.circular(12),
        ),

        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
          children: [ // HEADER: ICON + NAME + TIME
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [ Row(children: [ const Icon(PhosphorIconsRegular.robot,
                size: 16,
                color: Color(0xFF0BBB4F),
              ),
              const SizedBox(width: 4),
              const Text('Helana Assistant',
                style: TextStyle(color: Color(0xFF111928),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.67,
                ),
              ),
              ],
            ),

            Text(m["time"] ?? "12:30 AM",
              style: const TextStyle(color: Color(0xFF566F8F),
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 1.67,
              ),
            ),
            ],
          ),

          const SizedBox(height: 12),

          // TEXT BODY
          Text(m["text"],
            style: const TextStyle(color: Color(0xFF0F172A),
              fontSize: 14,
              height: 1.57,
            ),
          ),

          const SizedBox(height: 12),

          // DIVIDER HIJAU FIGMA
          Container(width: double.infinity,
            height: 0.5,
            color: const Color(0x7F0BBB4F),
          ),

          const SizedBox(height: 12),

          // FOOTER: 2 ICON FIGMA
          Row(children: const [ Icon(PhosphorIconsRegular.thumbsDown,
              size: 16,
              color: Color(0xFF0BBB4F),
            ),
            SizedBox(width: 12),
            Icon(PhosphorIconsRegular.thumbsUp,
              size: 16,
              color: Color(0xFF0BBB4F),
            ),
            ],
          ),
          ],
        ),
      ),
    );
}
Widget _bubbleUser(Map m) {{
  return Align(
    alignment: Alignment.centerLeft,
    child: Container(margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.all(16),
          width: 360, // mengikuti layout Figma, cukup fleksibel
          decoration: BoxDecoration(color:  const Color(0xFFF8F8F8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [ // ---- HEADER: name + time ----
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [ Expanded(child: Text(data["name"],
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Color(0xFF111928),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.67,
                  ),
                ),
              ),
              Text(m["time"] ?? "12:30 AM",
                style: const TextStyle(color: Color(0xFF566F8F),
                  fontSize: 12,
                  height: 1.67,
                ),
              ),
              ],
            ),

            const SizedBox(height: 12),

            // ---- MESSAGE TEXT ----
            Text(m["text"],
              style: const TextStyle(color: Color(0xFF111928),
                fontSize: 14,
                height: 1.57,
              ),
            ),

            const SizedBox(height: 12),

            // ---- DIVIDER ----
            Container(height: 1,
              width: double.infinity,
              color: const Color(0xFFDDDDDD),
            ),

            const SizedBox(height: 8),

            // ---- FOOTER: Language + Button ----
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [ Row(children: const [ Icon(
                      PhosphorIconsRegular.globe,
                      size: 16,
                      color: Color.fromARGB(255, 8, 8, 8),
                    ),
                SizedBox(width: 6),
                Text("French",
                  style: TextStyle(fontSize: 12,
                    color: Color(0xFF111928),
                    height: 1.67,
                  ),
                )],
              ),
              Container(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: const Color(0x19566F8F),
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: const Color(0xFF566F8F)),
                ),
                child: Row(children: const [ Icon(Icons.translate, size: 14, color: Color(0xFF111928)),
                  SizedBox(width: 6),
                  Text("Show original",
                    style: TextStyle(fontSize: 12,
                      color: Color(0xFF111928),
                      height: 1.67,
                    ),
                  ),
                  ],
                ),
              ),
              ],
            ),
            ],
          ),
        ),
  );
}

  }


Widget _buildInputField() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        // =============================
        // 1) AI ACTIVE BANNER (atas)
        // =============================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: ShapeDecoration(
            color: const Color(0xFFF8F8F8),
            shape: RoundedRectangleBorder(
              side: const BorderSide(width: .5, color: Color(0xFFDDDDDD)),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            children: [
              const Icon(
                      PhosphorIconsRegular.robot,
                      size: 20,
                      color: Color (0xFF0BBB4F)
                    ),

              const SizedBox(width: 10),

              const Expanded(
                child: Text(
                  "AI support is active - auto replies enabled.",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    height: 1.57,
                  ),
                ),
                
              ),

              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: ShapeDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00B045), Color(0xFF25D366)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Row(children: const [ Icon(
                      PhosphorIconsRegular.pauseCircle,
                      size: 18,
                      color: Color.fromARGB(255, 255, 255, 255)
                    ),
                  SizedBox(width: 6),
                  Text(
                  "Pause AI",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontFamily: 'Inter',
                    height: 1.67,
                  ),
                ),
                  ],
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // =============================
        // 2) INPUT CHAT FIELD
        // =============================
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: ShapeDecoration(
            color: const Color(0xFFF8F8F8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              // ATTACH BUTTON
              Container(
                width: 42,
                height: 42,
                decoration: ShapeDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment(0.50, 1.39),
                    end: Alignment(0.52, 0.00),
                    colors: [Color(0xFFEFEFEF), Colors.white],
                  ),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(width: .5, color: Color(0xFFDDDDDD)),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Icon(
                      PhosphorIconsRegular.paperclip,
                      size: 20,
                      color: Color.fromARGB(255, 0, 0, 0)
                    ),
              ),

              const SizedBox(width: 12),

              // TEXTFIELD AREA
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: ShapeDecoration(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(
                      side: const BorderSide(width: 1, color: Color(0xFFDDDDDD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Write a message",
                    style: TextStyle(
                      color: Color(0xFF566F8F),
                      fontSize: 14,
                      fontFamily: 'Inter',
                      height: 1.57,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // SEND BUTTON
              Container(
                width: 42,
                height: 42,
                decoration: ShapeDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF00B045), Color(0xFF25D366)],
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: const BorderSide(width: .5, color: Colors.white),
                  ),
                ),
                child: const Icon(
                      PhosphorIconsRegular.paperPlaneRight,
                      size: 20,
                      color: Color.fromARGB(255, 255, 255, 255)
                    ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

}