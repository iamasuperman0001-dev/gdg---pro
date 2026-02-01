import 'package:flutter_riverpod/flutter_riverpod.dart';

final doctorsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return [
    {
      'name': 'Dr. Sarah Johnson',
      'specialty': 'General Practice',
      'rating': 4.9,
      'reviews': 234,
      'experience': '10 years',
      'available': true,
      'price': '\$50/session',
    },
    {
      'name': 'Dr. Michael Chen',
      'specialty': 'Cardiology',
      'rating': 4.8,
      'reviews': 189,
      'experience': '12 years',
      'available': true,
      'price': '\$75/session',
    },
    {
      'name': 'Dr. Aisha Patel',
      'specialty': 'Dermatology',
      'rating': 4.7,
      'reviews': 145,
      'experience': '8 years',
      'available': false,
      'price': '\$60/session',
    },
  ];
});

final appointmentsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return [
    {
      'doctorName': 'Dr. Sarah Johnson',
      'date': '2026-02-10',
      'time': '2:30 PM',
      'status': 'upcoming',
      'type': 'General Checkup',
    },
    {
      'doctorName': 'Dr. Michael Chen',
      'date': '2026-02-15',
      'time': '10:00 AM',
      'status': 'upcoming',
      'type': 'Heart Checkup',
    },
  ];
});

final medicalRecordsProvider = FutureProvider<List<Map<String, dynamic>>>((ref) async {
  return [
    {
      'type': 'Blood Test',
      'date': '2026-01-15',
      'doctor': 'Dr. Johnson',
      'status': 'completed',
      'results': 'Normal',
    },
    {
      'type': 'X-Ray',
      'date': '2025-12-20',
      'doctor': 'Dr. Chen',
      'status': 'completed',
      'results': 'Normal',
    },
  ];
});
