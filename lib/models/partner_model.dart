// ─────────────────────────────────────────────────────────────────
//  partner_model.dart  –  Data model + demo data
// ─────────────────────────────────────────────────────────────────

class PartnerModel {
  final String name;
  final String title;
  final List<String> languages;
  final double rating;
  final int reviews;
  final bool isOnline;
  final int pricePerMin;        // Voice call price
  final int videoPricePerMin;   // Video call price
  final String avatarUrl;
  final String bio;
  final int totalCalls;

  const PartnerModel({
    required this.name,
    required this.title,
    required this.languages,
    required this.rating,
    required this.reviews,
    required this.isOnline,
    required this.pricePerMin,
    this.videoPricePerMin = 10,
    required this.avatarUrl,
    required this.bio,
    required this.totalCalls,
  });
}

// ── Demo Data ────────────────────────────────────────────────────
const List<PartnerModel> demoPartners = [
  PartnerModel(
    name: 'Omita',
    title: 'Joy Helper',
    languages: ['Hindi'],
    rating: 4.5,
    reviews: 1234,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=47',
    bio: 'Main aapki baat sunne ke liye hamesha tayyar hoon. Dil ki baat share karein!',
    totalCalls: 5620,
  ),
  PartnerModel(
    name: 'Neerja',
    title: 'Calm Friend',
    languages: ['Hindi'],
    rating: 4.5,
    reviews: 987,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=44',
    bio: 'Stress-free conversation ki guarantee. Aao baat karte hain!',
    totalCalls: 4110,
  ),
  PartnerModel(
    name: 'Varsha',
    title: 'Happy Coach',
    languages: ['Hindi'],
    rating: 4.6,
    reviews: 2056,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=45',
    bio: 'Life coach | Motivational talks | Positive vibes only 💪',
    totalCalls: 8940,
  ),
  PartnerModel(
    name: 'Saketha',
    title: 'Happy Coach',
    languages: ['Hindi', 'Punjabi'],
    rating: 4.6,
    reviews: 3102,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=46',
    bio: 'Hindi & Punjabi me baat karo. Main hamesha aapke saath hoon!',
    totalCalls: 12300,
  ),
  PartnerModel(
    name: 'Meena',
    title: 'Friendly Listener',
    languages: ['Tamil', 'Hindi'],
    rating: 4.4,
    reviews: 765,
    isOnline: false,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=48',
    bio: 'Music lover & great listener. Tamil & Hindi dono me baat kar sakte ho!',
    totalCalls: 2980,
  ),
  PartnerModel(
    name: 'Anjali',
    title: 'Sweet Companion',
    languages: ['Hindi', 'Marathi'],
    rating: 4.5,
    reviews: 1540,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=49',
    bio: 'Lonely ho? Baat karo! Main hamesha available hoon tumhare liye.',
    totalCalls: 6750,
  ),
  PartnerModel(
    name: 'Kavya',
    title: 'Soul Sister',
    languages: ['Hindi', 'Telugu', 'Tamil'],
    rating: 4.9,
    reviews: 4200,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=50',
    bio: 'Top rated partner! Teen languages me baat karo.',
    totalCalls: 18000,
  ),
  PartnerModel(
    name: 'Rani',
    title: 'Desi Dost',
    languages: ['Bhojpuri', 'Hindi'],
    rating: 4.3,
    reviews: 650,
    isOnline: false,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=42',
    bio: 'Bhojpuri mein baat karna chahte ho? Aaiye, khub sunenge!',
    totalCalls: 2100,
  ),
  PartnerModel(
    name: 'Priya',
    title: 'Sunshine Friend',
    languages: ['Hindi', 'Punjabi'],
    rating: 4.7,
    reviews: 1890,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=43',
    bio: 'Roz naye dost banao! Main hoon yahan aapke liye.',
    totalCalls: 9200,
  ),
  PartnerModel(
    name: 'Sunita',
    title: 'Warm Heart',
    languages: ['Hindi', 'Bengali'],
    rating: 4.5,
    reviews: 1100,
    isOnline: true,
    pricePerMin: 7,
    videoPricePerMin: 10,
    avatarUrl: 'https://i.pravatar.cc/150?img=41',
    bio: 'Hindi aur Bengali dono mein dil kholke baat karo!',
    totalCalls: 5500,
  ),
];
