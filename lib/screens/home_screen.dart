// ─────────────────────────────────────────────────────────────────
//  home_screen.dart  –  Auratalk User App
//  2 nav items: Explore + Profile
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../theme/app_theme.dart';
import '../models/partner_model.dart';
import '../providers/app_provider.dart';
import '../widgets/partner_card.dart';
import 'call_screen.dart';
import 'video_call_screen.dart';
import 'profile_screen.dart';
import 'wallet_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;
  String _selectedLang = 'All';
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  final List<String> _langFilters = [
    'Tamil', 'Bhojpuri', 'Telugu', 'Marathi', 'Punjabi', 'Urdu', 'Gujarati',
    'Hindi', 'Bengali', 'Odia', 'Kannada',
  ];

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  List<PartnerModel> get _filtered {
    var list = demoPartners;
    if (_selectedLang != 'All') {
      list = list
          .where((p) => p.languages.contains(_selectedLang))
          .toList();
    }
    if (_searchQuery.isNotEmpty) {
      list = list
          .where((p) =>
              p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
              p.title.toLowerCase().contains(_searchQuery.toLowerCase()))
          .toList();
    }
    return list;
  }

  // ── Current Page ───────────────────────────────────────────────
  Widget get _currentPage {
    switch (_navIndex) {
      case 1:
        return const ProfileScreen();
      default:
        return _homeFeed();
    }
  }

  // ── Shimmer Loading ────────────────────────────────────────────
  Widget _shimmerList() {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 80),
      itemCount: 5,
      itemBuilder: (_, __) => Shimmer.fromColors(
        baseColor: const Color(0xFFEEEEEE),
        highlightColor: const Color(0xFFF5F5F5),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Container(
                width: 64, height: 64,
                decoration: const BoxDecoration(
                  color: Colors.white, shape: BoxShape.circle),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 14, width: 130,
                        decoration: BoxDecoration(color: Colors.white,
                            borderRadius: BorderRadius.circular(6))),
                    const SizedBox(height: 8),
                    Container(height: 11, width: 90,
                        decoration: BoxDecoration(color: Colors.white,
                            borderRadius: BorderRadius.circular(6))),
                    const SizedBox(height: 8),
                    Container(height: 11, width: 70,
                        decoration: BoxDecoration(color: Colors.white,
                            borderRadius: BorderRadius.circular(6))),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Container(height: 38,
                              decoration: BoxDecoration(color: Colors.white,
                                  borderRadius: BorderRadius.circular(10))),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Container(height: 38,
                              decoration: BoxDecoration(color: Colors.white,
                                  borderRadius: BorderRadius.circular(10))),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Wallet Screen ──────────────────────────────────────────────
  void _showWalletScreen(BuildContext ctx) {
    Navigator.push(
      ctx,
      MaterialPageRoute(builder: (_) => const WalletScreen()),
    );
  }

  // ── Home Feed ──────────────────────────────────────────────────
  Widget _homeFeed() {
    final partners = _filtered;
    return Consumer<AppProvider>(
      builder: (ctx, appProv, _) => Column(
        children: [
          // ── App Bar ────────────────────────────────────────
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            color: Colors.white,
            child: Column(
              children: [
                Row(
                  children: [
                    // Auratalk Logo
                    AppTheme.buildLogo(size: 38),
                    const SizedBox(width: 8),
                    ShaderMask(
                      shaderCallback: (bounds) => const LinearGradient(
                        colors: [Color(0xFFFF6B6B), Color(0xFF845EC2)],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ).createShader(bounds),
                      child: const Text(
                        'Auratalk',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const Spacer(),
                    // Wallet balance
                    GestureDetector(
                      onTap: () => _showWalletScreen(ctx),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 7),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppTheme.primary),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('₹',
                                style: TextStyle(
                                    color: AppTheme.primary,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13)),
                            const SizedBox(width: 3),
                            Text(
                              appProv.walletBalance.toStringAsFixed(2),
                              style: const TextStyle(
                                  color: AppTheme.primary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Search bar
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F5F5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppTheme.divider),
                  ),
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) =>
                        setState(() => _searchQuery = v),
                    decoration: const InputDecoration(
                      hintText: 'Search name',
                      hintStyle: TextStyle(
                          color: AppTheme.textLight, fontSize: 13),
                      prefixIcon: Icon(Icons.search_rounded,
                          color: AppTheme.textGrey, size: 20),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
                const SizedBox(height: 10),

                // Language filter chips
                SizedBox(
                  height: 34,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: _langFilters.length,
                    separatorBuilder: (_, __) =>
                        const SizedBox(width: 6),
                    itemBuilder: (ctx2, i) {
                      final sel = _selectedLang == _langFilters[i];
                      return GestureDetector(
                        onTap: () => setState(
                            () => _selectedLang = _langFilters[i]),
                        child: AnimatedContainer(
                          duration:
                              const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14),
                          decoration: BoxDecoration(
                            color: sel
                                ? Colors.transparent
                                : Colors.white,
                            borderRadius:
                                BorderRadius.circular(20),
                            border: Border.all(
                                color: sel
                                    ? AppTheme.textDark
                                    : AppTheme.divider),
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _langFilters[i],
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: sel
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                              color: sel
                                  ? AppTheme.textDark
                                  : AppTheme.textGrey,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),

          // ── Partner List or Shimmer ─────────────────────────
          Expanded(
            child: appProv.isPartnersLoading
                ? _shimmerList()
                : partners.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Text('😔', style: TextStyle(fontSize: 44)),
                            SizedBox(height: 10),
                            Text('Koi partner nahi mila',
                                style:
                                    TextStyle(color: AppTheme.textGrey)),
                          ],
                        ),
                      )
                    : RefreshIndicator(
                        color: AppTheme.primary,
                        onRefresh: () =>
                            ctx.read<AppProvider>().refreshPartners(),
                        child: ListView.builder(
                          padding: const EdgeInsets.fromLTRB(
                              16, 12, 16, 80),
                          itemCount: partners.length,
                          itemBuilder: (ctx2, i) => PartnerCard(
                            partner: partners[i],
                            onCall: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    CallScreen(partner: partners[i]),
                              ),
                            ),
                            onVideoCall: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    VideoCallScreen(partner: partners[i]),
                              ),
                            ),
                          ),
                        ),
                      ),
          ),
        ],
      ),
    );
  }

  // ── Build ──────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      body: SafeArea(child: _currentPage),

      // ── Bottom Navigation ─────────────────────────────────────
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
                color: Colors.black12,
                blurRadius: 12,
                offset: Offset(0, -2))
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _navIndex,
          onTap: (i) => setState(() => _navIndex = i),
          backgroundColor: Colors.white,
          selectedItemColor: AppTheme.primary,
          unselectedItemColor: AppTheme.textGrey,
          selectedLabelStyle:
              const TextStyle(fontWeight: FontWeight.w600, fontSize: 11),
          unselectedLabelStyle: const TextStyle(fontSize: 11),
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.spatial_audio_off_rounded),
              activeIcon: Icon(Icons.spatial_audio_rounded),
              label: 'Explore',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline_rounded),
              activeIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
