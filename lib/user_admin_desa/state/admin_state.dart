import 'package:flutter/material.dart';

import '../data/admin_mock_data.dart';
import '../models/admin_models.dart';

/// State sesi bersama untuk modul Admin Desa (Dasbor, Catat, Pickup, Kas, Warga).
class AdminSessionState extends ChangeNotifier {
  final List<KramaData> kramaList = List<KramaData>.of(adminKramaList);
  final List<DepositItem> recentDeposits =
      List<DepositItem>.of(adminRecentDeposits);

  int selectedKramaIndex = 0;
  int monthlyWeightKg = 3420;

  // Data tagihan & pemesanan pickup aktif untuk disinkronkan ke tab Kas.
  String orderNumber = '#PKP-20260927-003';
  String ritaseLabel = '1 Ritase';
  int totalPrice = 200000;
  String mitraName = 'TPS3R Lestari Mandiri Ubud';
  String scheduleLabel = 'Besok • Pagi: 08:30 – 10:30 WITA';
  bool isPaymentVerified = false;

  void selectKrama(int index) {
    if (index < 0 || index >= kramaList.length) return;
    selectedKramaIndex = index;
    notifyListeners();
  }

  void recordKramaDeposit({
    required int kramaIndex,
    required String description,
    required double weightKg,
    required int earnedPoints,
  }) {
    if (kramaIndex < 0 || kramaIndex >= kramaList.length) return;
    final current = kramaList[kramaIndex];
    kramaList[kramaIndex] = KramaData(
      initials: current.initials,
      name: current.name,
      shortName: current.shortName,
      banjar: current.banjar,
      code: current.code,
      currentPoints: current.currentPoints + earnedPoints,
      tier: current.tier,
    );

    recentDeposits.insert(
      0,
      DepositItem(
        initials: current.initials,
        name: current.name,
        timeAgo: 'Baru saja',
        isRecent: true,
        description: description,
        weight: '${weightKg.toStringAsFixed(1)} kg',
        points: '+$earnedPoints Poin',
        avatarBg: const Color(0xFFD9EED1),
      ),
    );

    monthlyWeightKg += weightKg.round();
    notifyListeners();
  }

  void updatePickupOrder({
    required FleetOption fleet,
    required DateOption date,
    required MitraOption mitra,
  }) {
    ritaseLabel = fleet.ritaseLabel;
    totalPrice = fleet.price;
    mitraName = mitra.name;
    scheduleLabel = '${date.label} • ${date.sessionTitle}';
    isPaymentVerified = false;
    notifyListeners();
  }

  void verifyPayment() {
    if (isPaymentVerified) return;
    isPaymentVerified = true;
    notifyListeners();
  }
}
