import 'package:flutter/material.dart';
import '../models/flight.dart';
import 'about_page.dart';

class BookingConfirmationPage extends StatefulWidget {
  final Flight flight;
  final String passengerName;
  final DateTime date;
  final String seatType;
  final String seatClass;
  final String paymentMode;

  const BookingConfirmationPage({
    super.key,
    required this.flight,
    required this.passengerName,
    required this.date,
    required this.seatType,
    required this.seatClass,
    required this.paymentMode,
  });

  @override
  State<BookingConfirmationPage> createState() => _BookingConfirmationPageState();
}

class _BookingConfirmationPageState extends State<BookingConfirmationPage> {
  bool _visible = false;

  @override
  void initState() {
    super.initState();
    // Trigger the animated appearance as soon as the page loads
    Future.delayed(const Duration(milliseconds: 150), () {
      setState(() => _visible = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    final f = widget.flight;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Confirmed'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
          ),
        ],
      ),
      body: Center(
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeOut,
          padding: _visible ? const EdgeInsets.all(20) : const EdgeInsets.all(8),
          margin: _visible ? const EdgeInsets.symmetric(horizontal: 20, vertical: 40) : const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: _visible
                ? [BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 12, offset: const Offset(0, 6))]
                : [],
          ),
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 500),
            opacity: _visible ? 1.0 : 0.0,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.check_circle, color: Colors.green, size: 64),
                const SizedBox(height: 12),
                const Text('Booking Successful!', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: Image.network(f.imageUrl, width: 56, fit: BoxFit.cover),
                    title: Text('${f.from} → ${f.to}'),
                    subtitle: Text('${f.airline} • ${widget.seatClass}'),
                    trailing: Text('\$${f.price.toStringAsFixed(2)}'),
                  ),
                ),
                const SizedBox(height: 8),
                _infoRow('Passenger', widget.passengerName),
                _infoRow('Date', '${widget.date.toLocal()}'.split(' ')[0]),
                _infoRow('Seat', widget.seatType),
                _infoRow('Payment', widget.paymentMode),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    OutlinedButton(
                      onPressed: () {
                        // UI-only download action
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Download ticket (UI only)')));
                      },
                      child: const Text('Download Ticket'),
                    ),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {
                        // Back to home
                        Navigator.of(context).popUntil((route) => route.isFirst);
                      },
                      child: const Text('Done'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow(String title, String value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 6.0),
    child: Row(
      children: [
        Expanded(child: Text(title, style: const TextStyle(color: Colors.grey))),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    ),
  );
}
