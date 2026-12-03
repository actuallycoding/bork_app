import 'package:bork_app/main.dart';
import 'package:bork_app/services/storage_service.dart';
import 'package:bork_app/state/signup_state.dart';
import 'package:bork_app/theme/app_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('loads the Bork welcome screen', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({
      'onboardingComplete': true,
    });

    await tester.pumpWidget(
      ChangeNotifierProvider<SignupState>(
        create: (_) => SignupState(StorageService()),
        child: MyApp(),
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));

    expect(find.text(welcomeTitle), findsOneWidget);
    expect(find.text(loginButtonText), findsOneWidget);
    expect(find.text(signUpButtonText), findsOneWidget);
  });
}
