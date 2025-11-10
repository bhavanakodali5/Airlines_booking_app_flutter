import 'package:flutter/material.dart';
import '../models/flight.dart';
import 'booking_confirmation_page.dart';
import 'about_page.dart';

class BookingFormPage extends StatefulWidget {
  final Flight flight;
  final String selectedClass;

  const BookingFormPage({super.key, required this.flight, this.selectedClass = 'Economy'});

  @override
  State<BookingFormPage> createState() => _BookingFormPageState();
}

class _BookingFormPageState extends State<BookingFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _ageCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();

  DateTime? _selectedDate;
  String _seatType = 'Window';
  String _paymentMode = 'Card';

  final List<String> seatTypes = ['Window', 'Aisle', 'Middle'];
  final List<String> paymentModes = ['Card', 'UPI', 'Netbanking'];

  @override
  void dispose() {
    _nameCtrl.dispose();
    _ageCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final initial = DateTime.now().add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) setState(() => _selectedDate = picked);
  }

  void _confirmBooking() {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedDate == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please pick travel date')));
      return;
    }

    // Show snackBar and navigate to confirmation - UI-only (no backend)
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Booking confirmed (UI only)')));
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BookingConfirmationPage(
          flight: widget.flight,
          passengerName: _nameCtrl.text.trim(),
          date: _selectedDate!,
          seatType: _seatType,
          seatClass: widget.selectedClass,
          paymentMode: _paymentMode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final flight = widget.flight;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Form'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AboutPage())),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              Card(
                child: ListTile(
                  leading: Image.network(flight.imageUrl, width: 64, fit: BoxFit.cover),
                  title: Text('${flight.from} → ${flight.to}'),
                  subtitle: Text('${flight.airline} • ${widget.selectedClass}'),
                  trailing: Text('\$${flight.price.toStringAsFixed(2)}'),
                ),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _nameCtrl,
                decoration: const InputDecoration(labelText: 'Full name'),
                validator: (v) => (v == null || v.trim().length < 2) ? 'Enter a valid name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ageCtrl,
                decoration: const InputDecoration(labelText: 'Age'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  if (v == null || v.isEmpty) return 'Enter age';
                  final n = int.tryParse(v);
                  if (n == null || n <= 0) return 'Enter valid age';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailCtrl,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
                validator: (v) {
                  if (v == null || !v.contains('@')) return 'Enter valid email';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: InputDecorator(
                      decoration: const InputDecoration(labelText: 'Date'),
                      child: TextButton(
                        onPressed: _pickDate,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(_selectedDate == null ? 'Pick date' : '${_selectedDate!.toLocal()}'.split(' ')[0]),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<String>(
                      value: _seatType,
                      items: seatTypes.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                      onChanged: (v) => setState(() => _seatType = v!),
                      decoration: const InputDecoration(labelText: 'Seat Type'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                value: _paymentMode,
                items: paymentModes.map((s) => DropdownMenuItem(value: s, child: Text(s))).toList(),
                onChanged: (v) => setState(() => _paymentMode = v!),
                decoration: const InputDecoration(labelText: 'Payment Mode'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _confirmBooking,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 14.0, horizontal: 20),
                  child: Text('Confirm Booking', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
