/// Centralized API endpoint definitions.
abstract class EndPoint {
  static const String appBaseUrl = 'https://api.crashpilot-demo.dev/v1/';

  static String get orders => '${appBaseUrl}partner/orders';
  static String get partnerProfile => '${appBaseUrl}partner/profile';
}
