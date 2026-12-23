import 'package:flutter/material.dart';

import '../models/admin_models.dart';

const List<DepositItem> adminRecentDeposits = [
  DepositItem(
    initials: 'NM',
    name: 'Ni Luh Putu Meisya',
    timeAgo: 'Baru saja',
    isRecent: true,
    description: 'Canang sari & bunga tabur segar',
    weight: '4.5 kg',
    points: '+90 Poin',
    avatarBg: Color(0xFFD9EED1),
  ),
  DepositItem(
    initials: 'GO',
    name: 'I Gusti Ngurah Oka',
    timeAgo: '25 mnt lalu',
    isRecent: false,
    description: 'Janur, kelapa, & ron batangan',
    weight: '8.2 kg',
    points: '+123 Poin',
    avatarBg: Color(0xFFCDE7C3),
  ),
  DepositItem(
    initials: 'KW',
    name: 'I Ketut Wartawan',
    timeAgo: '1 jam lalu',
    isRecent: false,
    description: 'Sisa banten pejati pasca piodalan',
    weight: '12.0 kg',
    points: '+240 Poin',
    avatarBg: Color(0xFFE3F2DC),
  ),
];

const List<KramaData> adminKramaList = [
  KramaData(
    initials: 'NP',
    name: 'Ni Putu Meisya Pradnya Dewi',
    shortName: 'Meisya Dewi',
    banjar: 'Banjar Taman Kelod',
    code: 'KRM-0482',
    currentPoints: 1250,
    tier: 'Krama Mula',
  ),
  KramaData(
    initials: 'GO',
    name: 'I Gusti Ngurah Oka',
    shortName: 'Ngurah Oka',
    banjar: 'Banjar Taman Kaja',
    code: 'KRM-0317',
    currentPoints: 890,
    tier: 'Krama Aktif',
  ),
  KramaData(
    initials: 'KW',
    name: 'I Ketut Wartawan',
    shortName: 'Ketut Wartawan',
    banjar: 'Banjar Taman Kangin',
    code: 'KRM-0209',
    currentPoints: 1640,
    tier: 'Krama Lestari',
  ),
];

const List<WasteCategory> adminWasteCategories = [
  WasteCategory(
    icon: Icons.spa_outlined,
    title: 'Canang Sari & Banten Pelengkap',
    pointsPerKg: 20,
  ),
  WasteCategory(
    icon: Icons.grass_rounded,
    title: 'Janur, Ron, Slepan & Dikelet',
    pointsPerKg: 15,
  ),
  WasteCategory(
    icon: Icons.local_florist_outlined,
    title: 'Sisa Buah & Biji Upakara (Basah)',
    pointsPerKg: 25,
  ),
  WasteCategory(
    icon: Icons.recycling_rounded,
    title: 'Dupa Padam & Abu Canang (Terpilah)',
    pointsPerKg: 10,
  ),
];

const List<FleetOption> adminFleetOptions = [
  FleetOption(
    title: '1 Ritase Truk Engkel',
    capacity: 'Kapasitas maks 1.500 kg (4 m³ volume)',
    price: 200000,
    unit: '/ ritase',
    ritaseLabel: '1 Ritase',
    recommended: true,
  ),
  FleetOption(
    title: '2 Ritase Truk (Bertahap)',
    capacity: 'Kapasitas hingga 3.000 kg (Pembersihan Total)',
    price: 400000,
    unit: '/ 2 ritase',
    ritaseLabel: '2 Ritase',
    recommended: false,
  ),
];

const List<DateOption> adminDateOptions = [
  DateOption(
    label: 'Hari Ini',
    subLabel: 'Sore 16:00',
    sessionTitle: 'Sore: 16:00 – 17:30 WITA',
    sessionNote: 'Pengangkutan cepat sebelum depo ditutup malam',
  ),
  DateOption(
    label: 'Besok',
    subLabel: '28 Sep 2026',
    sessionTitle: 'Pagi: 08:30 – 10:30 WITA',
    sessionNote: 'Cocok sebelum kepadatan aktivitas wantilan siang',
  ),
  DateOption(
    label: 'Lusa',
    subLabel: '29 Sep 2026',
    sessionTitle: 'Pagi: 09:00 – 11:00 WITA',
    sessionNote: 'Jadwal reguler pasca upacara piodalan banjar',
  ),
];

const List<MitraOption> adminMitraOptions = [
  MitraOption(
    name: 'TPS3R Lestari Mandiri Ubud',
    rating: '4.9',
    pickupCount: '142x pickup di Ubud',
    distance: '1.8 km dari Balai Banjar Taman',
    driverName: 'I Ketut Sudirga',
    vehicleInfo: 'Isuzu Elf Bak Terpal • DK 8241 FE',
  ),
  MitraOption(
    name: 'TPS3R Sayan Hijau Asri',
    rating: '4.8',
    pickupCount: '98x pickup di Ubud',
    distance: '2.4 km dari Balai Banjar Taman',
    driverName: 'I Made Suardana',
    vehicleInfo: 'Mitsubishi Colt Diesel • DK 8412 GB',
  ),
  MitraOption(
    name: 'TPS3R Mas Bersih Mandiri',
    rating: '4.7',
    pickupCount: '76x pickup di Ubud',
    distance: '3.1 km dari Balai Banjar Taman',
    driverName: 'I Nyoman Artawan',
    vehicleInfo: 'Toyota Dyna Bak Terbuka • DK 8190 CD',
  ),
];
