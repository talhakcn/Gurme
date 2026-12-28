import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:gurme/features/search/data/search_repository.dart';

void main() {
  test('oturum anahtarı UUID v4 biçiminde ve her seferinde farklı', () {
    final pattern = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );
    final random = Random(7);
    final a = newSessionToken(random);
    final b = newSessionToken(random);
    expect(pattern.hasMatch(a), isTrue, reason: a);
    expect(pattern.hasMatch(b), isTrue, reason: b);
    expect(a, isNot(b));
  });
}
