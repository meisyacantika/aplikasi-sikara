import 'package:flutter/material.dart';

import 'beranda_krama_page.dart';
import 'state/warga_state.dart';
import 'widgets/warga_bottom_nav.dart';

class PetaUpakaraPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final WargaSessionState? wargaState;

  const PetaUpakaraPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.wargaState,
  });

  @override
  State<PetaUpakaraPage> createState() => _PetaUpakaraPageState();
}

class _PetaUpakaraPageState extends State<PetaUpakaraPage> {
  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color surface = Color(0xFFF1FCF3);
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color textColor = Color(0xFF141E18);
  static const Color muted = Color(0xFF73796C);

  final TextEditingController searchController = TextEditingController();

  int selectedFilter = 0;
  int selectedLocation = 0;
  final Set<int> _bookmarkedIndices = {};

  final List<Map<String, dynamic>> locations = [
    {
      'name': 'Balai Banjar Taman',
      'short': 'Banjar Taman',
      'address': 'Desa Adat Ubud, Jl. Sriwedari No. 12',
      'distance': '350 m',
      'walking': '4 mnt jalan kaki',
      'hours': 'Buka sampai 18:00 WITA',
      'capacity': 310,
      'total': 500,
      'remaining': 190,
      'icon': Icons.recycling,
      'officer': 'I Ketut Sukadana',
      'phone': '081234567890',
      'verified': true,
    },
    {
      'name': 'Pura Desa Ubud',
      'short': 'Pura Desa',
      'address': 'Desa Adat Ubud, Gianyar, Bali',
      'distance': '800 m',
      'walking': '10 mnt jalan kaki',
      'hours': 'Informasi jam operasional',
      'capacity': 250,
      'total': 500,
      'remaining': 250,
      'icon': Icons.temple_hindu,
      'officer': 'Petugas Desa',
      'phone': '081234567890',
      'verified': true,
    },
    {
      'name': 'Balai Banjar Sambahan',
      'short': 'Banjar Sambahan',
      'address': 'Banjar Sambahan, Ubud, Gianyar',
      'distance': '1.2 km',
      'walking': '15 mnt jalan kaki',
      'hours': 'Informasi jam operasional',
      'capacity': 200,
      'total': 500,
      'remaining': 300,
      'icon': Icons.location_on,
      'officer': 'Petugas Desa',
      'phone': '081234567890',
      'verified': false,
    },
    {
      'name': 'Pusat Daur Ulang Gianyar',
      'short': 'PDU Gianyar',
      'address': 'Gianyar, Bali',
      'distance': '2.5 km',
      'walking': '30 mnt jalan kaki',
      'hours': 'Informasi jam operasional',
      'capacity': 400,
      'total': 500,
      'remaining': 100,
      'icon': Icons.compost,
      'officer': 'Petugas Daur Ulang',
      'phone': '081234567890',
      'verified': true,
    },
  ];

  final List<String> filters = [
    'Semua',
    'Terdekat (< 1km)',
    'Buka Sekarang',
    'Kapasitas Tersedia',
  ];

  Map<String, dynamic> get currentLocation => locations[selectedLocation];

