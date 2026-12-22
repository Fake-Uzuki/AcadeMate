import 'dart:async';

import 'package:academate/app.dart';
import 'package:academate/features/auth/data/auth_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeAuthRepository implements AuthRepository {
  FakeAuthRepository({this.initialUser});

  final AuthUserSummary? initialUser;
  final _controller = StreamController<AuthUserSummary?>.broadcast();

  @override
  AuthUserSummary? get currentUser => initialUser;

  @override
  Stream<AuthUserSummary?> authStateChanges() => _controller.stream;

  @override
  Future<AuthUserSummary> signIn({
    required String email,
    required String password,
  }) async {
    const user = AuthUserSummary(
      id: 'user-1',
      email: 'student@academate.app',
      displayName: 'Test Student',
    );
    _controller.add(user);
    return user;
  }

  @override
  Future<AuthUserSummary> signUp({
    required String email,
    required String password,
    required String displayName,
  }) async {
    final user = AuthUserSummary(
      id: 'user-1',
      email: email,
      displayName: displayName,
    );
    _controller.add(user);
    return user;
  }

  @override
  Future<void> sendPasswordResetEmail(String email) async {}

  @override
  Future<void> reauthenticate({
    required String email,
    required String password,
  }) async {}

  @override
  Future<void> signOut() async {
    _controller.add(null);
  }

  @override
  Future<void> deleteAccount() async {
    _controller.add(null);
  }
}

void main() {
  testWidgets('LoginScreen validates empty email and password', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
        child: const AcadeMateApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('AcadeMate'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Sign In'));
    await tester.pump();

    expect(find.text('Enter your email address.'), findsOneWidget);
    expect(find.text('Enter your password.'), findsOneWidget);
  });

  testWidgets('RegisterScreen validates mismatched passwords', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(FakeAuthRepository()),
        ],
        child: const AcadeMateApp(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Create an Account'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.widgetWithText(TextFormField, 'Display Name'),
      'Alex',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email'),
      'alex@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'secret123',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'different',
    );
    await tester.tap(find.widgetWithText(FilledButton, 'Create Account'));
    await tester.pump();

    expect(find.text('Passwords do not match.'), findsOneWidget);
  });

  testWidgets('Signed-in shell renders all 5 bottom navigation tabs', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(
            FakeAuthRepository(
              initialUser: const AuthUserSummary(
                id: 'u-test',
                email: 'alex@example.com',
                displayName: 'Alex',
              ),
            ),
          ),
          // Avoid opening disk SQLite in widget test.
          appDatabaseProvider.overrideWith((ref) async => null),
        ],
        child: const AcadeMateApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsWidgets);
    expect(find.text('Study'), findsOneWidget);
    expect(find.text('Focus'), findsOneWidget);
    expect(find.text('Habits'), findsOneWidget);
    expect(find.text('Budget'), findsOneWidget);

    await tester.tap(find.text('Budget'));
    await tester.pumpAndSettle();
    expect(
      find.text('Fixed-precision student finance tracker.'),
      findsOneWidget,
    );
  });
}
