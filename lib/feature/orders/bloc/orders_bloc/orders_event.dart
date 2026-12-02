import 'package:equatable/equatable.dart';

abstract class OrdersEvent extends Equatable {
  const OrdersEvent();

  @override
  List<Object?> get props => [];
}

class LoadOrdersEvent extends OrdersEvent {
  final bool simulateBug;

  const LoadOrdersEvent({this.simulateBug = false});

  @override
  List<Object?> get props => [simulateBug];
}
