import 'package:flutter_test/flutter_test.dart';
import 'package:crash_pilot_demo/core/dependency_injection/dependency_locator.dart';
import 'package:crash_pilot_demo/main.dart';

void main() {
  setUp(() {
    setupServiceLocator();
  });

  testWidgets('OrdersScreen loads partner orders via OrdersBloc',
      (WidgetTester tester) async {
    await tester.pumpWidget(const CrashPilotDemoApp());
    await tester.pumpAndSettle();

    expect(find.text('Partner Orders'), findsOneWidget);
    expect(find.text('Active Partner Orders'), findsOneWidget);
    expect(find.text('2 Orders'), findsOneWidget);
  });
}
