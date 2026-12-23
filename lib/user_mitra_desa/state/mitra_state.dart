import 'package:flutter/material.dart';

import '../../core/utils/formatters.dart';

/// Detail tugas penjemputan yang dikirim ke [DetailPenjemputanPage].
class DetailPenjemputanArgs {
  final String orderNumber;
  final String banjarShort;
  final String locationTitle;
  final String address;
  final String statusText;
  final String weightText;
  final String notes;

  const DetailPenjemputanArgs({
    this.orderNumber = '#PKP-20260927-003',
    this.banjarShort = 'Banjar Taman, Ubud',
    this.locationTitle = 'Depo Organik Balai Banjar Taman',
    this.address = 'Jl. Sriwedari No. 12, Ubud, Gianyar',
    this.statusText = 'Terkonfirmasi • Menunggu Keberangkatan',
    this.weightText = '850 kg',
    this.notes =
        'Kunci gerbang depo dipegang pecalang jaga pos wantilan sebelah timur.',
  });
}

/// State sesi bersama untuk seluruh halaman di modul Mitra TPS3R Desa.
class MitraSessionState extends ChangeNotifier {
  bool isOpActive = true;
  bool showNewRequest = true;
  bool requestAccepted = false;

  int currentBalance = 1850000;
  int monthlyRit = 18;
  int monthlyRevenue = 3850000;

  final List<Map<String, dynamic>> transactions = [
    {
      'title': 'Ritase Banjar Tebesaya',
      'date': 'Hari ini, 11:20 WITA',
      'amount': '+Rp 200.000',
      'status': 'Lunas',
      'isIncome': true,
    },
    {
      'title': 'Ritase Banjar Padangtegal',
      'date': 'Kemarin',
      'amount': '+Rp 250.000',
      'status': 'Lunas',
      'isIncome': true,
    },
    {
      'title': 'Pencairan ke BPD Bali',
      'date': '24 Sep 2026',
      'amount': '-Rp 1.500.000',
      'status': 'Berhasil',
      'isIncome': false,
    },
  ];

  String? get navRequestBadge => showNewRequest ? '4' : '3';

  void toggleOpStatus() {
    isOpActive = !isOpActive;
    notifyListeners();
  }

  void acceptNewRequest() {
    showNewRequest = false;
    requestAccepted = true;
    notifyListeners();
  }

  void rejectNewRequest() {
    showNewRequest = false;
    notifyListeners();
  }

  int withdrawAll() {
    final amount = currentBalance;
    if (amount <= 0) return 0;
    currentBalance = 0;
    transactions.insert(0, {
      'title': 'Pencairan ke BPD Bali',
      'date': 'Baru saja',
      'amount': '-${formatRupiah(amount)}',
      'status': 'Diproses',
      'isIncome': false,
    });
    notifyListeners();
    return amount;
  }
}
