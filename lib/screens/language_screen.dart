// ─────────────────────────────────────────────────────────────────
//  language_screen.dart  –  Exactly like Auratalk screenshot
//  Language list with radio buttons + landmark icons
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/auth_provider.dart';
import 'home_screen.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selected = 'Hindi';
  bool _isLoading = false;

  // Languages exactly matching Auratalk screenshot
  final List<_LangItem> _languages = [
    _LangItem('Hindi', 'हिंदी', '🕌', const Color(0xFFF59E0B)),
    _LangItem('Odia', 'ଓଡ଼ିଆ', '🛕', const Color(0xFF9CA3AF)),
    _LangItem('Bengali', 'বাংলা', '🕌', const Color(0xFF9CA3AF)),
    _LangItem('Tamil', 'தமிழ்', '🏛️', const Color(0xFF9CA3AF)),
    _LangItem('Bhojpuri', 'भोजपुरी', '🎭', const Color(0xFF9CA3AF)),
    _LangItem('Telugu', 'తెలుగు', '🏯', const Color(0xFF9CA3AF)),
    _LangItem('Marathi', 'मराठी', '🏰', const Color(0xFF9CA3AF)),
    _LangItem('Punjabi', 'ਪੰਜਾਬੀ', '⛩️', const Color(0xFF9CA3AF)),
    _LangItem('Gujarati', 'ગુજરાતી', '🕌', const Color(0xFF9CA3AF)),
    _LangItem('Kannada', 'ಕನ್ನಡ', '🏛️', const Color(0xFF9CA3AF)),
    _LangItem('Urdu', 'اردو', '🕌', const Color(0xFF9CA3AF)),
    _LangItem('Malayalam', 'മലയാളം', '🛕', const Color(0xFF9CA3AF)),
  ];

  void _selectLanguage() async {
    setState(() => _isLoading = true);
    await context.read<AuthProvider>().setLanguage(_selected);
    await context.read<AuthProvider>().login();
    await Future.delayed(const Duration(milliseconds: 400));
    if (!mounted) return;
    setState(() => _isLoading = false);
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // ── Language List ─────────────────────────────────────
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 60,
                bottom: 16,
              ),
              itemCount: _languages.length,
              itemBuilder: (_, i) {
                final lang = _languages[i];
                final isSel = _selected == lang.name;
                return GestureDetector(
                  onTap: () => setState(() => _selected = lang.name),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    decoration: BoxDecoration(
                      color: isSel
                          ? const Color(0xFFFFF0F0)
                          : Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      border: isSel
                          ? Border.all(
                              color: AppTheme.primary.withOpacity(0.3),
                              width: 1)
                          : null,
                    ),
                    child: Row(
                      children: [
                        // Radio button
                        Container(
                          width: 22,
                          height: 22,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isSel
                                  ? AppTheme.primary
                                  : Colors.grey.shade400,
                              width: isSel ? 2 : 1.5,
                            ),
                          ),
                          child: isSel
                              ? Center(
                                  child: Container(
                                    width: 12,
                                    height: 12,
                                    decoration: const BoxDecoration(
                                      color: AppTheme.primary,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                )
                              : null,
                        ),
                        const SizedBox(width: 16),

                        // Language names
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                lang.name,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: isSel
                                      ? AppTheme.primary
                                      : AppTheme.textDark,
                                ),
                              ),
                              Text(
                                lang.nativeName,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppTheme.textGrey,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Landmark illustration
                        Text(
                          lang.icon,
                          style: TextStyle(
                            fontSize: 36,
                            color: isSel ? null : Colors.grey.shade400,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // ── Floating title ───────────────────────────────────
          // Bottom button
          Container(
            padding: EdgeInsets.fromLTRB(16, 14, 16, bottomPad + 14),
            color: Colors.white,
            child: GestureDetector(
              onTap: _isLoading ? null : _selectLanguage,
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  gradient: AppTheme.primaryGradient,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.primary.withOpacity(0.3),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                alignment: Alignment.center,
                child: _isLoading
                    ? const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2.5),
                      )
                    : const Text(
                        'Select Language',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
              ),
            ),
          ),
        ],
      ),

      // ── Floating question header ───────────────────────────────
      extendBodyBehindAppBar: true,
      floatingActionButtonLocation: FloatingActionButtonLocation.startTop,
      floatingActionButton: Padding(
        padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 8,
            left: 8),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
          child: Row(
            children: [
              const SizedBox(width: 44),
              const Expanded(
                child: Text(
                  'Which language you want to talk?',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppTheme.textDark,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              // Person thinking illustration
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: AppTheme.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: const Text('🤔', style: TextStyle(fontSize: 24)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LangItem {
  final String name;
  final String nativeName;
  final String icon;
  final Color iconColor;
  const _LangItem(this.name, this.nativeName, this.icon, this.iconColor);
}
