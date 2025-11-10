import 'package:flutter/material.dart';
import 'flight_results_page.dart';
import '../widgets/flight_card.dart';
import '../models/flight.dart';
import 'about_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _fromController = TextEditingController();
  final _toController = TextEditingController();

  @override
  void dispose() {
    _fromController.dispose();
    _toController.dispose();
    super.dispose();
  }

  void _searchFlights() {
    final from = _fromController.text.trim();
    final to = _toController.text.trim();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FlightResultsPage(
          from: from.isEmpty ? 'Any' : from,
          to: to.isEmpty ? 'Any' : to,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive layout with LayoutBuilder and MediaQuery
    final mq = MediaQuery.of(context);
    final isWide = mq.size.width > 800;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FlyEasy – Airline Booking'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
          ),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                // Search area: use Stack for plane image + overlay text
                SizedBox(
                  height: isWide ? 260 : 200,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          'https://picsum.photos/seed/hero_plane/1200/600',
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: LinearGradient(
                            colors: [Colors.black.withOpacity(0.45), Colors.transparent],
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                          ),
                        ),
                      ),
                      Positioned(
                        left: 20,
                        bottom: 20,
                        right: 20,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Explore the world with FlyEasy', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: TextField(
                                    controller: _fromController,
                                    decoration: const InputDecoration(
                                      hintText: 'From',
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: TextField(
                                    controller: _toController,
                                    decoration: const InputDecoration(
                                      hintText: 'To',
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                ElevatedButton(onPressed: _searchFlights, child: const Text('Search Flights')),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                // Featured destinations as horizontal scroll cards
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Featured Destinations', style: Theme.of(context).textTheme.titleMedium),
                ),
                const SizedBox(height: 12),
                // Increased height and compact cards to avoid overflow
                SizedBox(
                  height: 210, // fits compact cards neatly
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: sampleFlights.map((f) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 12.0),
                        child: FlightCard(
                          flight: f,
                          compact: true, // use compact layout here
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(builder: (_) => FlightResultsPage(from: f.from, to: f.to)));
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 30),
                // Info / CTA
                Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('Easy booking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                              SizedBox(height: 8),
                              Text('Search, view details, and book your ticket quickly with a clean UI.'),
                            ],
                          ),
                        ),
                        ElevatedButton(onPressed: _searchFlights, child: const Text('Get Started')),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
