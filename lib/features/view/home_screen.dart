import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/features/view/car/car_screen.dart';
import 'package:kallisto/features/view/hotel/hotel_detail_screen.dart';
import 'package:kallisto/features/view/hotel/hotel_screen.dart';
import 'package:kallisto/features/view/ticket/ticket_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              /// Greeting
              const Text(
                "Good afternoon!",
                style: TextStyle(color: Colors.white70, fontSize: 16),
              ),

              const SizedBox(height: 5),

              /// Title
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Airport map",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Icon(CupertinoIcons.arrow_up_right, color: Colors.yellow),
                ],
              ),

              const SizedBox(height: 25),

              /// QUICK ACTION CARDS
              Column(
                children: [
                  /// ROW 1
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: quickCard(
                          "Transfer",
                          Icons.turn_sharp_left_outlined,
                          const Color(0xFFF7C846),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => HotelRooomScreen(),
                              ),
                            );
                          },
                          child: quickCard(
                            "",
                            CupertinoIcons.bed_double,
                            const Color(0xFFEAEAEA),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// ROW 2
                  Row(
                    children: [
                      Expanded(
                        child: quickCard(
                          "",
                          Icons.shopping_bag_outlined,
                          const Color(0xFFEAEAEA),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TicketScreen(),
                              ),
                            );
                          },
                          child: quickCard(
                            "Tickets",
                            CupertinoIcons.ticket,
                            const Color(0xFFFF6A55),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  /// ROW 3
                  Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CarRentScreen(),
                              ),
                            );
                          },
                          child: quickCard(
                            "Car Rent",
                            CupertinoIcons.car_detailed,
                            const Color(0xFF7BD88F),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: quickCard(
                          "",
                          CupertinoIcons.chat_bubble,
                          const Color(0xFFEAEAEA),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 25),

              /// UPCOMING DEPARTURES
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Upcoming departures",
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text("View all", style: TextStyle(color: Colors.white70)),
                ],
              ),

              const SizedBox(height: 15),

              departureTile(
                "Singapore - San Francisco",
                "27 Aug 2022 13:22",
                "Gate 1C",
              ),

              departureTile(
                "Singapore - New York",
                "27 Aug 2022 15:10",
                "Gate 2B",
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  /// QUICK ACTION CARD
  Widget quickCard(String title, IconData icon, Color color) {
    final bool isEmpty = title.isEmpty;

    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: isEmpty
          ? Center(child: Icon(icon, size: 34, color: Colors.black))
          : Row(
              children: [
                Icon(icon, size: 30, color: Colors.black),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
    );
  }

  /// DEPARTURE TILE
  Widget departureTile(String route, String date, String gate) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xff1A1F2B),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(route, style: const TextStyle(color: Colors.white)),
              const SizedBox(height: 4),
              Text(date, style: const TextStyle(color: Colors.white54)),
            ],
          ),
          Text(gate, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
