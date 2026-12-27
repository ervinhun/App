import 'package:flutter_test/flutter_test.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

import 'package:app/main.dart';

void main() {
  test('a database error loses its SQL values before it is sent', () {
    final event = SentryEvent(
      exceptions: [
        SentryException(
          type: 'SqliteException',
          value: 'SqliteException(19): constraint failed\n  Causing statement: INSERT INTO items VALUES (?)\n  parameters: milk',
        ),
      ],
    );
    final sent = withoutSqlValues(event, Hint());
    expect(
      sent!.exceptions!.single.value,
      'SqliteException(19): constraint failed',
    );
  });
}
