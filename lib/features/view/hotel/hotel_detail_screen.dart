import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/core/widgets/alert_dialog.dart';
import 'package:kallisto/features/models/hotel_model.dart';

class HotelDetailScreen extends StatelessWidget {
  final HotelModel hotel;

  const HotelDetailScreen({super.key, required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Back Button
            Padding(
              padding: const EdgeInsets.all(12),
              child: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back_ios, color: AppColors.white),
              ),
            ),

            /// Hotel Image
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Container(
                height: MediaQuery.sizeOf(context).height * .4,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: AssetImage(hotel.image),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            /// Rating
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.star, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(
                    hotel.rating.toString(),
                    style: TextStyle(color: AppColors.secondary),
                  ),
                ],
              ),
            ),

            /// Name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              child: Text(
                hotel.name,
                style: const TextStyle(
                  fontSize: 24,
                  color: AppColors.secondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            /// Location + Distance
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
              child: Row(
                children: [
                  Icon(Icons.location_on, size: 16, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(
                    "${hotel.location} • ${hotel.distance}",
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 5),

            /// Bottom Card
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(28),
                    topRight: Radius.circular(28),
                  ),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      /// Description
                      Text(
                        hotel.description,
                        style: TextStyle(color: AppColors.textSecondary),
                      ),

                      const SizedBox(height: 10),

                      /// Extra Text
                      Text(
                        "Enjoy a comfortable stay with modern amenities and excellent service. Perfect for both business and leisure travelers.",
                        style: TextStyle(
                          color: AppColors.textSecondary.withOpacity(0.8),
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 16),

                      /// Facilities
                      Text(
                        "Facilities",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          featureCard(
                            "WiFi",
                            "Free",
                            Icons.wifi,
                            context,
                            AppColors.grey,
                          ),
                          featureCard(
                            "Parking",
                            "Free",
                            Icons.local_parking,
                            context,
                            AppColors.green,
                          ),
                          featureCard(
                            "AC",
                            "Available",
                            Icons.ac_unit,
                            context,
                            AppColors.black,
                          ),
                        ],
                      ),

                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          featureCard(
                            "Pool",
                            "Yes",
                            Icons.pool,
                            context,
                            AppColors.grey,
                          ),
                          featureCard(
                            "Restaurant",
                            "Yes",
                            Icons.restaurant,
                            context,
                            AppColors.green,
                          ),
                          featureCard(
                            "Gym",
                            "Available",
                            Icons.fitness_center,
                            context,
                            AppColors.black,
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      /// Freebies
                      Text(
                        "Freebies",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Row(
                        children: [
                          Icon(
                            Icons.check_circle,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Free Breakfast",
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            Icons.check_circle,
                            size: 16,
                            color: AppColors.primary,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            "Free Cancellation",
                            style: TextStyle(color: AppColors.textSecondary),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      /// Reviews
                      Text(
                        "Guest Reviews",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.secondary,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        "“Great location and very clean rooms. Staff were friendly and helpful.”",
                        style: TextStyle(
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 25),

                      /// Price Button
                      InkWell(
                        onTap: () => showAppDialog(
                          context: context,
                          title: 'Confirm',
                          content:
                              'Are you sure you want to book this hotel room?',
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
                              "Book for ₹${hotel.price}/night",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),

                      /// Bottom Note
                      Center(
                        child: Text(
                          "No payment required now • Free cancellation",
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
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
      height: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 25, color: textColor),
          const SizedBox(height: 10),
          Text(title, style: TextStyle(fontSize: 12, color: textColor)),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
