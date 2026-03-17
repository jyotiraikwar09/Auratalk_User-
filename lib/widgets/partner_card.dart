// ─────────────────────────────────────────────────────────────────
//  partner_card.dart  –  Auratalk home listing with Voice + Video
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/partner_model.dart';
import '../providers/app_provider.dart';

class PartnerCard extends StatelessWidget {
  final PartnerModel partner;
  final VoidCallback onCall;
  final VoidCallback onVideoCall;
  const PartnerCard({
    super.key,
    required this.partner,
    required this.onCall,
    required this.onVideoCall,
  });

  @override
  Widget build(BuildContext context) {
    final isFav =
        context.watch<AppProvider>().isFavourite(partner.name);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Avatar ──────────────────────────────────────────
          Stack(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: partner.isOnline
                        ? AppTheme.onlineGreen
                        : AppTheme.divider,
                    width: 2.5,
                  ),
                ),
                child: ClipOval(
                  child: Image.network(
                    partner.avatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      color: AppTheme.primary.withOpacity(0.1),
                      child: Center(
                        child: Text(
                          partner.name[0],
                          style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: AppTheme.primary),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Rating badge
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFC107),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.star_rounded,
                            color: Colors.white, size: 9),
                        const SizedBox(width: 1),
                        Text(
                          partner.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),

          // ── Info ────────────────────────────────────────────
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Name + verified
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        partner.name,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          color: AppTheme.textDark,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified_rounded,
                        color: Color(0xFF1DA1F2), size: 15),
                    const Spacer(),
                    // Favourite button
                    GestureDetector(
                      onTap: () => context
                          .read<AppProvider>()
                          .toggleFavourite(partner.name),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          isFav
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded,
                          key: ValueKey(isFav),
                          color: isFav ? Colors.red : AppTheme.textGrey,
                          size: 18,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  partner.title,
                  style: const TextStyle(
                      fontSize: 12, color: AppTheme.textGrey),
                ),
                const SizedBox(height: 3),
                // Language
                Row(
                  children: [
                    const Text('あ',
                        style: TextStyle(
                            fontSize: 12, color: AppTheme.textGrey)),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        partner.languages.join(', '),
                        style: const TextStyle(
                            fontSize: 12, color: AppTheme.textGrey),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // ── Voice + Video Call buttons ────────────────
                Row(
                  children: [
                    // Voice Call Button
                    Expanded(
                      child: GestureDetector(
                        onTap: partner.isOnline ? onCall : null,
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: partner.isOnline
                                ? AppTheme.primaryGradient
                                : const LinearGradient(
                                    colors: [Color(0xFFE0E0E0), Color(0xFFE0E0E0)]),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: partner.isOnline
                                ? [
                                    BoxShadow(
                                        color: AppTheme.primary.withOpacity(0.25),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2))
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.call_rounded,
                                color: partner.isOnline
                                    ? Colors.white
                                    : Colors.grey.shade500,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                partner.isOnline
                                    ? '₹${partner.pricePerMin}/min'
                                    : 'Offline',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: partner.isOnline
                                      ? Colors.white
                                      : Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    // Video Call Button
                    Expanded(
                      child: GestureDetector(
                        onTap: partner.isOnline ? onVideoCall : null,
                        child: Container(
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: partner.isOnline
                                ? AppTheme.videoGradient
                                : const LinearGradient(
                                    colors: [Color(0xFFE0E0E0), Color(0xFFE0E0E0)]),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: partner.isOnline
                                ? [
                                    BoxShadow(
                                        color: AppTheme.videoColor.withOpacity(0.25),
                                        blurRadius: 6,
                                        offset: const Offset(0, 2))
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.videocam_rounded,
                                color: partner.isOnline
                                    ? Colors.white
                                    : Colors.grey.shade500,
                                size: 14,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                partner.isOnline
                                    ? '₹${partner.videoPricePerMin}/min'
                                    : 'Offline',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: partner.isOnline
                                      ? Colors.white
                                      : Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
