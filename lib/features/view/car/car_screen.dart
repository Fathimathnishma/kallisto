import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/features/models/car_model.dart';
import 'package:kallisto/features/view/car/car_detail_screen.dart';

class CarRentScreen extends StatelessWidget {
  const CarRentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, color: AppColors.grey),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Title
              Text(
                "Car rent",
                style: TextStyle(
                  color: AppColors.white,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              /// SUV Section
              sectionTitle("SUV"),

              const SizedBox(height: 12),

              SizedBox(
                height: size.height * .35,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cars.length,
                  itemBuilder: (context, index) {
                    final car = cars[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CarDetailScreen(car: car),
                          ),
                        );
                      },
                      child: Container(
                        width: size.width * .52,
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// rating
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColors.primary,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(car.rating.toString()),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Expanded(
                              child: Image.asset(
                                car.image,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              car.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "\$${car.price} / day",
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// Hatchback
              sectionTitle("Hatchback"),

              const SizedBox(height: 12),
              SizedBox(
                height: size.height * .35,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: cars.length,
                  itemBuilder: (context, index) {
                    final car = cars[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CarDetailScreen(car: car),
                          ),
                        );
                      },
                      child: Container(
                        width: size.width * .52,
                        margin: const EdgeInsets.only(right: 15),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.secondary,
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// rating
                            Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: AppColors.primary,
                                  size: 16,
                                ),
                                const SizedBox(width: 4),
                                Text(car.rating.toString()),
                              ],
                            ),

                            const SizedBox(height: 8),

                            Expanded(
                              child: Image.asset(
                                car.image,
                                fit: BoxFit.contain,
                              ),
                            ),

                            const SizedBox(height: 8),

                            Text(
                              car.name,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            Text(
                              "\$${car.price} / day",
                              style: TextStyle(color: AppColors.textSecondary),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
        ),
        Row(
          children: [
            Text("View all", style: TextStyle(color: AppColors.textSecondary)),
            Icon(Icons.arrow_outward, color: AppColors.primary, size: 16),
          ],
        ),
      ],
    );
  }
}
