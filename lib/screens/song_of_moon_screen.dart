import 'package:flutter/material.dart';

class SongOfMoonScreen extends StatelessWidget {
  const SongOfMoonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Top bar
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Meditate",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Row(
                    children: [
                      _circleIcon(Icons.search),
                      const SizedBox(width: 12),
                      _circleIcon(Icons.menu),
                    ],
                  )
                ],
              ),

              const SizedBox(height: 26),

              // Categories
              SizedBox(
                height: 38,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _category("All", isActive: true),
                    _category("Bible In a Year"),
                    _category("Dailies"),
                    _category("Minutes"),
                    _category("Novices"),
                  ],
                ),
              ),

              const SizedBox(height: 26),

              // Big top card
              _bigCard(
                image: "Group 123.png",
                title: "A Song of Moon",
                subtitle: "Start with the basics",
                sessions: "9 Sessions",
                bgColor: const Color(0xFFF2C94C), // твой задний фон
              ),


              const SizedBox(height: 24),

              // Two-per-row cards
              Row(
                children: [
                  Expanded(
                    child: _smallCard(
                      image: "sm 2.jpg",
                      title: "The Sleep Hour",
                      author: "Ashna Mukherjee",
                      info: "3 Sessions",
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _smallCard(
                      image: "sm 3.jpg",
                      title: "Easy on the Mission",
                      author: "Peter Mach",
                      info: "5 minutes",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Row(
                children: [
                  Expanded(
                    child: _smallCard(
                      image: "sm 4.jpg",
                      title: "Relax with Me",
                      author: "Amanda James",
                      info: "3 Sessions",
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _smallCard(
                      image: "sm 5.jpg",
                      title: "Sun and Energy",
                      author: "Micheal Hiu",
                      info: "5 minutes",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  // -------------------------------
  // WIDGETS
  // -------------------------------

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

  static Widget _category(String text, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? Colors.black : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(40),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isActive ? Colors.white : Colors.black87,
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  static Widget _bigCard({
  required String image,
  required String title,
  required String subtitle,
  required String sessions,
  Color bgColor = const Color(0xFFF2EFD6), // дефолтный фон
}) {
  return Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            height: 180,
            width: double.infinity,
          ),
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
              ],
            ),

            Column(
              children: [
                const Icon(Icons.favorite_border, size: 22),
                const SizedBox(height: 4),
                Text(
                  sessions,
                  style: const TextStyle(
                    color: Colors.black54,
                    fontSize: 12,
                  ),
                )
              ],
            ),
          ],
        ),
      ],
    ),
  );
}


  static Widget _smallCard({
    required String image,
    required String title,
    required String author,
    required String info,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.asset(
              image,
              height: 95,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            author,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                info,
                style: const TextStyle(fontSize: 13, color: Colors.black54),
              ),
              const Text(
                "Start >",
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
