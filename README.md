# VoiceClub – Flutter App (User Version)

A clean **user-only** version of VoiceClub, built with **Flutter + Provider**.

## 🚀 Features (User Only)

- ✅ Onboarding (3 slides — NO Earn slide)
- ✅ Phone Login (+91) with OTP Verification
- ✅ Personal Info (Name only)
- ✅ Language Selection
- ✅ Home: Search + Language Filter + Partner Listing
- ✅ Wallet (Recharge packs: ₹84, ₹199, ₹499…)
- ✅ Transactions Screen (All/Call/Chat)
- ✅ Payment Screen (UPI + GST breakdown + PhonePe)
- ✅ Call Screen (with wallet deduction)
- ✅ Profile Screen
- ❌ Earn/Partner program screen — **REMOVED**

## 📱 Tech Stack

- Flutter 3.x
- Provider (State Management)
- SharedPreferences (Persistence)
- Shimmer (Loading states)
- SmoothPageIndicator (Onboarding)
- CachedNetworkImage

## 🏗️ Setup

```bash
flutter pub get
flutter run
```

## 📁 Structure

```
lib/
├── main.dart
├── theme/app_theme.dart
├── models/
│   ├── partner_model.dart
│   └── recharge_pack.dart
├── providers/
│   ├── auth_provider.dart
│   └── app_provider.dart
├── screens/
│   ├── splash_screen.dart
│   ├── onboarding_screen.dart   ← 3 slides (no earn)
│   ├── login_screen.dart
│   ├── otp_screen.dart
│   ├── personal_info_screen.dart
│   ├── language_screen.dart
│   ├── home_screen.dart         ← 2 nav tabs only
│   ├── call_screen.dart
│   ├── wallet_screen.dart
│   ├── transactions_screen.dart
│   ├── payment_screen.dart
│   └── profile_screen.dart
└── widgets/
    └── partner_card.dart
```
