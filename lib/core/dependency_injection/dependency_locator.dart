import 'package:get_it/get_it.dart';
import 'package:crash_pilot_demo/core/network/network_service.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_bloc.dart';
import 'package:crash_pilot_demo/feature/orders/repository/orders_repository.dart';
import 'package:crash_pilot_demo/feature/profile/bloc/profile_bloc/profile_bloc.dart';
import 'package:crash_pilot_demo/feature/profile/repository/profile_repository.dart';

final GetIt sl = GetIt.instance;

/// Registers core services, repositories, and BLoCs via GetIt.
void setupServiceLocator() {
  if (!sl.isRegistered<NetworkService>()) {
    sl.registerLazySingleton<NetworkService>(() => NetworkService());
  }

  if (!sl.isRegistered<OrdersRepository>()) {
    sl.registerLazySingleton<OrdersRepository>(
      () => OrdersRepository(sl<NetworkService>()),
    );
  }

  if (!sl.isRegistered<ProfileRepository>()) {
    sl.registerLazySingleton<ProfileRepository>(
      () => ProfileRepository(sl<NetworkService>()),
    );
  }

  if (!sl.isRegistered<OrdersBloc>()) {
    sl.registerFactory<OrdersBloc>(() => OrdersBloc(sl<OrdersRepository>()));
  }

  if (!sl.isRegistered<ProfileBloc>()) {
    sl.registerFactory<ProfileBloc>(() => ProfileBloc(sl<ProfileRepository>()));
  }
}
