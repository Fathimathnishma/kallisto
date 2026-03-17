import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutAppPage extends StatelessWidget {
  const AboutAppPage({super.key});

  // Function to open external links
  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About App'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  // Image.asset(
                  //   "assets/images/app-logo.png", // Your app logo
                  //   height: 100,
                  // ),
                  const SizedBox(height: 12),
                  const Text(
                    'Airport Navigator',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Version 1.0.0',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // About the App
            const Text(
              'About the App',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Airport Navigator is a mobile application designed to help travelers '
              'navigate large international airports with ease. The app provides interactive maps, '
              'location of gates, lounges, restaurants, and stores, along with distance information, '
              'ratings, and prices. It ensures a smooth and stress-free airport experience for both '
              'inexperienced and seasoned travelers.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),

            // Developer Info
            const Text(
              'Developer',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Developed by kallisto Team\nFlutter Developer at kallisto',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),

            // Contact Section
            const Text(
              'Contact',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: const Text('support@kallisto.com'),
              onTap: () => _launchUrl('mailto:support@kallisto.com'),
            ),
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('www.kallisto.com'),
              onTap: () => _launchUrl('https://www.kallisto.com'),
            ),
            ListTile(
              leading: const Icon(Icons.privacy_tip_outlined),
              title: const Text('Privacy Policy'),
              onTap: () => _launchUrl('https://www.kallisto.com/privacy'),
            ),
            const SizedBox(height: 20),

            // Footer
            const Center(
              child: Text(
                '© 2025 kallisto\nAll rights reserved.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
