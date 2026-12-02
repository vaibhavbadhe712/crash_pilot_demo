import 'package:flutter_test/flutter_test.dart';
import 'package:crash_pilot_demo/feature/orders/model/order_model.dart';

void main() {
  group('OrderModel fromJson backend contract validation', () {
    test('handles null service_title gracefully without crashing', () {
      final Map<String, dynamic> payload = {
        'id': 'ORD-1043',
        'customer_name': 'Priya Sharma',
        'service_title': null,
        'amount': 999.0,
        'status': 'pending',
        'created_at': '2026-12-02T11:30:00Z',
      };

      expect(() => OrderModel.fromJson(payload), returnsNormally);
      
      final model = OrderModel.fromJson(payload);
      expect(model.serviceTitle, equals(''));
    });
  });
}