  List<int> get _filteredLocationIndices {
    final query = searchController.text.trim().toLowerCase();
    final result = <int>[];
    for (int i = 0; i < locations.length; i++) {
      final loc = locations[i];
      if (query.isNotEmpty) {
        final name = (loc['name'] as String).toLowerCase();
        final address = (loc['address'] as String).toLowerCase();
        if (!name.contains(query) && !address.contains(query)) continue;
      }
      if (selectedFilter == 1 && !(loc['distance'] as String).contains('m')) {
        continue;
      }
      if (selectedFilter == 1 && (loc['distance'] as String).contains('km')) {
        continue;
      }
      if (selectedFilter == 2 &&
          !(loc['hours'] as String).toLowerCase().contains('buka')) {
        continue;
      }
      if (selectedFilter == 3 && (loc['remaining'] as int) < 150) {
        continue;
      }
      result.add(i);
    }
    return result;
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 1) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaKramaPage(initialTab: index)),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  void openPhone() {
    _showMessage(
      'Hubungi ${currentLocation['officer']}: ${currentLocation['phone']}',
    );
  }

  void openMaps() {
    _showMessage(
      'Membuka petunjuk arah ke ${currentLocation['name']}, Ubud, Bali.',
    );
  }

  void selectLocation(int index) {
    setState(() {
      selectedLocation = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 110),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearch(),
                    const SizedBox(height: 12),
                    _buildFilters(),
                    const SizedBox(height: 14),
                    _buildMap(),
                    const SizedBox(height: 0),
                    _buildLocationDetails(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? WargaBottomNavBar(selectedIndex: 1, onTap: _handleTabTap)
          : null,
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      decoration: BoxDecoration(
        color: surface.withValues(alpha: 0.96),
        boxShadow: [
          BoxShadow(
            color: primary.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => _handleTabTap(4),
            child: Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, color: primary, size: 28),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'SIKARA',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: primary,
                      ),
                    ),
                    const SizedBox(width: 7),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 9,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: secondaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'KRAMA',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: primary,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                const Row(
                  children: [
                    Icon(Icons.location_on, color: secondary, size: 15),
                    SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        'Desa Adat Ubud • Banjar Taman',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_drop_down, size: 16, color: muted),
                  ],
                ),
              ],
            ),
          ),
          Stack(
            children: [
              IconButton(
                onPressed: () => _showMessage(
                  '4 titik kumpul siap menerima setoran hari ini.',
                ),
                icon: const Icon(
                  Icons.notifications_none,
                  color: muted,
                  size: 25,
                ),
              ),
              Positioned(
                right: 8,
                top: 7,
                child: Container(
                  width: 16,
                  height: 16,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                    color: Color(0xFFBA1A1A),
                    shape: BoxShape.circle,
                  ),
                  child: const Text(
                    '3',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // SEARCH
  Widget _buildSearch() {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 48,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(color: primary.withValues(alpha: 0.06), blurRadius: 12),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.search, color: primary, size: 23),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: searchController,
                    onChanged: (value) {
                      setState(() {
                        final visible = _filteredLocationIndices;
                        if (visible.isNotEmpty &&
                            !visible.contains(selectedLocation)) {
                          selectedLocation = visible.first;
                        }
                      });
                    },
                    style: const TextStyle(fontSize: 12),
                    decoration: const InputDecoration(
                      hintText: 'Cari Banjar, Pura, atau Balai Desa...',
                      hintStyle: TextStyle(fontSize: 11, color: muted),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.mic_none, color: muted, size: 19),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 9),
        SizedBox(
          height: 44,
          child: ElevatedButton.icon(
            onPressed: () {
              selectLocation(0);
            },
            icon: const Icon(Icons.my_location, size: 17, color: secondary),
            label: const Text(
              'Ubud',
              style: TextStyle(
                color: primary,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: secondaryContainer,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
        ),
      ],
    );
  }

  // FILTER
  Widget _buildFilters() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(filters.length, (index) {
          final active = selectedFilter == index;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  selectedFilter = index;
                  final visible = _filteredLocationIndices;
                  if (visible.isNotEmpty &&
                      !visible.contains(selectedLocation)) {
                    selectedLocation = visible.first;
                  }
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: active ? primary : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: primary.withValues(alpha: 0.06), blurRadius: 6),
                  ],
                ),
                child: Row(
                  children: [
                    if (index == 1)
                      const Icon(Icons.near_me, size: 15, color: secondary),
                    if (index == 2)
                      Container(
                        width: 7,
                        height: 7,
                        decoration: const BoxDecoration(
                          color: secondary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    if (index == 3)
                      const Icon(Icons.inventory_2, size: 15, color: secondary),
                    if (index != 0) const SizedBox(width: 5),
                    Text(
                      filters[index],
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: active ? Colors.white : muted,
                      ),
                    ),
                    if (index == 0) ...[
                      const SizedBox(width: 6),
                      Container(
                        width: 17,
                        height: 17,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: secondaryContainer,
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          '4',
                          style: TextStyle(
                            color: primary,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // MAP
  Widget _buildMap() {
    return Container(
      height: 320,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(color: primary.withValues(alpha: 0.12), blurRadius: 15),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              'https://lh3.googleusercontent.com/aida-public/AB6AXuAnmoewd-5G0agYelSH7kgdDL-v1tnArSRpxH6vp8qudIDyjSApFcJuw2TWFI_7Vcc0pGzbisnYPdXwKOtaQb5VR75WHBD_blJVyHi4dbTXXqb9bum9d6uNKypoPogZwRLiFJeCqwp1mW6rLXySXAeNrO_LM7nqYzZsHCbZC7MFqzzc7LKbTJdJi911NCqFFiu0dO_7in--8JHIsFDSKCTCTNKIgiN6JM_nhhLOc3g4w_nDCTElrmhC',
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: const Color(0xFFDCEBD9),
                child: const Center(
                  child: Icon(Icons.map, color: secondary, size: 70),
                ),
              ),
            ),
          ),
          Positioned.fill(child: Container(color: primary.withValues(alpha: 0.08))),

          // Titik lokasi pengguna
          Positioned(
            top: 130,
            left: 0,
            right: 0,
            child: Center(
              child: Column(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    decoration: BoxDecoration(
                      color: secondaryContainer,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 4),
                    ),
                    child: const Icon(Icons.circle, size: 9, color: primary),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 5),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: const Text(
                      'Krama Ubud',
                      style: TextStyle(
                        color: primary,
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Marker lokasi sesuai pencarian & filter aktif
          if (_filteredLocationIndices.contains(0))
            _mapMarker(
              index: 0,
              top: 48,
              left: 0.54,
              title: 'Banjar Taman • 350m',
              icon: Icons.recycling,
            ),
          if (_filteredLocationIndices.contains(1))
            _mapMarker(
              index: 1,
              top: 175,
              left: 0.24,
              title: 'Pura Desa • 800m',
              icon: Icons.temple_hindu,
            ),
          if (_filteredLocationIndices.contains(2))
            _mapMarker(
              index: 2,
              top: 65,
              left: 0.78,
              title: 'Banjar Sambahan • 1.2km',
              icon: Icons.location_on,
            ),
          if (_filteredLocationIndices.contains(3))
            _mapMarker(
              index: 3,
              top: 220,
              left: 0.72,
              title: 'PDU Gianyar • 2.5km',
              icon: Icons.compost,
            ),

          Positioned(
            top: 12,
            left: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  const Icon(Icons.circle, size: 9, color: secondary),
                  const SizedBox(width: 6),
                  Text(
                    '${_filteredLocationIndices.length} Titik Ditampilkan',
                    style: const TextStyle(
                      fontSize: 10,
                      color: primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            bottom: 12,
            right: 12,
            child: Column(
              children: [
                _mapControl(Icons.layers),
                const SizedBox(height: 7),
                _mapControl(Icons.explore),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _mapMarker({
    required int index,
    required double top,
    required double left,
    required String title,
    required IconData icon,
  }) {
    return Positioned(
      top: top,
      left: MediaQuery.of(context).size.width * left,
      child: GestureDetector(
        onTap: () => selectLocation(index),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: selectedLocation == index
                    ? primary
                    : Colors.white.withValues(alpha: 0.95),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.12),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: selectedLocation == index ? Colors.white : primary,
                ),
              ),
            ),
            const SizedBox(height: 3),
            Container(
              width: selectedLocation == index ? 38 : 31,
              height: selectedLocation == index ? 38 : 31,
              decoration: BoxDecoration(
                color: selectedLocation == index ? primary : Colors.white,
                shape: BoxShape.circle,
                border: Border.all(
                  color: selectedLocation == index
                      ? secondaryContainer
                      : Colors.white,
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.15),
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Icon(
                icon,
                color: selectedLocation == index
                    ? secondaryContainer
                    : secondary,
                size: 19,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _mapControl(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.95),
        borderRadius: BorderRadius.circular(10),
      ),
      child: IconButton(
        padding: EdgeInsets.zero,
        onPressed: () {},
        icon: Icon(icon, color: secondary, size: 19),
      ),
    );
  }

  // LOCATION DETAILS
  Widget _buildLocationDetails() {
    final location = currentLocation;
    final int capacity = location['capacity'];
    final int total = location['total'];
    final int remaining = location['remaining'];

    return Transform.translate(
      offset: const Offset(0, -14),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: primary.withValues(alpha: 0.12),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 5,
                decoration: BoxDecoration(
                  color: const Color(0xFFDAE5DC),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 17),

            // Nama lokasi
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              location['name'],
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: primary,
                              ),
                            ),
                          ),
                          if (location['verified']) ...[
                            const SizedBox(width: 5),
                            const Icon(
                              Icons.verified,
                              color: secondary,
                              size: 19,
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 5),
                      Text(
                        location['address'],
                        style: const TextStyle(color: muted, fontSize: 11),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (_bookmarkedIndices.contains(selectedLocation)) {
                        _bookmarkedIndices.remove(selectedLocation);
                        _showMessage(
                          '${location['name']} dihapus dari favorit.',
                        );
                      } else {
                        _bookmarkedIndices.add(selectedLocation);
                        _showMessage(
                          '${location['name']} disimpan ke favorit.',
                        );
                      }
                    });
                  },
                  icon: Icon(
                    _bookmarkedIndices.contains(selectedLocation)
                        ? Icons.bookmark
                        : Icons.bookmark_border,
                    color: primary,
                  ),
                  style: IconButton.styleFrom(backgroundColor: surfaceLow),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Informasi jarak dan jam
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                _infoBadge(
                  Icons.schedule,
                  location['hours'],
                  secondary,
                  surfaceLow,
                ),
                _infoBadge(
                  Icons.directions_walk,
                  '${location['distance']} (${location['walking']})',
                  primary,
                  const Color(0xFFDBE5D8),
                ),
              ],
            ),

            const SizedBox(height: 17),

            // Kapasitas
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: surfaceLow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.inventory_2, color: secondary, size: 19),
                      const SizedBox(width: 7),
                      const Expanded(
                        child: Text(
                          'Kapasitas Tong Upakara',
                          style: TextStyle(
                            color: primary,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: secondaryContainer,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Tersedia',
                          style: TextStyle(
                            color: primary,
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      value: capacity / total,
                      minHeight: 9,
                      backgroundColor: const Color(0xFFDAE5DC),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        secondary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Terisi: $capacity kg / $total kg',
                        style: const TextStyle(color: muted, fontSize: 10),
                      ),
                      Text(
                        'Sisa $remaining kg',
                        style: const TextStyle(
                          color: secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // Jenis upakara
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'JENIS UPAKARA DITERIMA',
                  style: TextStyle(
                    fontSize: 10,
                    color: textColor,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                Text(
                  'Bahan Alami Saja',
                  style: TextStyle(
                    fontSize: 10,
                    color: secondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                _categoryChip(Icons.local_florist, 'Canang sari & Banten'),
                _categoryChip(Icons.spa, 'Janur & Ron'),
                _categoryChip(Icons.restaurant, 'Sisa Buah Upakara'),
                _categoryChip(
                  Icons.local_fire_department,
                  'Dupa Padam (Bukan Plastik)',
                ),
              ],
            ),

            const SizedBox(height: 17),

            // Petugas
            Container(
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFFE0EBE2).withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: primaryContainer,
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(Icons.support_agent, color: Colors.white),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Petugas Desa Siaga',
                          style: TextStyle(color: muted, fontSize: 10),
                        ),
                        Text(
                          location['officer'],
                          style: const TextStyle(
                            color: textColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: openPhone,
                    icon: const Icon(Icons.call, size: 14),
                    label: const Text(
                      'Hubungi',
                      style: TextStyle(fontSize: 10),
                    ),
                    style: ElevatedButton.styleFrom(
                      foregroundColor: primary,
                      backgroundColor: Colors.white,
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 17),

            // Tombol setor
            SizedBox(
              width: double.infinity,
              height: 51,
              child: ElevatedButton.icon(
                onPressed: () {
                  widget.wargaState?.selectDropPoint(
                    currentLocation['name'] as String,
                    currentLocation['officer'] as String,
                  );
                  _handleTabTap(2);
                },
                icon: const Icon(Icons.eco, color: secondaryContainer),
                label: const Text(
                  'Setor di Sini Sekarang',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primary,
                  foregroundColor: Colors.white,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Petunjuk arah
            SizedBox(
              width: double.infinity,
              height: 49,
              child: ElevatedButton.icon(
                onPressed: openMaps,
                icon: const Icon(Icons.turn_right, color: secondary),
                label: const Text(
                  'Petunjuk Arah (Google Maps)',
                  style: TextStyle(
                    color: primary,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: surfaceLow,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoBadge(IconData icon, String text, Color color, Color background) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: color),
          const SizedBox(width: 5),
          Text(
            text,
            style: TextStyle(
              fontSize: 9,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _categoryChip(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: const Color(0xFFE5F1E7),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: secondary),
          const SizedBox(width: 6),
          Text(
            text,
            style: const TextStyle(
              color: textColor,
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

}
