import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 16),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(40),
                        child: Image.asset(
                          "image 6.jpg",
                          width: 45,
                          height: 45,
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Good Evening!",
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                          ),
                          Text(
                            "Dan Smith",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          )
                        ],
                      )
                    ],
                  ),

                  Row(
                    children: [
                      _circleIcon(Icons.search),
                      const SizedBox(width: 12),
                      _circleIcon(Icons.notifications_outlined),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "My Weekly Tasks",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.filter_list, size: 22, color: Colors.black87),
                      const SizedBox(width: 14),
                      Icon(Icons.add, size: 28, color: Colors.black87),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 6),
              const Text("18 Tasks Pending",
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 22),

              Row(
                children: [
                  Expanded(
                    child: _taskCardTop(
                      title: "Create a\nLanding Page",
                      tag: "UI/UX Design",
                      tagColor: Colors.purpleAccent,
                      date: "Mon, 12 July 2022",
                      images: ["image 4.png", "image 5.png"],
                      peopleCount: 3,
                      bgColor: const Color(0xFFFDFBFF),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _taskCardTop(
                      title: "Develop a\nWebsite",
                      tag: "Development",
                      tagColor: Colors.orangeAccent,
                      date: "Mon, 30 July 2022",
                      images: ["image 8.jpg", "image 7.jpg"],
                      peopleCount: 2,
                      bgColor: const Color(0xFFF9FFFB),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 34),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Today’s Tasks",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.filter_list, size: 22, color: Colors.black87),
                      const SizedBox(width: 14),
                      Icon(Icons.add, size: 28, color: Colors.black87),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 6),
              const Text("18 Tasks Pending",
                  style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 22),

              _taskCardToday(
                title: "Design 2 App Screens",
                subtitle: "Crypto Wallet App",
                date: "Mon, 10 July 2022",
                images: ["image 9.jpg", "image 10.jpg"],
                peopleCount: 1,
                isCompleted: true,
                bgColor: const Color(0xFFF9FFFB),
                isTitleStriked: true,
              ),

              const SizedBox(height: 16),

              _taskCardToday(
                title: "Design Homepage",
                subtitle: "Water Company Website",
                date: "Mon, 10 July 2022",
                images: ["image 7.jpg"],
                peopleCount: 1,
                isCompleted: false,
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _circleIcon(IconData icon) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: Colors.black12),
      ),
      child: Icon(icon, color: Colors.black87),
    );
  }

  static Widget _taskCardTop({
    required String title,
    required String tag,
    required Color tagColor,
    required String date,
    required List<String> images,
    required int peopleCount,
    required Color bgColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: tagColor.withOpacity(0.15),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Text(
              tag,
              style: TextStyle(
                color: tagColor,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              for (var img in images)
                Container(
                  margin: const EdgeInsets.only(right: 6),
                  child: CircleAvatar(
                    radius: 13,
                    backgroundImage: AssetImage(img),
                  ),
                ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(40),
                ),
                child: Text(
                  "$peopleCount+",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined,
                  size: 16, color: Colors.black54),
              const SizedBox(width: 6),
              Text(
                date,
                style: const TextStyle(color: Colors.black54, fontSize: 13),
              )
            ],
          )
        ],
      ),
    );
  }

  static Widget _taskCardToday({
    required String title,
    required String subtitle,
    required String date,
    required List<String> images,
    required int peopleCount,
    required bool isCompleted,
    Color bgColor = Colors.white,
    bool isTitleStriked = false,
  }) {
    final visibleImages =
        images.length >= 2 ? images.sublist(0, 2) : images;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  decoration:
                      isTitleStriked ? TextDecoration.lineThrough : null,
                  decorationThickness: 2,
                  color: isTitleStriked ? Colors.black : Colors.black,
                ),
              ),
              if (isCompleted)
                Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Color(0xFF4F8AFB),
                    shape: BoxShape.circle,
                  ),
                  child:
                      const Icon(Icons.check, color: Colors.white, size: 20),
                ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.black, fontSize: 14),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined,
                  size: 16, color: Colors.black54),
              const SizedBox(width: 6),
              Text(
                date,
                style: const TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const Spacer(),
              for (var img in visibleImages)
                Container(
                  margin: const EdgeInsets.only(left: 6),
                  child: CircleAvatar(
                    radius: 14,
                    backgroundImage: AssetImage(img),
                  ),
                ),
              const SizedBox(width: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  "$peopleCount+",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
