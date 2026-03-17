// ─────────────────────────────────────────────────────────────────
//  app_provider.dart  –  Wallet, Favourites, Call History
// ─────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/partner_model.dart';

class CallRecord {
  final String partnerName;
  final String partnerAvatar;
  final int durationSeconds;
  final int pricePerMin;
  final DateTime calledAt;

  CallRecord({
    required this.partnerName,
    required this.partnerAvatar,
    required this.durationSeconds,
    required this.pricePerMin,
    required this.calledAt,
  });

  double get cost => (durationSeconds / 60) * pricePerMin;

  String get durationText {
    final m = (durationSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (durationSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }
}

class AppProvider extends ChangeNotifier {
  double _walletBalance = 0.0;
  bool _isPartnersLoading = true;
  List<String> _favouritePartnerNames = [];
  List<CallRecord> _callHistory = [];
  int _totalCallsCount = 0;
  double _totalAmountSpent = 0.0;

  double get walletBalance => _walletBalance;
  bool get isPartnersLoading => _isPartnersLoading;
  List<String> get favouritePartnerNames => _favouritePartnerNames;
  List<CallRecord> get callHistory => _callHistory;
  int get totalCallsCount => _totalCallsCount;
  double get totalAmountSpent => _totalAmountSpent;

  String get walletBalanceText {
    if (_walletBalance >= 1000) {
      return '₹${(_walletBalance / 1000).toStringAsFixed(1)}K';
    }
    return '₹${_walletBalance.toStringAsFixed(2)}';
  }

  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _walletBalance = prefs.getDouble('walletBalance') ?? 0.0;
    _favouritePartnerNames = prefs.getStringList('favourites') ?? [];
    _totalCallsCount = prefs.getInt('totalCalls') ?? 0;
    _totalAmountSpent = prefs.getDouble('totalSpent') ?? 0.0;
    notifyListeners();

    await Future.delayed(const Duration(milliseconds: 1500));
    _isPartnersLoading = false;
    notifyListeners();
  }

  Future<void> addMoney(double amount) async {
    _walletBalance += amount;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('walletBalance', _walletBalance);
    notifyListeners();
  }

  Future<bool> deductMoney(double amount) async {
    if (_walletBalance < amount) return false;
    _walletBalance -= amount;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble('walletBalance', _walletBalance);
    notifyListeners();
    return true;
  }

  bool isFavourite(String partnerName) {
    return _favouritePartnerNames.contains(partnerName);
  }

  Future<void> toggleFavourite(String partnerName) async {
    if (_favouritePartnerNames.contains(partnerName)) {
      _favouritePartnerNames.remove(partnerName);
    } else {
      _favouritePartnerNames.add(partnerName);
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('favourites', _favouritePartnerNames);
    notifyListeners();
  }

  Future<void> addCallRecord(CallRecord record) async {
    _callHistory.insert(0, record);
    _totalCallsCount++;
    _totalAmountSpent += record.cost;
    await deductMoney(record.cost);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('totalCalls', _totalCallsCount);
    await prefs.setDouble('totalSpent', _totalAmountSpent);
    notifyListeners();
  }

  Future<void> refreshPartners() async {
    _isPartnersLoading = true;
    notifyListeners();
    await Future.delayed(const Duration(milliseconds: 1200));
    _isPartnersLoading = false;
    notifyListeners();
  }
}
