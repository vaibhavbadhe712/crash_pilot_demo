import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:crash_pilot_demo/core/dependency_injection/dependency_locator.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_bloc.dart';
import 'package:crash_pilot_demo/feature/orders/screen/orders_screen.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_bloc.dart';
import 'package:crash_pilot_demo/feature/profile/screen/profile_screen.dart';

/// Centralized route constants.
abstract class AppRoutes {
  static const String orders = '/orders';
  static const String profile = '/profile';
}

/// Centralized GoRouter configuration.
final GoRouter appRouter = GoRouter(
  initialLocation: AppRoutes.orders,
  routes: [
    GoRoute(
      path: AppRoutes.orders,
      builder: (context, state) => BlocProvider<OrdersBloc>(
        create: (_) => sl<OrdersBloc>(),
        child: const OrdersScreen(),
      ),
    ),
    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => BlocProvider<ProfileBloc>(
        create: (_) => sl<ProfileBloc>(),
        child: const ProfileScreen(),
      ),
    ),
  ],
);
