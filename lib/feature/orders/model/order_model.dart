import 'package:equatable/equatable.dart';

/// Immutable Partner Order model.
class OrderModel extends Equatable {
  final String id;
  final String customerName;
  final String serviceTitle;
  final double amount;
  final String status;
  final String createdAt;

  const OrderModel({
    required this.id,
    required this.customerName,
    required this.serviceTitle,
    required this.amount,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String? ?? '',
      customerName: json['customer_name'] as String? ?? 'Unknown',
      // Reproducible backend payload contract bug for CrashPilot BLoC demo:
      serviceTitle: json['service_title'] as String,
      amount: (json['amount'] as num?)?.toDouble() ?? 0.0,
      status: json['status'] as String? ?? 'pending',
      createdAt: json['created_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'customer_name': customerName,
        'service_title': serviceTitle,
        'amount': amount,
        'status': status,
        'created_at': createdAt,
      };

  @override
  List<Object?> get props =>
      [id, customerName, serviceTitle, amount, status, createdAt];
}
