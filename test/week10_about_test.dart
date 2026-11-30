import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movielog/app/movie_log_app.dart';
import 'package:movielog/screens/about_screen.dart';
import 'package:movielog/screens/login_screen.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'support/week8_fakes.dart';

void main() {
  testWidgets('profile opens About with platform version and attribution', (
    tester,
  ) async {
    PackageInfo.setMockInitialValues(
      appName: 'MovieLog',
      packageName: 'com.makeus.movielog.sol',
      version: '2.3.4',
      buildNumber: '42',
      buildSignature: '',
    );
    final auth = testAuth();
    addTearDown(auth.dispose);
    await tester.pumpWidget(
      MovieLogApp(initialLocation: '/my', authViewModel: auth),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('앱 정보'));
    await tester.pumpAndSettle();
    expect(find.byType(AboutScreen), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('버전 2.3.4 (42)'), findsOneWidget);
    expect(find.bySemanticsLabel('TMDB'), findsOneWidget);
    expect(
      find.text(
        'This product uses the TMDB API but is not endorsed or certified by TMDB.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('내 프로필'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });

  testWidgets('signed-out users are redirected from the About route', (
    tester,
  ) async {
    final auth = testAuth(signedIn: false);
    addTearDown(auth.dispose);
    await tester.pumpWidget(
      MovieLogApp(initialLocation: AboutScreen.routePath, authViewModel: auth),
    );
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(AboutScreen), findsNothing);
  });
}
