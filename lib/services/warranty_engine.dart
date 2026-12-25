enum WarrantyState { active, expired, none }

class WarrantyResult {
  const WarrantyResult(this.state, {this.remainingDays = 0});

  final WarrantyState state;
  final int remainingDays;
}

WarrantyResult verifyWarranty(DateTime? warrantyEnd, {DateTime? now}) {
  if (warrantyEnd == null) return const WarrantyResult(WarrantyState.none);
  final today = DateTime(now?.year ?? DateTime.now().year, now?.month ?? DateTime.now().month, now?.day ?? DateTime.now().day);
  final end = DateTime(warrantyEnd.year, warrantyEnd.month, warrantyEnd.day);
  if (end.isBefore(today)) return const WarrantyResult(WarrantyState.expired);
  return WarrantyResult(WarrantyState.active, remainingDays: end.difference(today).inDays + 1);
}
