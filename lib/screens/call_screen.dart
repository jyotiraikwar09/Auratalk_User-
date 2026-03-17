// ─────────────────────────────────────────────────────────────────
//  call_screen.dart  –  Auratalk Voice Call UI
// ─────────────────────────────────────────────────────────────────
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/partner_model.dart';
import '../providers/app_provider.dart';

class CallScreen extends StatefulWidget {
  final PartnerModel partner;
  const CallScreen({super.key, required this.partner});

  @override
  State<CallScreen> createState() => _CallScreenState();
}

class _CallScreenState extends State<CallScreen>
    with TickerProviderStateMixin {
  String _callState = 'connecting';
  Duration _elapsed = Duration.zero;
  Timer? _timer;
  bool _isMuted = false;
  bool _isSpeaker = false;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.18).animate(
        CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut));

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _callState = 'ringing');
    });
    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        setState(() => _callState = 'active');
        _startTimer();
      }
    });
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _elapsed += const Duration(seconds: 1));
    });
  }

  void _endCall() async {
    _timer?.cancel();
    setState(() => _callState = 'ended');

    if (_elapsed.inSeconds > 0) {
      await context.read<AppProvider>().addCallRecord(CallRecord(
            partnerName: widget.partner.name,
            partnerAvatar: widget.partner.avatarUrl,
            durationSeconds: _elapsed.inSeconds,
            pricePerMin: widget.partner.pricePerMin,
            calledAt: DateTime.now(),
          ));
    }

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) Navigator.pop(context);
    });
  }

  String get _timerText {
    final m = _elapsed.inMinutes.remainder(60).toString().padLeft(2, '0');
    final s = _elapsed.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  String get _statusText {
    switch (_callState) {
      case 'connecting': return 'Connecting…';
      case 'ringing':    return 'Ringing…';
      case 'active':     return _timerText;
      case 'ended':      return 'Call Ended';
      default:           return '';
    }
  }

  double get _currentCost =>
      (_elapsed.inSeconds / 60) * widget.partner.pricePerMin;

  @override
  void dispose() {
    _timer?.cancel();
    _pulseCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0F3460)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),

              // Partner name
              Text(
                widget.partner.name,
                style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white),
              ),
              const SizedBox(height: 6),
              Text(
                widget.partner.title,
                style: TextStyle(
                    fontSize: 15,
                    color: Colors.white.withOpacity(0.7)),
              ),
              const SizedBox(height: 10),

              // Status
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: Container(
                  key: ValueKey(_statusText),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: _callState == 'active'
                        ? AppTheme.onlineGreen.withOpacity(0.2)
                        : Colors.white.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _callState == 'active'
                          ? AppTheme.onlineGreen.withOpacity(0.5)
                          : Colors.white.withOpacity(0.2),
                    ),
                  ),
                  child: Text(
                    _statusText,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: _callState == 'active'
                          ? AppTheme.onlineGreen
                          : Colors.white,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 50),

              // Pulse avatar
              ScaleTransition(
                scale: _pulseAnim,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: AppTheme.primary.withOpacity(0.6),
                        width: 3),
                    color: Colors.white.withOpacity(0.1),
                  ),
                  child: ClipOval(
                    child: Image.network(
                      widget.partner.avatarUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Center(
                        child: Text(
                          widget.partner.name[0],
                          style: const TextStyle(
                              fontSize: 48,
                              fontWeight: FontWeight.w700,
                              color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Cost indicator
              if (_callState == 'active')
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '₹${_currentCost.toStringAsFixed(2)} @ ₹${widget.partner.pricePerMin}/min',
                    style: const TextStyle(
                        color: Colors.white70, fontSize: 13),
                  ),
                ),

              const Spacer(),

              // Controls
              Padding(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 16),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _CallBtn(
                      icon: _isMuted
                          ? Icons.mic_off_rounded
                          : Icons.mic_none_rounded,
                      label: _isMuted ? 'Unmute' : 'Mute',
                      onTap: () =>
                          setState(() => _isMuted = !_isMuted),
                      isActive: _isMuted,
                    ),
                    // End Call
                    GestureDetector(
                      onTap: _callState == 'ended' ? null : _endCall,
                      child: Container(
                        width: 70,
                        height: 70,
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                            Icons.call_end_rounded,
                            color: Colors.white,
                            size: 30),
                      ),
                    ),
                    _CallBtn(
                      icon: _isSpeaker
                          ? Icons.volume_up_rounded
                          : Icons.volume_down_rounded,
                      label: 'Speaker',
                      onTap: () =>
                          setState(() => _isSpeaker = !_isSpeaker),
                      isActive: _isSpeaker,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _CallBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  const _CallBtn({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isActive
                  ? Colors.white.withOpacity(0.3)
                  : Colors.white.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 24),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}
