import 'package:flutter/material.dart';

class MindDeepRelaxScreen extends StatelessWidget {
  const MindDeepRelaxScreen({super.key});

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

              /// Единственная картинка на экране
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  "Component 1.png",
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 22),

              const Text(
                "Peter Mach",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                "Mind Deep Relax",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Join the Community as we prepare over 33 days to relax "
                "and feel joy with the mind and happnies session across the World.",
                style: TextStyle(
                  fontSize: 14,
                  height: 1.4,
                  color: Colors.black87,
                ),
              ),

              const SizedBox(height: 26),

              _mainButton(),

              const SizedBox(height: 32),

              _sessionItem(
                color: Colors.blueAccent,
                title: "Sweet Memories",
                date: "December 29 Pre-Launch",
              ),

              const SizedBox(height: 8),

              _sessionItem(
                color: Colors.teal,
                title: "A Day Dream",
                date: "December 29 Pre-Launch",
              ),

              const SizedBox(height: 8),

              _sessionItem(
                color: Colors.orangeAccent,
                title: "Mind Explore",
                date: "December 29 Pre-Launch",
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------
  // Большая кнопка Play Next Session
  // ------------------------------------------------
  static Widget _mainButton() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        color: const Color(0xFF00A58C),
        borderRadius: BorderRadius.circular(40),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.play_arrow, color: Colors.white, size: 26),
          const SizedBox(width: 10),
          const Text(
            "Play Next Session",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          )
        ],
      ),
    );
  }

  // ------------------------------------------------
  // Элемент списка
  // ------------------------------------------------
  static Widget _sessionItem({
    required Color color,
    required String title,
    required String date,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.black12)),
      ),
      child: Row(
        children: [
          // Иконка Play — без картинки, только код
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(
              Icons.play_arrow,
              color: Colors.white,
              size: 26,
            ),
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  style: const TextStyle(
                    fontSize: 13, color: Colors.grey),
                ),
              ],
            ),
          ),

          const Icon(Icons.more_horiz, color: Colors.grey),
        ],
      ),
    );
  }
}
