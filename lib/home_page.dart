import 'package:flutter/material.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget roomCard(
      BuildContext context,
      String image,
      String title,
      String price,
      ) {
    return GestureDetector(

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => DetailPage(
              image: image,
              title: title,
            ),
          ),
        );
      },

      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(10),

        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),

          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade200,
              blurRadius: 8,
              offset: const Offset(2, 4),
            ),
          ],
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(14),

                child: Image.asset(
                  image,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              price,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.blue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: SingleChildScrollView(

          child: Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // HEADER
                Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    const Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Hello, Bunga 👋",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "MyTripMyAdventure",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),

                    Container(
                      padding: const EdgeInsets.all(10),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                        BorderRadius.circular(15),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade200,
                            blurRadius: 5,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.notifications_none,
                        size: 28,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                // BANNER
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),

                  child: Stack(
                    children: [

                      Image.asset(
                        "assets/landing.jpg",
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),

                      Container(
                        height: 220,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.black.withOpacity(0.5),
                              Colors.transparent,
                            ],

                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),

                      const Positioned(
                        left: 20,
                        bottom: 20,

                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(
                              "Find Your Dream Villa",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            SizedBox(height: 5),

                            Text(
                              "Best place for vacation",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // TITLE
                const Row(
                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      "Popular Rooms",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "See All",
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),

                // GRID ROOM
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics:
                  const NeverScrollableScrollPhysics(),
                  childAspectRatio: 0.78,

                  children: [

                    roomCard(
                      context,
                      "assets/suit.jpg",
                      "Suite Room",
                      "\$100 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa1.jpg",
                      "Villa Room",
                      "\$120 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa2.jpg",
                      "Villa 2 Room",
                      "\$150 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa3.jpg",
                      "Villa 3 Room",
                      "\$180 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa5.jpg",
                      "Luxury Room",
                      "\$200 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa6.jpg",
                      "Beach Villa",
                      "\$250 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa7.jpg",
                      "Mountain View",
                      "\$170 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa8.jpg",
                      "Family Suite",
                      "\$220 / night",
                    ),

                    roomCard(
                      context,
                      "assets/villa9.jpg",
                      "Premium Villa",
                      "\$300 / night",
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}