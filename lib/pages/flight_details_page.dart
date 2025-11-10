import 'package:flutter/material.dart';
import '../models/flight.dart';
import 'booking_form_page.dart';
import 'about_page.dart';

class FlightDetailsPage extends StatefulWidget {
  final Flight flight;

  const FlightDetailsPage({super.key, required this.flight});

  @override
  State<FlightDetailsPage> createState() => _FlightDetailsPageState();
}

class _FlightDetailsPageState extends State<FlightDetailsPage> {
  String _selectedClass = 'Economy';
  final List<String> classes = ['Economy', 'Premium Economy', 'Business', 'First'];

  @override
  Widget build(BuildContext context) {
    final flight = widget.flight;
    return Scaffold(
      appBar: AppBar(
        title: Text('${flight.airline} • ${flight.from} → ${flight.to}'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: ElevatedButton(
            onPressed: () {
              // Navigate to booking form page
              Navigator.of(context).push(MaterialPageRoute(builder: (_) => BookingFormPage(flight: flight, selectedClass: _selectedClass)));
            },
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 14.0),
              child: Text('Book Now', style: TextStyle(fontSize: 16)),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // image with hero and stack overlay
            Stack(
              children: [
                Hero(
                  tag: 'flight-image-${flight.id}',
                  child: Image.network(flight.imageUrl, fit: BoxFit.cover, width: double.infinity, height: 220),
                ),
                Container(
                  height: 220,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [Colors.black.withOpacity(0.35), Colors.transparent], begin: Alignment.bottomCenter, end: Alignment.topCenter),
                  ),
                ),
                Positioned(
                  left: 16,
                  bottom: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${flight.from} → ${flight.to}', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('${flight.departTime} • ${flight.arriveTime} • ${flight.duration}', style: const TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${flight.airline}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(child: Text('Price', style: TextStyle(color: Colors.grey[600]))),
                      Text('\$${flight.price.toStringAsFixed(2)}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Select seat class', style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: classes.map((c) {
                      final selected = _selectedClass == c;
                      return ChoiceChip(
                        label: Text(c),
                        selected: selected,
                        onSelected: (val) {
                          if (val) setState(() => _selectedClass = c);
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  const Text('Flight details', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  ListTile(
                    leading: const Icon(Icons.flight_takeoff),
                    title: Text('${flight.from} → ${flight.to}'),
                    subtitle: Text('${flight.departTime} departure • ${flight.duration}'),
                  ),
                  ListTile(
                    leading: const Icon(Icons.access_time),
                    title: const Text('Duration'),
                    subtitle: Text(flight.duration),
                  ),
                  ListTile(
                    leading: const Icon(Icons.location_on),
                    title: const Text('Boarding Terminal'),
                    subtitle: const Text('T1 (UI-only)'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
