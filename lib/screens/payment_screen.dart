// ─────────────────────────────────────────────────────────────────
//  payment_screen.dart  –  Payment Information (Auratalk style)
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';
import '../models/recharge_pack.dart';

class PaymentScreen extends StatefulWidget {
  final RechargePack pack;
  const PaymentScreen({super.key, required this.pack});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final TextEditingController _upiCtrl =
      TextEditingController(text: 'abc_123@okhdfcbank');
  bool _isLoading = false;

  double get _gst => widget.pack.amount * 0.18;
  double get _platform => 3.0;
  double get _payable => widget.pack.amount + _gst + _platform;

  void _pay() async {
    if (_upiCtrl.text.trim().isEmpty ||
        !_upiCtrl.text.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Please enter a valid UPI ID'),
          backgroundColor: AppTheme.primary,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12)),
        ),
      );
      return;
    }
    setState(() => _isLoading = true);
    await context
        .read<AppProvider>()
        .addMoney(widget.pack.credits.toDouble());
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _isLoading = false);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content:
            Text('₹${widget.pack.credits} added to wallet! 🎉'),
        backgroundColor: AppTheme.success,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)),
      ),
    );
    Navigator.pop(context);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _upiCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded,
              color: AppTheme.textDark, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Payment Information',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.fromLTRB(20, 24, 20, bottomPad + 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Bill breakdown ─────────────────────────────────
            _BillRow('Total Recharge',
                '₹${widget.pack.amount.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _BillRow(
                'GST(18.0%)', '₹${_gst.toStringAsFixed(2)}'),
            const SizedBox(height: 12),
            _BillRow('Platform',
                '₹${_platform.toStringAsFixed(2)}'),
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 14),
              child: Divider(color: AppTheme.divider),
            ),
            _BillRow(
              'Payable Amount',
              '₹${_payable.toStringAsFixed(2)}',
              bold: true,
            ),

            const SizedBox(height: 16),

            // ── Credits info box ───────────────────────────────
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F5E9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: AppTheme.success.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.check_circle_rounded,
                      color: AppTheme.success, size: 20),
                  const SizedBox(width: 10),
                  Text(
                    "You'll get ₹${widget.pack.credits} on this recharge.",
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: AppTheme.textDark),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── UPI ID ─────────────────────────────────────────
            const Text(
              'Enter UPI ID',
              style: TextStyle(
                  fontSize: 13, color: AppTheme.textGrey),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: _upiCtrl,
              keyboardType: TextInputType.emailAddress,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'yourname@bankname',
                hintStyle:
                    const TextStyle(color: AppTheme.textLight),
                filled: true,
                fillColor: Colors.white,
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: AppTheme.divider),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                      color: AppTheme.primary, width: 1.5),
                ),
                contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14, vertical: 14),
              ),
            ),

            const Spacer(),

            // ── PhonePe label ──────────────────────────────────
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Secured by ',
                    style: TextStyle(
                        fontSize: 12, color: AppTheme.textGrey),
                  ),
                  const Text(
                    'PhonePe',
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF5F259F)),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 22,
                    height: 22,
                    decoration: const BoxDecoration(
                      color: Color(0xFF5F259F),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.security,
                        color: Colors.white, size: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Proceed to Pay ─────────────────────────────────
            GestureDetector(
              onTap: _isLoading ? null : _pay,
              child: Container(
                width: double.infinity,
                height: 56,
                decoration: BoxDecoration(
                  color: _upiCtrl.text.contains('@')
                      ? const Color(0xFF5F259F)
                      : Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(16),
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
                        'Proceed to Pay',
                        style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.white),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BillRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  const _BillRow(this.label, this.value, {this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: bold ? 15 : 14,
            fontWeight:
                bold ? FontWeight.w700 : FontWeight.w400,
            color: AppTheme.textDark,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: bold ? 16 : 14,
            fontWeight:
                bold ? FontWeight.w800 : FontWeight.w400,
            color: AppTheme.textDark,
          ),
        ),
      ],
    );
  }
}
