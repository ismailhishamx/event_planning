import 'package:material_ui/material_ui.dart';

class EventWidget extends StatelessWidget {
 final String title;
 final String image;
 final String day;
 final String month;

  EventWidget({super.key, required this.title, required this.image, required this.day, required this.month});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        children: [
          Container(
            width: 360,
            height: 200,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF5669FF), width: 2),
            ),
            child: Stack(
              children: [
                // 1) background image
                Positioned.fill(child: Image.asset(image, fit: BoxFit.cover)),

                // 2) date box (top-left)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    width: 45,
                    height: 50,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: const Color(0xFFF0FFFF), borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      children: [
                        Text(
                          day,
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF5669FF),
                            height: 1,
                          ),
                        ),
                        Text(
                          month,
                          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: Color(0xFF5669FF), height: 1),
                        ),
                      ],
                    ),
                  ),
                ),

                  // 3) bottom bar: title + heart icon
                Positioned(
                  left: 8,
                  right: 8,
                  bottom: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(color: const Color(0xFFF0FFFF), borderRadius: BorderRadius.circular(8)),
                    child: Row(
                      children: [
                        Expanded(child: Text(title, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14,letterSpacing: 0.2),softWrap: true,)),
                        const Icon(Icons.favorite_border_outlined, color: Color(0xFF5669FF)),
                      ],
                    ),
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
