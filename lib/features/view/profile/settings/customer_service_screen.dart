// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/core/utils/app_images.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerServiceScreen extends StatelessWidget {
  const CustomerServiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Uri phone = Uri.parse("tel:+919876543210");

    final Uri email = Uri(
      scheme: 'mailto',
      path: 'support@email.com', // ✅ FIXED
      query:
          'subject=Support Request&body=Hello, I need help regarding...', // ✅ better
    );

    final Uri whatsapp = Uri.parse(
      "https://wa.me/919876543210?text=Hello%20Support",
    );

    Future<void> launchApp(Uri url) async {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        // ✅ No crash → show snackbar
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Could not open the app")));
      }
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: AppColors.background,
              title: const Text(
                'Customer Support',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: AppColors.white,
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 10)),

            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _customerSupportItemsFrame(
                      AppImages.whatsapp,
                      'Chat With WhatsApp',
                      () => launchApp(whatsapp),
                    ),

                    const SizedBox(height: 10),

                    _customerSupportItemsFrame(
                      AppImages.email,
                      'Open With E-Mail',
                      () => launchApp(email),
                    ),

                    const SizedBox(height: 10),

                    _customerSupportItemsFrame(
                      AppImages.phone,
                      'Call Our Executive',
                      () => launchApp(phone),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _customerSupportItemsFrame(
  String image,
  String item,
  VoidCallback? onTap,
) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      height: 50, // 🔥 slightly bigger for better UX
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        color: AppColors.primary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(image, height: 22),
          const SizedBox(width: 8),
          Text(
            item,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    ),
  );
}
