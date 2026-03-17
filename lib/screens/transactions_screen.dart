// ─────────────────────────────────────────────────────────────────
//  transactions_screen.dart  –  All Transactions (All/Call/Chat)
//  Like Auratalk screenshot
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme/app_theme.dart';
import '../providers/app_provider.dart';

class TransactionsScreen extends StatefulWidget {
  const TransactionsScreen({super.key});

  @override
  State<TransactionsScreen> createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends State<TransactionsScreen> {
  int _tabIndex = 0; // 0=All, 1=Call, 2=Chat
  final List<String> _tabs = ['All', 'Call', 'Chat'];

  @override
  Widget build(BuildContext context) {
    final app = context.watch<AppProvider>();
    final List<CallRecord> records = app.callHistory;

    List<CallRecord> filtered;
    if (_tabIndex == 0) {
      filtered = records;
    } else if (_tabIndex == 1) {
      filtered = records; // All are call records
    } else {
      filtered = []; // No chat records in this demo
    }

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
          'All Transactions',
          style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppTheme.textDark),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // ── Tab bar ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              children: List.generate(_tabs.length, (i) {
                final isSel = _tabIndex == i;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _tabIndex = i),
                    child: Container(
                      margin: EdgeInsets.only(
                          right: i < _tabs.length - 1 ? 8 : 0),
                      height: 40,
                      decoration: BoxDecoration(
                        color: isSel ? AppTheme.primary : Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: isSel
                                ? AppTheme.primary
                                : AppTheme.divider),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        _tabs[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isSel ? Colors.white : AppTheme.textGrey,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),

          // ── Transaction list ───────────────────────────────
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'No Transaction found',
                          style: TextStyle(
                              fontSize: 14, color: AppTheme.textGrey),
                        ),
                      ],
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) =>
                        const Divider(height: 1, color: AppTheme.divider),
                    itemBuilder: (ctx, i) {
                      final r = filtered[i];
                      return ListTile(
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 8),
                        leading: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: AppTheme.primary.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.call_rounded,
                              color: AppTheme.primary, size: 20),
                        ),
                        title: Text(
                          r.partnerName,
                          style: const TextStyle(
                              fontWeight: FontWeight.w600, fontSize: 14),
                        ),
                        subtitle: Text(
                          'Duration: ${r.durationText}',
                          style: const TextStyle(
                              fontSize: 12, color: AppTheme.textGrey),
                        ),
                        trailing: Text(
                          '- ₹${r.cost.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.red,
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
