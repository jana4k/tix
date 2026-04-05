import 'package:go_router/go_router.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';
import '../features/movies/presentation/screens/movie_details_screen.dart';
import '../features/booking/presentation/screens/seat_selection_screen.dart';
import '../features/booking/presentation/screens/booking_confirmation_screen.dart';
import '../features/auth/presentation/screens/otp_screen.dart';
import '../features/home/presentation/screens/search_screen.dart';
import '../features/home/presentation/screens/map_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/login',
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/otp', builder: (context, state) => const OTPScreen()),
      GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(path: '/map', builder: (context, state) => const MapScreen()),
      GoRoute(
        path: '/movie-details',
        builder: (context, state) => const MovieDetailsScreen(),
      ),
      GoRoute(
        path: '/seat-selection',
        builder: (context, state) => const SeatSelectionScreen(),
      ),
      GoRoute(
        path: '/confirmation',
        builder: (context, state) => const BookingConfirmationScreen(),
      ),
    ],
  );
}
