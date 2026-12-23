import 'package:flutter/material.dart';

/// State sesi bersama untuk seluruh halaman di modul Warga / Krama Desa.
class WargaSessionState extends ChangeNotifier {
  int currentPoints = 1250;
  int earnedTotal = 1650;
  int spentTotal = 400;
  int depositCount = 18;
  double totalWeightKg = 64.5;
  int co2ReducedKg = 128;

  String activeDropPointName = 'Balai Banjar Taman';
  String activeDropPointOfficer = 'I Made Wirata';

  final List<Map<String, dynamic>> transactions = [
    {
      'name': 'Setor Canang Sari (4.5 kg)',
      'location': 'Balai Banjar Taman',
      'date': '27 Sep 2026, 09:15 WITA',
      'points': 90,
      'type': 'Masuk',
      'status': 'Berhasil',
      'icon': Icons.eco,
    },
    {
      'name': 'Bonus Partisipasi Purnama',
      'location': 'Purnama Kadasa Ubud',
      'date': '24 Sep 2026, 18:00 WITA',
      'points': 50,
      'type': 'Masuk',
      'status': 'Bonus Banjar',
      'icon': Icons.stars,
    },
    {
      'name': 'Tukar Pupuk Kompos Organik 5kg',
      'location': 'Koperasi Banjar Taman',
      'date': '18 Sep 2026, 11:20 WITA',
      'points': -200,
      'type': 'Penukaran',
      'status': 'Selesai Ambil',
      'icon': Icons.shopping_cart_checkout,
    },
    {
      'name': 'Setor Sisa Janur & Ron (8.0 kg)',
      'location': 'TPS3R Pura Desa Ubud',
      'date': '12 Sep 2026, 16:45 WITA',
      'points': 120,
      'type': 'Masuk',
      'status': 'Berhasil',
      'icon': Icons.eco,
    },
  ];

  void selectDropPoint(String name, String officer) {
    activeDropPointName = name;
    activeDropPointOfficer = officer;
    notifyListeners();
  }

  void recordDeposit({
    required String categoryName,
    required double weightValue,
    required String unitLabel,
    required double weightKg,
    required int points,
  }) {
    final qtyText = weightValue % 1 == 0
        ? weightValue.toStringAsFixed(0)
        : weightValue.toStringAsFixed(1);

    currentPoints += points;
    earnedTotal += points;
    depositCount += 1;
    totalWeightKg = double.parse((totalWeightKg + weightKg).toStringAsFixed(1));
    co2ReducedKg += (weightKg * 2).round();

    transactions.insert(0, {
      'name': 'Setor $categoryName ($qtyText $unitLabel)',
      'location': activeDropPointName,
      'date': 'Baru saja',
      'points': points,
      'type': 'Masuk',
      'status': 'Berhasil',
      'icon': Icons.eco,
    });
    notifyListeners();
  }

  bool redeemReward(Map<String, dynamic> reward) {
    final int cost = reward['points'] as int;
    if (currentPoints < cost) return false;

    currentPoints -= cost;
    spentTotal += cost;
    transactions.insert(0, {
      'name': 'Tukar ${reward['name']}',
      'location': 'Koperasi Banjar Taman',
      'date': 'Baru saja',
      'points': -cost,
      'type': 'Penukaran',
      'status': 'Menunggu Pengambilan',
      'icon': Icons.shopping_cart_checkout,
    });
    notifyListeners();
    return true;
  }
}
