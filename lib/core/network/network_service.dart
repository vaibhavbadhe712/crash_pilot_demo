import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:crash_pilot_demo/core/constants/custom_log_emoji.dart';
import 'package:crash_pilot_demo/core/network/end_point.dart';
import 'package:crash_pilot_demo/core/network/network_exception.dart';

/// Centralized network layer simulating typed API requests & responses.
class NetworkService {
  Future<Map<String, dynamic>> getRequest(
    String url, {
    Map<String, dynamic>? queryParameters,
  }) async {
    if (kDebugMode) {
      log('${CustomLogEmoji.network} GET $url', name: 'NetworkService');
    }
    await Future<void>.delayed(const Duration(milliseconds: 250));

    if (url == EndPoint.orders) {
      final simulateNullBug = queryParameters?['simulate_bug'] == true;
      return {
        'orders': [
          {
            'id': 'ORD-1042',
            'customer_name': 'Aarav Mehta',
            'service_title': 'Premium Matchmaking Consultation',
            'amount': 2499.0,
            'status': 'confirmed',
            'created_at': '2026-12-02T10:15:00Z',
          },
          {
            'id': 'ORD-1043',
            'customer_name': 'Priya Sharma',
            'service_title': simulateNullBug ? null : 'Profile Verification Boost',
            'amount': 999.0,
            'status': 'pending',
            'created_at': '2026-12-02T11:30:00Z',
          },
        ],
      };
    }

    if (url == EndPoint.partnerProfile) {
      return {
        'id': 'PRT-712',
        'name': 'Vaibhav Partner Studio',
        'email': 'partner@crashpilot-demo.dev',
        'rating': 4.9,
        'completed_orders': 128,
        'avatar_url': 'https://avatars.githubusercontent.com/u/1?v=4',
      };
    }

    throw const NotFoundException('Endpoint not found');
  }

  Future<Map<String, dynamic>> postRequest(
    String url, {
    Map<String, dynamic>? body,
  }) async {
    if (kDebugMode) {
      log('${CustomLogEmoji.network} POST $url', name: 'NetworkService');
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
    return {'status': 'ok', 'data': body ?? const {}};
  }
}
