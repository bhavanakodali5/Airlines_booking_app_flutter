import 'package:flutter/material.dart';
import '../models/flight.dart';

class FlightCard extends StatelessWidget {
  final Flight flight;
  final VoidCallback? onTap;
  final bool compact; // NEW: compact mode for horizontal scrollers

  const FlightCard({
    super.key,
    required this.flight,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final width = mq.size.width;

    // Card width: for compact horizontal scroller we use a fixed narrower width
    final cardWidth = compact
        ? (width < 380 ? width * 0.9 : 320.0)
        : (width < 600 ? width * 0.9 : 420.0);

    // Flatter aspect ratio when compact to reduce height and avoid overflow
    final ar = compact ? (16 / 5) : (16 / 6);

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: cardWidth,
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Hero image
              Hero(
                tag: 'flight-image-${flight.id}',
                child: AspectRatio(
                  aspectRatio: ar,
                  child: Image.network(
                    flight.imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return const Center(child: CircularProgressIndicator());
                    },
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey[200],
                      child: const Center(child: Icon(Icons.image_not_supported)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(compact ? 10 : 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Left column: route & airline
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${flight.from} → ${flight.to}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: compact ? 14 : 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${flight.airline} • ${flight.duration}',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: compact ? 12 : 13,
                            ),
                          ),
                          if (!compact) ...[
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Text(flight.departTime, style: const TextStyle(fontSize: 14)),
                                const SizedBox(width: 12),
                                Text(flight.arriveTime, style: const TextStyle(fontSize: 14)),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),

                    // Spacer
                    const SizedBox(width: 8),

                    // Right column: price + button
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$${flight.price.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: compact ? 14 : 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            onPressed: onTap,
                            child: Text(compact ? 'Open' : 'View'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
