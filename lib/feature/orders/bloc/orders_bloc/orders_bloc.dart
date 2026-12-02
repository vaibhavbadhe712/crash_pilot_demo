import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:crash_pilot_demo/core/network/network_exception.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_event.dart';
import 'package:crash_pilot_demo/feature/orders/bloc/orders_bloc/orders_state.dart';
import 'package:crash_pilot_demo/feature/orders/repository/orders_repository.dart';

/// Pure logic BLoC for partner orders (zero UI imports).
class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final OrdersRepository _repository;

  OrdersBloc(this._repository) : super(const OrdersInitial()) {
    on<LoadOrdersEvent>(_onLoadOrders);
  }

  Future<void> _onLoadOrders(
    LoadOrdersEvent event,
    Emitter<OrdersState> emit,
  ) async {
    emit(const OrdersLoading());
    try {
      final orders = await _repository.fetchOrders(
        simulateBug: event.simulateBug,
      );
      emit(OrdersLoaded(orders: orders));
    } on NetworkException catch (e) {
      emit(OrdersError(message: e.message));
    }
  }
}
