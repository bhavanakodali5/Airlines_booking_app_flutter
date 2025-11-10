import 'package:flutter/material.dart';
import '../models/flight.dart';
import '../widgets/flight_card.dart';
import 'flight_details_page.dart';
import 'about_page.dart';

class FlightResultsPage extends StatelessWidget {
  final String from;
  final String to;

  const FlightResultsPage({super.key, required this.from, required this.to});

  @override
  Widget build(BuildContext context) {
    // Filtering sample flights (UI-only)
    final results = sampleFlights.where((f) {
      final matchesFrom = (from == 'Any') || f.from.toLowerCase().contains(from.toLowerCase());
      final matchesTo = (to == 'Any') || f.to.toLowerCase().contains(to.toLowerCase());
      return matchesFrom && matchesTo;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Flights: $from → $to'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
          ),
        ],
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        final isWide = constraints.maxWidth > 800;

        if (results.isEmpty) {
          return Center(child: Text('No flights found for $from → $to'));
        }

        // Use Grid on wide screens, ListView on narrow screens
        if (isWide) {
          return GridView.builder(
            padding: const EdgeInsets.all(12),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.9,
            ),
            itemCount: results.length,
            itemBuilder: (ctx, i) {
              final flight = results[i];
              return FlightCard(
                flight: flight,
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => FlightDetailsPage(flight: flight)));
                },
              );
            },
          );
        } else {
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: results.length,
            itemBuilder: (ctx, i) {
              final flight = results[i];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: FlightCard(
                  flight: flight,
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(builder: (_) => FlightDetailsPage(flight: flight)));
                  },
                ),
              );
            },
          );
        }
      }),
    );
  }
}
