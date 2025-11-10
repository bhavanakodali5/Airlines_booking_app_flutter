import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  Widget sectionTitle(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 12.0, bottom: 6.0),
      child: Text(text, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget bullet(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About FlyEasy'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('FlyEasy – Airline Booking', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text(
                'Version 1.0.0\n\n'
                    'FlyEasy is a UI-only demo airline booking app built with Flutter. '
                    'This app demonstrates layouts, navigation, responsive design, forms, '
                    'Hero animations, and simple UI animations. There is no backend or real '
                    'payment processing in this demo.',
                style: TextStyle(fontSize: 15),
              ),

              // Features (expanded details)
              sectionTitle('Features'),
              const SizedBox(height: 6),
              bullet('Browse featured destinations with image-rich cards.'),
              bullet('Search flights by origin and destination (UI-only demo).'),
              bullet('Responsive results: switches between list/grid based on screen width.'),
              bullet('Detailed flight page with Hero image transition and important flight info.'),
              bullet('Booking form with validation (name, age, email), date picker, and seat/payment selectors.'),
              bullet('Booking confirmation screen with animated fade-in and ticket summary.'),
              bullet('Compact carousel mode for featured cards to avoid overflow on small screens.'),
              const SizedBox(height: 8),

              // Cancellation Policy
              sectionTitle('Cancellation & Refund Policy (Demo)'),
              const SizedBox(height: 6),
              const Text(
                'Important: FlyEasy is a UI-only demo. The below cancellation rules are example text for '
                    'display purposes and not legally binding. When integrating with a real backend you should '
                    'replace these with your provider/carrier policies and implement server-side logic.',
                style: TextStyle(fontSize: 14, color: Colors.black87),
              ),
              const SizedBox(height: 8),
              bullet('Cancellations are allowed up to 24 hours before the scheduled departure in this demo.'),
              bullet('If cancelled more than 7 days before departure — full refund (demo policy).'),
              bullet('If cancelled between 24 hours and 7 days — 50% refund (demo policy).'),
              bullet('If cancelled within 24 hours of departure — no refund (demo policy).'),
              bullet('Refund processing time (if real) depends on payment provider — typically 5–10 business days.'),
              const SizedBox(height: 8),

              // How to cancel (UI-only)
              sectionTitle('How To Cancel (UI-only)'),
              const SizedBox(height: 6),
              const Text(
                'This demo app does not perform real cancellations. In a complete app you would:\n'
                    '1. Open the booking/ticket details.\n'
                    '2. Tap "Cancel booking".\n'
                    '3. Confirm cancellation in the dialog.\n'
                    '4. The server processes the refund and updates the booking status.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 12),

              // Privacy & Data
              sectionTitle('Privacy & Data'),
              const SizedBox(height: 6),
              const Text(
                'FlyEasy demo does not collect or transmit user data. When building a production app:',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 6),
              bullet('Only collect necessary data (name, contact, payment).'),
              bullet('Use secure transmission (HTTPS) and tokenize payment details.'),
              bullet('Keep a clear privacy policy and allow users to request data deletion.'),

              // Support & Contact
              sectionTitle('Support & Contact'),
              const SizedBox(height: 6),
              const Text(
                'This is a demo app, so there is no live support. For feedback or contributions, '
                    'add a section here linking to your repo or contact email in a real project.',
                style: TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.email_outlined),
                title: const Text('Email'),
                subtitle: const Text('support@flyeasy.example (demo)'),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.link),
                title: const Text('Repository'),
                subtitle: const Text('https://github.com/yourname/flyeasy (add your repo)'),
              ),

              // Legal / Disclaimer
              sectionTitle('Disclaimer'),
              const SizedBox(height: 6),
              const Text(
                'FlyEasy is provided for educational/demo purposes only. Pricing, schedules, '
                    'and policies shown are mock data. Integrate with official airline APIs and '
                    'payment gateways for a production-ready solution and consult legal counsel '
                    'for binding cancellation/refund terms.',
                style: TextStyle(fontSize: 14),
              ),

              const SizedBox(height: 20),

              // Close button
              Center(
                child: ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 18.0),
                    child: Text('Close', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
