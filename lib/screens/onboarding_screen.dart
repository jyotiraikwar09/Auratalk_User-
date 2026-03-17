// ─────────────────────────────────────────────────────────────────
//  onboarding_screen.dart  –  3 slides (No "Earn" slide)
//  Exactly like Auratalk: Friends + Safe + Language
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../theme/app_theme.dart';
import 'login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _currentPage = 0;

  // ── Exactly 3 slides matching Auratalk screenshots ──────────
  final List<_OnboardData> _pages = [
    _OnboardData(
      emoji: '🎤',
      illustration: _IllustrationType.friends,
      title: 'Make New Friends On',
      titleHighlight: 'Audio Calls',
      subtitle:
          'Naye dosto se miliye sirf awaaz ke zariye.\nKoi video nahi, sirf dil ki baat!',
      bgColor: const Color(0xFFFFF0F5),
      bubbleColor: const Color(0xFFE8D5F5),
    ),
    _OnboardData(
      emoji: '🛡️',
      illustration: _IllustrationType.shield,
      title: '100% Safe &',
      titleHighlight: 'Secure Audio Calls',
      subtitle:
          'Aapki privacy hamari zimmedari hai.\nHar call encrypted aur safe hai.',
      bgColor: const Color(0xFFECF8FF),
      bubbleColor: const Color(0xFFB3E5FC),
    ),
    _OnboardData(
      emoji: '🌐',
      illustration: _IllustrationType.language,
      title: 'Your Language,',
      titleHighlight: 'Your Style',
      subtitle:
          'Hindi, Tamil, Telugu, Bengali aur bhi\nbahut saari bhashon me baat karein.',
      bgColor: const Color(0xFFF3E5FF),
      bubbleColor: const Color(0xFFCE93D8),
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage < _pages.length - 1) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _goToLogin();
    }
  }

  void _goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          // ── Pages ─────────────────────────────────────────────
          PageView.builder(
            controller: _controller,
            itemCount: _pages.length,
            onPageChanged: (i) => setState(() => _currentPage = i),
            itemBuilder: (ctx, i) =>
                _OnboardPage(data: _pages[i], size: size),
          ),

          // ── Bottom Card ───────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.only(
                left: 28,
                right: 28,
                bottom: MediaQuery.of(context).padding.bottom + 24,
                top: 24,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius:
                    BorderRadius.vertical(top: Radius.circular(28)),
                boxShadow: [
                  BoxShadow(
                      color: Colors.black12,
                      blurRadius: 14,
                      offset: Offset(0, -3))
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page indicator
                  AnimatedSmoothIndicator(
                    activeIndex: _currentPage,
                    count: _pages.length,
                    effect: const WormEffect(
                      dotWidth: 8,
                      dotHeight: 8,
                      activeDotColor: AppTheme.primary,
                      dotColor: AppTheme.divider,
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Title
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w800,
                        color: AppTheme.textDark,
                        height: 1.3,
                      ),
                      children: [
                        TextSpan(
                            text: '${_pages[_currentPage].title}\n'),
                        TextSpan(
                          text: _pages[_currentPage].titleHighlight,
                          style: const TextStyle(
                              color: AppTheme.secondary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _pages[_currentPage].subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 13,
                        color: AppTheme.textGrey,
                        height: 1.6),
                  ),
                  const SizedBox(height: 24),

                  // Continue button
                  _GradientButton(
                    label: _currentPage == _pages.length - 1
                        ? 'Get Started 🚀'
                        : 'Next →',
                    onTap: _next,
                  ),
                  const SizedBox(height: 12),

                  // Skip
                  if (_currentPage < _pages.length - 1)
                    TextButton(
                      onPressed: _goToLogin,
                      child: const Text(
                        'Skip',
                        style: TextStyle(
                            color: AppTheme.textGrey, fontSize: 14),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Onboard Page ─────────────────────────────────────────────────
enum _IllustrationType { friends, shield, language }

class _OnboardPage extends StatelessWidget {
  final _OnboardData data;
  final Size size;
  const _OnboardPage({required this.data, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: data.bgColor,
      child: Center(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Background blob
            Container(
              width: size.width * 0.72,
              height: size.width * 0.72,
              decoration: BoxDecoration(
                color: data.bubbleColor.withOpacity(0.55),
                shape: BoxShape.circle,
              ),
            ),
            // Illustration
            _buildIllustration(data.illustration, size),
          ],
        ),
      ),
    );
  }

  Widget _buildIllustration(_IllustrationType type, Size size) {
    switch (type) {
      case _IllustrationType.friends:
        return _FriendsIllustration(size: size);
      case _IllustrationType.shield:
        return _ShieldIllustration(size: size);
      case _IllustrationType.language:
        return _LanguageIllustration(size: size);
    }
  }
}

// ── Friends Illustration (slide 1) ───────────────────────────────
class _FriendsIllustration extends StatelessWidget {
  final Size size;
  const _FriendsIllustration({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width * 0.65,
      height: size.width * 0.65,
      child: Stack(
        children: [
          // Woman (left)
          Positioned(
            left: 0,
            bottom: 20,
            child: _PersonAvatar(
              emoji: '👩',
              color: const Color(0xFF845EC2),
              size: size.width * 0.28,
              isLeft: true,
            ),
          ),
          // Man (right)
          Positioned(
            right: 0,
            bottom: 40,
            child: _PersonAvatar(
              emoji: '👨',
              color: const Color(0xFFFF9671),
              size: size.width * 0.24,
              isLeft: false,
            ),
          ),
          // Chat bubble left
          Positioned(
            left: size.width * 0.2,
            top: 10,
            child: _ChatBubble(
                color: const Color(0xFF845EC2).withOpacity(0.2)),
          ),
          // Chat bubble right
          Positioned(
            right: size.width * 0.05,
            top: 40,
            child: _ChatBubble(
                color: const Color(0xFFFF9671).withOpacity(0.2)),
          ),
        ],
      ),
    );
  }
}

class _PersonAvatar extends StatelessWidget {
  final String emoji;
  final Color color;
  final double size;
  final bool isLeft;
  const _PersonAvatar(
      {required this.emoji,
      required this.color,
      required this.size,
      required this.isLeft});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 1.4,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(size / 2),
      ),
      alignment: Alignment.center,
      child: Text(emoji, style: TextStyle(fontSize: size * 0.55)),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final Color color;
  const _ChatBubble({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: List.generate(
          3,
          (_) => Container(
            margin: const EdgeInsets.symmetric(horizontal: 2),
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: Colors.grey,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

// ── Shield Illustration (slide 2) ────────────────────────────────
class _ShieldIllustration extends StatelessWidget {
  final Size size;
  const _ShieldIllustration({required this.size});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size.width * 0.55,
      height: size.width * 0.55,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Shield
          CustomPaint(
            size: Size(size.width * 0.45, size.width * 0.55),
            painter: _ShieldPainter(),
          ),
          // Check icon
          Icon(
            Icons.check_circle_rounded,
            color: const Color(0xFF1DA1F2),
            size: size.width * 0.16,
          ),
          // Small icons around
          Positioned(
            top: 10,
            right: 10,
            child: Icon(Icons.chat_bubble_outline_rounded,
                color: Colors.grey.shade600, size: 24),
          ),
          Positioned(
            bottom: 20,
            left: 5,
            child: Icon(Icons.lock_outline_rounded,
                color: Colors.grey.shade600, size: 24),
          ),
          Positioned(
            top: 40,
            left: 0,
            child: Icon(Icons.person_outline_rounded,
                color: Colors.grey.shade600, size: 26),
          ),
          Positioned(
            bottom: 30,
            right: 5,
            child: Icon(Icons.call_outlined,
                color: Colors.grey.shade600, size: 24),
          ),
        ],
      ),
    );
  }
}

class _ShieldPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Outer shield (dark)
    final paintDark = Paint()..color = const Color(0xFF2D3142);
    final paintLight = Paint()..color = Colors.white;
    final paintBlue = Paint()..color = const Color(0xFF1DA1F2);

    final path = Path();
    path.moveTo(size.width / 2, 0);
    path.lineTo(size.width, size.height * 0.28);
    path.lineTo(size.width, size.height * 0.65);
    path.quadraticBezierTo(
        size.width, size.height, size.width / 2, size.height);
    path.quadraticBezierTo(0, size.height, 0, size.height * 0.65);
    path.lineTo(0, size.height * 0.28);
    path.close();

    canvas.drawPath(path, paintDark);

    // Inner white half
    final pathInner = Path();
    pathInner.moveTo(size.width / 2, size.height * 0.05);
    pathInner.lineTo(size.width / 2, size.height * 0.95);
    pathInner.quadraticBezierTo(
        size.width * 0.05, size.height, size.width * 0.05, size.height * 0.65);
    pathInner.lineTo(size.width * 0.05, size.height * 0.3);
    pathInner.close();
    canvas.drawPath(pathInner, paintLight);

    // Blue border
    final paintBorder = Paint()
      ..color = paintBlue.color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;
    canvas.drawPath(path, paintBorder);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ── Language Illustration (slide 3) ──────────────────────────────
class _LanguageIllustration extends StatelessWidget {
  final Size size;
  const _LanguageIllustration({required this.size});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text('🌐', style: TextStyle(fontSize: size.width * 0.28)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 6,
          alignment: WrapAlignment.center,
          children: ['Hindi', 'Tamil', 'Telugu', 'Bengali', 'Odia']
              .map((lang) => Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.8),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: AppTheme.secondary.withOpacity(0.4)),
                    ),
                    child: Text(
                      lang,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.secondary),
                    ),
                  ))
              .toList(),
        ),
      ],
    );
  }
}

// ── Gradient Button ───────────────────────────────────────────────
class _GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _GradientButton({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          gradient: AppTheme.primaryGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primary.withOpacity(0.35),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

// ── Data Model ────────────────────────────────────────────────────
class _OnboardData {
  final String emoji;
  final _IllustrationType illustration;
  final String title;
  final String titleHighlight;
  final String subtitle;
  final Color bgColor;
  final Color bubbleColor;
  const _OnboardData({
    required this.emoji,
    required this.illustration,
    required this.title,
    required this.titleHighlight,
    required this.subtitle,
    required this.bgColor,
    required this.bubbleColor,
  });
}
