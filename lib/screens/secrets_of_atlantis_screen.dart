import 'package:flutter/material.dart';

class SecretsOfAtlantisScreen extends StatelessWidget {
  const SecretsOfAtlantisScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F3EB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // -------------------------------
              // TOP IMAGE + BACK BUTTON
              // -------------------------------

              Stack(
                children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 260,

                        // Это ЗАДНИЙ ФОН
                        decoration: const BoxDecoration(
                          color: Color(0xFF01C3FF),
                        ),

                        child: Image.asset(
                          "image 1.png",
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),

                    const SizedBox(height: 22),
                    
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.arrow_back, color: Colors.black),
                    ),
                  ),

                  Positioned(
                    bottom: -26,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF7A34),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.play_arrow,
                          color: Colors.white,
                          size: 42,
                        ),
                      ),
                    ),
                  )
                ],
              ),

              const SizedBox(height: 40),

              // -------------------------------
              // TITLE
              // -------------------------------

              const Text(
                "Secrets of Atlantis",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 14),

              // FOLLOW BUTTON
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 26),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Color(0xFFFF7A34), width: 2),
                ),
                child: const Text(
                  "Follow",
                  style: TextStyle(
                    color: Color(0xFFFF7A34),
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const SizedBox(height: 26),

              // -------------------------------
              // MAIN PURPLE CARD
              // -------------------------------

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF3D2C8D),
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // HOST ROW
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 22,
                            backgroundImage: AssetImage("a 0.jpg"),
                          ),
                          const SizedBox(width: 14),
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Codin",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Host",
                                style: TextStyle(
                                  color: Color(0xFFEEB4FF),
                                  fontSize: 13,
                                ),
                              ),
                            ],
                          )
                        ],
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        "The Secrets of Atlantis podcast is designed for all fantasy enthusiasts, everything from debunking underwat... see more",
                        style: TextStyle(
                          fontSize: 14,
                          height: 1.4,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 18),

                      // RATING + TAG + BELL
                      Row(
                        children: [
                          // ⭐️ rating
                          Row(
                            children: const [
                              Icon(Icons.star,
                                  color: Colors.amber, size: 18),
                              SizedBox(width: 4),
                              Text(
                                "4.8",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(width: 4),
                              Text(
                                "(10)",
                                style: TextStyle(
                                    color: Colors.white54, fontSize: 12),
                              ),
                            ],
                          ),

                          const SizedBox(width: 16),

                          // TAG
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple.shade400,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Text(
                              "Fantasy",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),

                          const Spacer(),

                          // BELL ICON
                          const Icon(
                            Icons.notifications_none,
                            color: Colors.white,
                            size: 26,
                          )
                        ],
                      ),

                      const SizedBox(height: 20),

                      // -------------------------------
                      // AVATARS ROW + +10 + LIVE
                      // -------------------------------

                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: AssetImage("a 1.jpg"),
                          ),
                          const SizedBox(width: 6),
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: AssetImage("a 2.jpg"),
                          ),
                          const SizedBox(width: 6),
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: AssetImage("a 3.jpg"),
                          ),
                          const SizedBox(width: 6),
                          CircleAvatar(
                            radius: 16,
                            backgroundImage: AssetImage("a 4.jpg"),
                          ),
                          const SizedBox(width: 10),

                          // +10
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: const Text(
                              "+10",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          const Spacer(),

                          // LIVE
                          Row(
                            children: const [
                              Icon(Icons.circle, color: Colors.red, size: 10),
                              SizedBox(width: 4),
                              Text(
                                "Live",
                                style: TextStyle(
                                  color: Colors.red,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // -------------------------------
              // Yellow “Invite friends” block
              // -------------------------------

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Color(0xFFFFE13A),
                    borderRadius: BorderRadius.circular(26),
                  ),
                  child: Row
                  ( children: [
                   ClipRRect( 
                    child: Image.asset( 
                      "nw.png",
                        width: 58,
                        height: 58,
                        fit: BoxFit.contain,
                    ),
                   ),
                      const SizedBox(width: 14),
                      const Expanded(
                        child: Text(
                          "Invite your friends to join",
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
