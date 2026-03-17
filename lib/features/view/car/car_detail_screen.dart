import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/core/widgets/alert_dialog.dart';
import 'package:kallisto/features/models/car_model.dart';

class CarDetailScreen extends StatelessWidget {
  final Car car;

  const CarDetailScreen({super.key, required this.car});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Top
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.arrow_back_ios, color: AppColors.white),
                  ),
                ],
              ),
            ),

            /// Car Image
            Expanded(child: Image.asset(car.image, fit: BoxFit.fill)),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 4,
              ),
              child: Row(
                children: [
                  Icon(Icons.star, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(
                    car.rating.toString(),
                    style: TextStyle(color: AppColors.secondary),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 4,
              ),
              child: Text(
                car.name,
                style: const TextStyle(
                  fontSize: 24,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // const SizedBox(height: 2),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 4,
              ),
              child: Text(
                "Mazda compact hatchback",
                style: TextStyle(color: AppColors.textSecondary),
              ),
            ),
            const SizedBox(height: 2),

            /// Bottom Card
            Container(
              width: double.infinity,
              height: 320,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "information",
                    style: TextStyle(color: AppColors.textSecondary),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      featureCard(
                        "Gearbox",
                        "Automatic",
                        Icons.settings,
                        context,
                        AppColors.grey,
                      ),

                      featureCard(
                        "Fuel usage",
                        "7.2 liters",
                        Icons.local_gas_station,
                        context,
                        AppColors.green,
                      ),

                      featureCard(
                        "Full tank range",
                        "800 km",
                        Icons.route,
                        context,
                        AppColors.black,
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  InkWell(
                    onTap: () => showAppDialog(
                      context: context,
                      title: 'Confirm',
                      content: 'Confirmation for the booking of the car',
                    ),
                    child: Container(
                      width: double.infinity,
                      height: 55,
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Center(
                        child: Text(
                          "Book from \$${car.price}/day",
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget featureCard(
    String title,
    String value,
    IconData icon,
    BuildContext context,
    Color color,
  ) {
    Color textColor = color == AppColors.black
        ? AppColors.white
        : AppColors.black;

    return Container(
      width: MediaQuery.sizeOf(context).width * 0.27,
      height: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 25, color: textColor),
          const SizedBox(height: 15),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w400,
              fontSize: 12,
              color: textColor,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
