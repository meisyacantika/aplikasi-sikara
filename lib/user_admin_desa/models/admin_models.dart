import 'package:flutter/material.dart';

/// Item ringkasan setoran terkini pada dashboard admin desa.
class DepositItem {
  final String initials;
  final String name;
  final String timeAgo;
  final bool isRecent;
  final String description;
  final String weight;
  final String points;
  final Color avatarBg;

  const DepositItem({
    required this.initials,
    required this.name,
    required this.timeAgo,
    required this.isRecent,
    required this.description,
    required this.weight,
    required this.points,
    required this.avatarBg,
  });
}

/// Data identitas krama/warga pada form pencatatan limbah.
class KramaData {
  final String initials;
  final String name;
  final String shortName;
  final String banjar;
  final String code;
  final int currentPoints;
  final String tier;

  const KramaData({
    required this.initials,
    required this.name,
    required this.shortName,
    required this.banjar,
    required this.code,
    required this.currentPoints,
    required this.tier,
  });
}

/// Kategori limbah organik upakara beserta poin per kilogram.
class WasteCategory {
  final IconData icon;
  final String title;
  final int pointsPerKg;

  const WasteCategory({
    required this.icon,
    required this.title,
    required this.pointsPerKg,
  });
}

/// Pilihan kapasitas armada pickup TPS3R.
class FleetOption {
  final String title;
  final String capacity;
  final int price;
  final String unit;
  final String ritaseLabel;
  final bool recommended;

  const FleetOption({
    required this.title,
    required this.capacity,
    required this.price,
    required this.unit,
    required this.ritaseLabel,
    required this.recommended,
  });
}

/// Pilihan tanggal & sesi waktu pengangkutan.
class DateOption {
  final String label;
  final String subLabel;
  final String sessionTitle;
  final String sessionNote;

  const DateOption({
    required this.label,
    required this.subLabel,
    required this.sessionTitle,
    required this.sessionNote,
  });
}

/// Data mitra TPS3R penjemput limbah.
class MitraOption {
  final String name;
  final String rating;
  final String pickupCount;
  final String distance;
  final String driverName;
  final String vehicleInfo;

  const MitraOption({
    required this.name,
    required this.rating,
    required this.pickupCount,
    required this.distance,
    required this.driverName,
    required this.vehicleInfo,
  });
}
