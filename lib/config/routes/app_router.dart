import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/doctors/presentation/pages/doctors_page.dart';
import '../../features/appointments/presentation/pages/appointments_page.dart';
import '../../features/consultations/presentation/pages/consultations_page.dart';
import '../../features/records/presentation/pages/medical_records_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';

final goRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const SplashPage()),
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/signup', builder: (context, state) => const SignupPage()),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
      GoRoute(path: '/doctors', builder: (context, state) => const DoctorsPage()),
      GoRoute(path: '/appointments', builder: (context, state) => const AppointmentsPage()),
      GoRoute(path: '/consultations', builder: (context, state) => const ConsultationsPage()),
      GoRoute(path: '/records', builder: (context, state) => const MedicalRecordsPage()),
      GoRoute(path: '/profile', builder: (context, state) => const ProfilePage()),
    ],
  );
});
