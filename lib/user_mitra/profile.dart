import 'package:flutter/material.dart';

/// Halaman Profil Mitra TPS3R untuk aplikasi SIKARA.
class MitraProfilePage extends StatefulWidget {
  final int initialIndex;

  const MitraProfilePage({
    super.key,
    this.initialIndex = 4,
  });

  @override
  State<MitraProfilePage> createState() => _MitraProfilePageState();
}

class _MitraProfilePageState extends State<MitraProfilePage> {
  // Palet warna SIKARA
  static const Color _primary = Color(0xFF274D16);
  static const Color _secondary = Color(0xFF4C8A2C);
  static const Color _tertiary = Color(0xFFEBF5E7);
  static const Color _neutral = Color(0xFF1F2923);
  static const Color _pageBg = Color(0xFFF3F8F1);
  static const Color _limePill = Color(0xFFB5F282);
  static const Color _mutedText = Color(0xFF5A685E);
  static const Color _borderSubtle = Color(0xFFE2EDE0);
  static const Color _danger = Color(0xFF9B1C1C);
  static const Color _dangerSoft = Color(0xFFFCE2E2);

  bool _isReadyToPickup = true;
  bool _notificationsEnabled = true;
  late int _selectedNavIndex;

  @override
  void initState() {
    super.initState();
    _selectedNavIndex = widget.initialIndex;
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: _primary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _confirmLogout() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Keluar dari Akun?',
            style: TextStyle(
              color: _neutral,
              fontSize: 17,
              fontWeight: FontWeight.w800,
            ),
          ),
          content: const Text(
            'Anda akan keluar dari akun mitra TPS3R Lestari Mandiri Ubud dan kembali ke halaman login.',
            style: TextStyle(
              color: _mutedText,
              fontSize: 13,
              height: 1.4,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              style: TextButton.styleFrom(foregroundColor: _mutedText),
              child: const Text(
                'Batal',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(dialogContext);
                Navigator.of(context).pushReplacementNamed('/login');
              },
              style: FilledButton.styleFrom(
                backgroundColor: _danger,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text(
                'Keluar',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _pageBg,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            _buildTopBar(),
            Expanded(
              child: _selectedNavIndex == 4
                  ? _buildProfileContent()
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildTopBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          bottom: BorderSide(color: _borderSubtle),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: _tertiary,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.eco_rounded,
              color: _primary,
              size: 21,
            ),
          ),
          const Spacer(),
          Material(
            color: _isReadyToPickup ? _limePill : _tertiary,
            borderRadius: BorderRadius.circular(20),
            child: InkWell(
              onTap: () {
                setState(() => _isReadyToPickup = !_isReadyToPickup);
                _showMessage(
                  _isReadyToPickup
                      ? 'Status diubah ke: Siap Angkut'
                      : 'Status diubah ke: Istirahat Sementara',
                );
              },
              borderRadius: BorderRadius.circular(20),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 8,
                      color: _isReadyToPickup ? _primary : _mutedText,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      _isReadyToPickup ? 'Siap Angkut' : 'Nonaktif',
                      style: TextStyle(
                        color: _isReadyToPickup ? _primary : _mutedText,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: () => _showMessage('4 permintaan penjemputan baru menunggu.'),
            borderRadius: BorderRadius.circular(20),
            child: Padding(
              padding: const EdgeInsets.all(6),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  const Icon(
                    Icons.notifications_none_rounded,
                    color: _neutral,
                    size: 24,
                  ),
                  Positioned(
                    right: 1,
                    top: 1,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFC62828),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 1.2),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          InkWell(
            onTap: () => setState(() => _selectedNavIndex = 4),
            borderRadius: BorderRadius.circular(20),
            child: Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: _tertiary,
                shape: BoxShape.circle,
                border: Border.all(color: _borderSubtle, width: 1.4),
              ),
              child: const Text(
                'KS',
                style: TextStyle(
                  color: _primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: [
        _buildIdentityCard(),
        const SizedBox(height: 16),
        _buildStatsRow(),
        const SizedBox(height: 22),
        const Padding(
          padding: EdgeInsets.only(left: 2),
          child: Text(
            'PENGATURAN & LAYANAN',
            style: TextStyle(
              color: _mutedText,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.9,
            ),
          ),
        ),
        const SizedBox(height: 10),
        _buildSettingsCard(),
        const SizedBox(height: 18),
        _buildLogoutButton(),
        const SizedBox(height: 16),
        const Text(
          'SIKARA Mitra v2.4.0 • Tri Hita Karana',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: _mutedText,
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildIdentityCard() {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: _cardDecoration(),
      child: Stack(
        children: [
          Positioned(
            right: -36,
            top: -36,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                color: _limePill.withValues(alpha: 0.25),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 62,
                      height: 62,
                      decoration: BoxDecoration(
                        color: _tertiary,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: _borderSubtle),
                      ),
                      child: const Icon(
                        Icons.recycling_rounded,
                        color: _primary,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'TPS3R Lestari Mandiri Ubud',
                            style: TextStyle(
                              color: _neutral,
                              fontSize: 18,
                              height: 1.2,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.3,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: _limePill,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.verified_rounded,
                                  size: 13,
                                  color: _primary,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Mitra Terverifikasi',
                                  style: TextStyle(
                                    color: _primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: _tertiary.withValues(alpha: 0.78),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Column(
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.person_outline_rounded,
                            size: 18,
                            color: _secondary,
                          ),
                          SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              'I Ketut Sudirga, S.T.',
                              style: TextStyle(
                                color: _neutral,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(top: 1),
                            child: Icon(
                              Icons.local_shipping_outlined,
                              size: 18,
                              color: _secondary,
                            ),
                          ),
                          SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              '3 Unit Truk • Cakupan: Ubud, Sukawati, Blahbatuh',
                              style: TextStyle(
                                color: _neutral,
                                fontSize: 12.5,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return const Row(
      children: [
        Expanded(
          child: _StatCard(
            value: '4.9',
            trailingIcon: Icons.star_rounded,
            label: 'Rating',
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            value: '142',
            label: 'Ritase',
          ),
        ),
        SizedBox(width: 10),
        Expanded(
          child: _StatCard(
            value: '98%',
            valueColor: _secondary,
            label: 'Tepat Waktu',
          ),
        ),
      ],
    );
  }

  Widget _buildSettingsCard() {
    return Container(
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _SettingTile(
            icon: Icons.local_shipping_outlined,
            title: 'Informasi Usaha & Armada',
            subtitle: 'Kelola unit truk & wilayah layanan',
            onTap: () => _showMessage('Membuka Informasi Usaha & Armada...'),
          ),
          const _SettingDivider(),
          _SettingTile(
            icon: Icons.account_balance_outlined,
            title: 'Rekening Bank Pencairan',
            subtitle: 'BPD Bali •••• 4821',
            onTap: () => _showMessage('Membuka Rekening Bank Pencairan...'),
          ),
          const _SettingDivider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: _tertiary,
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    color: _neutral,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Notifikasi Order & Jadwal',
                        style: TextStyle(
                          color: _neutral,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _notificationsEnabled
                            ? 'Aktif untuk order baru'
                            : 'Notifikasi dinonaktifkan',
                        style: const TextStyle(
                          color: _mutedText,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                Switch(
                  value: _notificationsEnabled,
                  activeThumbColor: Colors.white,
                  activeTrackColor: _primary,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: const Color(0xFFCBD5CD),
                  onChanged: (value) {
                    setState(() => _notificationsEnabled = value);
                  },
                ),
              ],
            ),
          ),
          const _SettingDivider(),
          _SettingTile(
            icon: Icons.support_agent_rounded,
            title: 'Pusat Bantuan & Kontak Desa Adat',
            subtitle: 'Layanan dukungan mitra 24/7',
            onTap: () =>
                _showMessage('Membuka Pusat Bantuan & Kontak Desa Adat...'),
          ),
        ],
      ),
    );
  }

  Widget _buildLogoutButton() {
    return SizedBox(
      height: 52,
      child: FilledButton.icon(
        onPressed: _confirmLogout,
        style: FilledButton.styleFrom(
          backgroundColor: _dangerSoft,
          foregroundColor: _danger,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        icon: const Icon(Icons.logout_rounded, size: 19),
        label: const Text(
          'Keluar dari Akun',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    const items = [
      (Icons.home_rounded, Icons.home_outlined, 'Beranda', 0),
      (Icons.assignment_rounded, Icons.assignment_outlined, 'Permintaan', 4),
      (Icons.calendar_today_rounded, Icons.calendar_today_outlined, 'Jadwal', 0),
      (
        Icons.account_balance_wallet_rounded,
        Icons.account_balance_wallet_outlined,
        'Saldo',
        0,
      ),
      (Icons.storefront_rounded, Icons.storefront_outlined, 'Profil', 0),
    ];

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: _borderSubtle),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          child: Row(
            children: List.generate(items.length, (index) {
              final item = items[index];
              final isSelected = index == _selectedNavIndex;
              return Expanded(
                child: InkWell(
                  onTap: () => setState(() => _selectedNavIndex = index),
                  borderRadius: BorderRadius.circular(14),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? _limePill
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Icon(
                              isSelected ? item.$1 : item.$2,
                              size: 21,
                              color: isSelected ? _primary : _mutedText,
                            ),
                          ),
                          if (item.$4 > 0)
                            Positioned(
                              right: 6,
                              top: -2,
                              child: Container(
                                width: 17,
                                height: 17,
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: _primary,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${item.$4}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.$3,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight:
                              isSelected ? FontWeight.w800 : FontWeight.w500,
                          color: isSelected ? _neutral : _mutedText,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: _borderSubtle),
      boxShadow: [
        BoxShadow(
          color: _primary.withValues(alpha: 0.05),
          blurRadius: 14,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final IconData? trailingIcon;
  final Color valueColor;
  final String label;

  const _StatCard({
    required this.value,
    this.trailingIcon,
    this.valueColor = _MitraProfilePageState._neutral,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _MitraProfilePageState._borderSubtle),
        boxShadow: [
          BoxShadow(
            color: _MitraProfilePageState._primary.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                value,
                style: TextStyle(
                  color: valueColor,
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              if (trailingIcon != null) ...[
                const SizedBox(width: 4),
                Icon(
                  trailingIcon,
                  color: _MitraProfilePageState._secondary,
                  size: 18,
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: _MitraProfilePageState._mutedText,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: _MitraProfilePageState._tertiary,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                icon,
                color: _MitraProfilePageState._neutral,
                size: 21,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: _MitraProfilePageState._neutral,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: _MitraProfilePageState._mutedText,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: _MitraProfilePageState._mutedText,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }
}

class _SettingDivider extends StatelessWidget {
  const _SettingDivider();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Divider(
        height: 1,
        color: _MitraProfilePageState._borderSubtle,
      ),
    );
  }
}
