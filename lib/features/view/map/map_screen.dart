import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/features/view/local/localdata.dart';
import 'package:kallisto/features/view/map/search_screen.dart';

class MapScreen extends StatelessWidget {
  const MapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: Stack(
        children: [
          /// Map background
          SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: Image.asset("assets/b-image.png", fit: BoxFit.cover),
          ),

          /// Top chips
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  /// Search button
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => SearchScreen(places: places),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: const BoxDecoration(
                        color: AppColors.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.search, color: AppColors.black),
                    ),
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
                    child: _chip("Shopping", Icons.shopping_bag_outlined),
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
                    child: _chip("Gates", Icons.login),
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
                    child: _chip("ATM", Icons.business_rounded),
                  ),
                ],
              ),
            ),
          ),

          /// Zoom buttons
          Positioned(
            right: 20,
            bottom: 200,
            child: Column(
              children: [
                _circleButton(Icons.add),
                const SizedBox(height: 10),
                _circleButton(Icons.remove),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _circleButton(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: const BoxDecoration(
        color: AppColors.grey,
        shape: BoxShape.circle,
      ),
      child: Icon(icon, color: AppColors.black),
    );
  }

  Widget _chip(String text, IconData icon) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: AppColors.black, size: 18),
          SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: AppColors.black,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
