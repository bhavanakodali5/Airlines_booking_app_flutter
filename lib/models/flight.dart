class Flight {
  final String id;
  final String airline;
  final String from;
  final String to;
  final String departTime;
  final String arriveTime;
  final String duration;
  final double price;
  final String imageUrl;

  Flight({
    required this.id,
    required this.airline,
    required this.from,
    required this.to,
    required this.departTime,
    required this.arriveTime,
    required this.duration,
    required this.price,
    required this.imageUrl,
  });
}

/// Example sample flights (UI-only mock)
final List<Flight> sampleFlights = [
  Flight(
    id: 'f1',
    airline: 'Indigo',
    from: 'SFO',
    to: 'LAX',
    departTime: '08:00',
    arriveTime: '09:30',
    duration: '1h 30m',
    price: 99.99,
    imageUrl: 'https://picsum.photos/seed/plane1/800/400',
  ),
  Flight(
    id: 'f2',
    airline: 'Delta',
    from: 'SFO',
    to: 'JFK',
    departTime: '10:15',
    arriveTime: '18:40',
    duration: '5h 25m',
    price: 299.50,
    imageUrl: 'https://picsum.photos/seed/plane2/800/400',
  ),
  Flight(
    id: 'f3',
    airline: 'United',
    from: 'SEA',
    to: 'SFO',
    departTime: '13:00',
    arriveTime: '14:30',
    duration: '1h 30m',
    price: 120.00,
    imageUrl: 'https://picsum.photos/seed/plane3/800/400',
  ),
];
