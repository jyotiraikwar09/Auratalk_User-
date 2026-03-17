// ─────────────────────────────────────────────────────────────────
//  recharge_pack.dart  –  Shared recharge pack model
// ─────────────────────────────────────────────────────────────────
class RechargePack {
  final int amount;
  final int credits;
  final bool isOffer;
  final String? offerLabel;
  const RechargePack({
    required this.amount,
    required this.credits,
    required this.isOffer,
    this.offerLabel,
  });
}
