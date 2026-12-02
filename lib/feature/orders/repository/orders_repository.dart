import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:crash_pilot_demo/core/constants/custom_log_emoji.dart';
import 'package:crash_pilot_demo/core/network/end_point.dart';
import 'package:crash_pilot_demo/core/network/network_exception.dart';
import 'package:crash_pilot_demo/core/network/network_service.dart';
import 'package:crash_pilot_demo/feature/orders/model/order_model.dart';

/// Repository responsible for fetching and updating partner orders.
class OrdersRepository {
  final NetworkService _networkService;

  OrdersRepository(this._networkService);

  Future<List<OrderModel>> fetchOrders({bool simulateBug = false}) async {
    try {
      final response = await _networkService.getRequest(
        EndPoint.orders,
        queryParameters: {'simulate_bug': simulateBug},
      );
      final rawList = response['orders'] as List<dynamic>? ?? const [];
      return rawList
          .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
          .toList();
    } on NetworkException catch (e) {
      if (kDebugMode) {
        log(
          '${CustomLogEmoji.error} [OrdersRepo] Error: ${e.message}',
          name: 'OrdersRepository',
        );
      }
      rethrow;
    }
  }
}
