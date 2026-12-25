import 'package:flutter_test/flutter_test.dart';
import 'package:transity_app/services/warranty_engine.dart';

void main() {
  final now = DateTime(2026, 1, 10);

  test('active warranty includes the expiry day', () {
    final result = verifyWarranty(DateTime(2026, 1, 10), now: now);
    expect(result.state, WarrantyState.active);
    expect(result.remainingDays, 1);
  });

  test('expired warranty is reported', () {
    final result = verifyWarranty(DateTime(2026, 1, 9), now: now);
    expect(result.state, WarrantyState.expired);
  });

  test('missing warranty is reported', () {
    final result = verifyWarranty(null, now: now);
    expect(result.state, WarrantyState.none);
  });
}
