import 'package:flutter_test/flutter_test.dart';
import 'package:habit_streaks/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  testWidgets('Shows habit home', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();
    expect(find.text('Habit Streaks'), findsOneWidget);
  });
}
