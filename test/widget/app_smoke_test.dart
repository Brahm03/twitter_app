import 'package:flutter_test/flutter_test.dart';
import 'package:twitter_app/app.dart';

void main() {
  testWidgets('shows home timeline UI', (tester) async {
    await tester.pumpWidget(const TwitterApp());
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text("What's happening?"), findsOneWidget);
    expect(find.text('Alex Johnson'), findsOneWidget);
  });
}
