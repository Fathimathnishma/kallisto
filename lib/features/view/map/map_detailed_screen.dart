import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/features/view/local/localdata.dart';
import 'package:kallisto/features/view/map/search_screen.dart';

class DetailSearchScreen extends StatelessWidget {
  const DetailSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, color: AppColors.white),
        ),
      ),
      body: Stack(
        children: [
          /// BACKGROUND IMAGE
          Positioned.fill(
            child: Image.asset("assets/yellow_block.png", fit: BoxFit.cover),
          ),

          /// TOP FILTER BUTTONS
          Positioned(
            top: 10,
            left: 13,
            right: 12,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                /// SEARCH ICON
                InkWell(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: containerIcon(Icons.search, isPrimary: true),
                ),

                const SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            SearchScreen(places: shoppingList),
                      ),
                    );
                  },
                  child: chip("Shopping", Icons.shopping_bag_outlined),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchScreen(places: gateList),
                      ),
                    );
                  },
                  child: chip("Gates", Icons.login),
                ),
                InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => SearchScreen(places: atmList),
                      ),
                    );
                  },
                  child: chip("ATM", Icons.business_rounded),
                ),
                SizedBox(width: 11),
              ],
            ),
          ),

          /// LEFT FLOOR BUTTONS
          Positioned(
            left: 16,
            top: 200,
            child: Column(
              children: [
                floorButton("2"),
                const SizedBox(height: 10),
                floorButton("1", isActive: true),
                const SizedBox(height: 10),
                floorButton("-1"),
              ],
            ),
          ),

          /// RIGHT CONTROLS
          Positioned(
            right: 16,
            top: 220,
            child: Column(
              children: [
                circleButton(Icons.add),
                const SizedBox(height: 10),
                circleButton(Icons.remove),
                const SizedBox(height: 10),
                circleButton(Icons.my_location),
              ],
            ),
          ),

          /// BOTTOM CARD
          Positioned(bottom: 0, left: 0, right: 0, child: bottomCard()),
        ],
      ),
    );
  }

  /// 🔶 TOP ICON
  Widget containerIcon(IconData icon, {bool isPrimary = false}) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isPrimary ? AppColors.primary : Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(icon, color: Colors.black),
    );
  }

  /// 🔶 CHIP
  Widget chip(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [Icon(icon, size: 18), const SizedBox(width: 6), Text(text)],
      ),
    );
  }

  /// 🔶 FLOOR BUTTON
  Widget floorButton(String text, {bool isActive = false}) {
    return Container(
      height: 40,
      width: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isActive ? Colors.white : AppColors.textSecondary,
        shape: BoxShape.circle,
      ),
      child: Text(
        text,
        style: TextStyle(color: isActive ? Colors.black : Colors.white),
      ),
    );
  }

  /// 🔶 RIGHT BUTTON
  Widget circleButton(IconData icon) {
    return Container(
      height: 45,
      width: 45,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: Colors.black),
    );
  }

  /// 🔶 BOTTOM CARD
  Widget bottomCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: AppColors.grey,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          /// TITLE + CLOSE
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "Gate 1C",
                style: TextStyle(
                  color: AppColors.black,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Icon(Icons.close, color: AppColors.black),
            ],
          ),

          const SizedBox(height: 6),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Airport infrastructure",
              style: TextStyle(color: AppColors.black),
            ),
          ),

          const SizedBox(height: 12),

          /// ICONS
          Row(
            children: [
              smallIcon(Icons.share),
              const SizedBox(width: 10),
              smallIcon(Icons.bookmark_border),
            ],
          ),

          const SizedBox(height: 16),

          /// BUTTON
          Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Build a route",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🔶 SMALL ICON
  Widget smallIcon(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: Colors.white),
    );
  }
}
