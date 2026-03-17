// ─────────────────────────────────────────────────────────────────
//  video_call_screen.dart  –  Auratalk Video Call UI
// ─────────────────────────────────────────────────────────────────
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../models/partner_model.dart';
import '../providers/app_provider.dart';

class VideoCallScreen extends StatefulWidget {
  final PartnerModel partner;
  const VideoCallScreen({super.key, required this.partner});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen>
    with TickerProviderStateMixin {
  String _callState = 'connecting';
  Duration _elapsed = Duration.zero;
  Timer? _timer;
  bool _isMuted = false;
  bool _isCameraOff = false;
  bool _isFrontCamera = true;
  late AnimationController _pulseCtrl;
  late Animation<double> _pulseAnim;

  @override
  void initState() {
    super.initState();
    _pulseCtrl = AnimationController(
        vsync: this, duration: const Duration(seconds: 1))
      ..repeat(reverse: true);
    _pulseAnim = Tween<double>(begin: 1.0, end: 1.12).animate(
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
            pricePerMin: widget.partner.videoPricePerMin,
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
      (_elapsed.inSeconds / 60) * widget.partner.videoPricePerMin;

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
            colors: [Color(0xFF1A0533), Color(0xFF16213E), Color(0xFF0A2463)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Stack(
            children: [
              // ── Main video area (simulated) ────────────────────
              if (_callState == 'active' && !_isCameraOff)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.videoColor.withOpacity(0.15),
                          Colors.black.withOpacity(0.6),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Partner's "video" feed simulation
                          ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              widget.partner.avatarUrl,
                              width: 220,
                              height: 280,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                width: 220,
                                height: 280,
                                decoration: BoxDecoration(
                                  color: AppTheme.videoColor.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Center(
                                  child: Text(
                                    widget.partner.name[0],
                                    style: const TextStyle(
                                        fontSize: 72,
                                        fontWeight: FontWeight.w700,
                                        color: Colors.white),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              // ── Self preview (small box) ───────────────────────
              if (_callState == 'active')
                Positioned(
                  top: 16,
                  right: 16,
                  child: Container(
                    width: 90,
                    height: 120,
                    decoration: BoxDecoration(
                      color: _isCameraOff
                          ? Colors.grey.shade800
                          : AppTheme.videoColor.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.3), width: 1.5),
                    ),
                    child: _isCameraOff
                        ? const Center(
                            child: Icon(Icons.videocam_off_rounded,
                                color: Colors.white54, size: 28),
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    AppTheme.primary.withOpacity(0.5),
                                    AppTheme.secondary.withOpacity(0.5),
                                  ],
                                ),
                              ),
                              child: const Center(
                                child: Icon(Icons.person_rounded,
                                    color: Colors.white70, size: 40),
                              ),
                            ),
                          ),
                  ),
                ),

              // ── Top overlay (name + status) ────────────────────
              Column(
                children: [
                  const SizedBox(height: 16),

                  // Video Call badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      gradient: AppTheme.videoGradient,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.videocam_rounded,
                            color: Colors.white, size: 13),
                        SizedBox(width: 4),
                        Text('Video Call',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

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

                  // If not active, show pulse avatar
                  if (_callState != 'active') ...[
                    const SizedBox(height: 50),
                    ScaleTransition(
                      scale: _pulseAnim,
                      child: Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                              color: AppTheme.videoColor.withOpacity(0.6),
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
                  ],

                  const Spacer(),

                  // Cost indicator
                  if (_callState == 'active')
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        '₹${_currentCost.toStringAsFixed(2)} @ ₹${widget.partner.videoPricePerMin}/min',
                        style: const TextStyle(
                            color: Colors.white70, fontSize: 13),
                      ),
                    ),

                  const SizedBox(height: 16),

                  // Controls
                  Padding(
                    padding: const EdgeInsets.fromLTRB(32, 0, 32, 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _VideoCallBtn(
                          icon: _isMuted
                              ? Icons.mic_off_rounded
                              : Icons.mic_none_rounded,
                          label: _isMuted ? 'Unmute' : 'Mute',
                          onTap: () =>
                              setState(() => _isMuted = !_isMuted),
                          isActive: _isMuted,
                        ),
                        _VideoCallBtn(
                          icon: _isCameraOff
                              ? Icons.videocam_off_rounded
                              : Icons.videocam_rounded,
                          label: _isCameraOff ? 'Camera Off' : 'Camera',
                          onTap: () =>
                              setState(() => _isCameraOff = !_isCameraOff),
                          isActive: _isCameraOff,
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
                        _VideoCallBtn(
                          icon: Icons.flip_camera_android_rounded,
                          label: 'Flip',
                          onTap: () =>
                              setState(() => _isFrontCamera = !_isFrontCamera),
                          isActive: false,
                        ),
                        _VideoCallBtn(
                          icon: Icons.volume_up_rounded,
                          label: 'Speaker',
                          onTap: () {},
                          isActive: false,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VideoCallBtn extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  const _VideoCallBtn({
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
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: isActive
                  ? Colors.white.withOpacity(0.3)
                  : Colors.white.withOpacity(0.12),
              shape: BoxShape.circle,
              border: Border.all(
                  color: Colors.white.withOpacity(0.2), width: 1),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(height: 6),
          Text(label,
              style: const TextStyle(
                  color: Colors.white70, fontSize: 10)),
        ],
      ),
    );
  }
}
