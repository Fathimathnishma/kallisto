import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';
import 'package:kallisto/core/utils/app_images.dart';
import 'package:kallisto/features/view/profile/settings/about_app.dart';
import 'package:kallisto/features/view/profile/settings/customer_service_screen.dart';
import 'package:kallisto/features/view/profile/settings/privacy&policy.dart';
import 'package:kallisto/features/view/profile/settings/term&condition.dart';

// 👉 import your screens

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColors.background,
        elevation: 0,
        centerTitle: true,
        title: const Text("Profile", style: TextStyle(color: AppColors.white)),
      ),
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            /// PROFILE CARD
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 60,
                    backgroundImage: AssetImage(AppImages.profile),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Jhon Andrew",
                        style: TextStyle(
                          color: AppColors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.yellow,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "Businessman",
                          style: TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "42 y.o. - High salary rate",
                      style: TextStyle(color: AppColors.textSecondary),
                    ),
                  ),
                ],
              ),
            ),

            /// CONTENT
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                ),
                child: ListView(
                  children: [
                    /// STORIES
                    storyCard(
                      "User story",
                      "As a businessman, I want to quickly find airport lounges to save time.",
                    ),
                    const SizedBox(height: 16),
                    storyCard(
                      "Job story",
                      "When I travel, I want to book tickets online in advance.",
                    ),

                    const SizedBox(height: 24),

                    /// SETTINGS TITLE
                    const Text(
                      "Settings",
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    /// SETTINGS LIST
                    settingsTile(context, Icons.info, "About App", () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AboutAppPage()),
                      );
                    }),

                    settingsTile(
                      context,
                      Icons.support_agent,
                      "Customer Service",
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const CustomerServiceScreen(),
                          ),
                        );
                      },
                    ),

                    settingsTile(
                      context,
                      Icons.privacy_tip,
                      "Privacy Policy",
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const PrivacyPolicyScreen(),
                          ),
                        );
                      },
                    ),

                    settingsTile(
                      context,
                      Icons.description,
                      "Terms & Conditions",
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const TermsAndConditionsScreen(),
                          ),
                        );
                      },
                    ),

                    const SizedBox(height: 10),

                    /// LOGOUT
                    settingsTile(context, Icons.logout, "Logout", () {
                      showLogoutDialog(context);
                    }, isDanger: true),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// STORY CARD
  Widget storyCard(String title, String content) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 6),
          Text(
            content,
            style: const TextStyle(color: AppColors.white, height: 1.4),
          ),
        ],
      ),
    );
  }

  /// SETTINGS TILE
  Widget settingsTile(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDanger = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: isDanger ? Colors.red : AppColors.primary),
        title: Text(
          title,
          style: TextStyle(color: isDanger ? Colors.red : AppColors.white),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: AppColors.textSecondary,
        ),
      ),
    );
  }

  /// LOGOUT DIALOG
  void showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text("Logout", style: TextStyle(color: AppColors.white)),
        content: const Text(
          "Are you sure you want to logout?",
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              /// 👉 add Firebase logout here
              debugPrint("Logged out");
            },
            child: const Text("Logout", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
