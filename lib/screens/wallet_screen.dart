// ─────────────────────────────────────────────────────────────────
//  wallet_screen.dart  –  My Wallet (like Auratalk screenshots)
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import '../models/recharge_pack.dart';
import 'transactions_screen.dart';
import 'payment_screen.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  static const List<RechargePack> _packs = [
    RechargePack(amount: 199, credits: 250, isOffer: false),
    RechargePack(amount: 84, credits: 199, isOffer: true, offerLabel: 'First Recharge Offer'),
    RechargePack(amount: 499, credits: 600, isOffer: false),
    RechargePack(amount: 999, credits: 1300, isOffer: false),
    RechargePack(amount: 1999, credits: 2800, isOffer: false),
    RechargePack(amount: 4999, credits: 7500, isOffer: false),
  ];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded,
              color: AppTheme.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'My Wallet',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(16, 16, 16, bottomPad + 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Wallet Balance Card ────────────────────────────
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black.withOpacity(0.06),
                      blurRadius: 10)
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Wallet Balance',
                          style: TextStyle(
                              fontSize: 13, color: AppTheme.textGrey),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          '₹${app.walletBalance.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w800,
                            color: AppTheme.textDark,
                          ),
                        ),
                        const SizedBox(height: 12),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) =>
                                    const TransactionsScreen()),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 7),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Text(
                                  'Transactions',
                                  style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: AppTheme.textDark),
                                ),
                                SizedBox(width: 4),
                                Icon(Icons.swap_vert_rounded,
                                    size: 16,
                                    color: AppTheme.textGrey),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Text('👛', style: TextStyle(fontSize: 50)),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Text(
              'Choose available recharge packs',
              style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.textDark),
            ),
            const SizedBox(height: 12),

            GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 16,
                childAspectRatio: 1.1,
              ),
              itemCount: _packs.length,
              itemBuilder: (ctx, i) {
                final pack = _packs[i];
                return GestureDetector(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PaymentScreen(pack: pack),
                    ),
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: pack.isOffer
                              ? Border.all(
                                  color: AppTheme.primary
                                      .withOpacity(0.3),
                                  width: 1.2)
                              : null,
                          boxShadow: [
                            BoxShadow(
                                color: Colors.black
                                    .withOpacity(0.04),
                                blurRadius: 6)
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment:
                              MainAxisAlignment.center,
                          children: [
                            Text(
                              '₹${pack.amount}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: AppTheme.textDark,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Get ₹${pack.credits}',
                              style: const TextStyle(
                                  fontSize: 11,
                                  color: AppTheme.textGrey),
                            ),
                          ],
                        ),
                      ),
                      if (pack.isOffer)
                        Positioned(
                          top: -12,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Text(
                                pack.offerLabel ?? 'Offer',
                                style: const TextStyle(
                                    fontSize: 9,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),

            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _SecurityBadge(Icons.security_outlined, 'Secure'),
                _SecurityBadge(
                    Icons.sentiment_satisfied_outlined,
                    'Satisfaction'),
                _SecurityBadge(
                    Icons.lock_outline_rounded, 'Privacy'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _SecurityBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _SecurityBadge(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppTheme.textGrey, size: 22),
        const SizedBox(height: 4),
        Text(label,
            style: const TextStyle(
                fontSize: 11, color: AppTheme.textGrey)),
      ],
    );
  }
}
