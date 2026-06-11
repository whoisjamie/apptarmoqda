import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/app/app.dart';
import 'package:tarmoqda_candidate/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:tarmoqda_candidate/features/auth/domain/entities/auth_session.dart';
import 'package:tarmoqda_candidate/features/auth/domain/repositories/auth_repository.dart';

void main() {
  setUpAll(() {
    dotenv.loadFromString(
      envString: 'API_BASE_URL=https://api.example.test/v1',
    );
  });

  testWidgets('routes a guest from splash to auth entry', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(_GuestAuthRepository()),
        ],
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ish qidirishni boshlang'), findsOneWidget);
  });
}

final class _GuestAuthRepository implements AuthRepository {
  @override
  Future<AuthSession?> restoreSession() async => null;

  @override
  Future<void> signOut() async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
