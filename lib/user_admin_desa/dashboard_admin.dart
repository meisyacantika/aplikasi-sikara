import 'package:flutter/material.dart';

import '../core/theme/sikara_colors.dart';
import '../core/utils/formatters.dart';
import '../core/widgets/sikara_ui.dart';
import 'pembayaran.dart';
import 'pencatatan_limbah.dart';
import 'pickup.dart';
import 'state/admin_state.dart';
import 'widgets/dashboard/admin_shell_widgets.dart';
import 'widgets/dashboard/dashboard_activity_widgets.dart';
import 'widgets/dashboard/dashboard_summary_widgets.dart';
import 'widgets/warga/warga_banjar_page.dart';

class DashboardAdminPage extends StatefulWidget {
  const DashboardAdminPage({super.key});

  @override
  State<DashboardAdminPage> createState() => _DashboardAdminPageState();
}

class _DashboardAdminPageState extends State<DashboardAdminPage> {
  int _selectedNavIndex = 0;
  late final AdminSessionState _adminState;

  @override
  void initState() {
    super.initState();
    _adminState = AdminSessionState();
  }

  @override
  void dispose() {
    _adminState.dispose();
    super.dispose();
  }

  void _showActionInfo(String message) => showSikaraSnackBar(context, message);

  void _showAllDepositsSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: SikaraColors.cardSurface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SikaraSheetHandle(),
              const SizedBox(height: 14),
              Text(
                'Seluruh Setoran Balai (${_adminState.recentDeposits.length})',
                style: const TextStyle(
                  color: SikaraColors.neutral,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: _adminState.recentDeposits.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (_, index) {
                    final item = _adminState.recentDeposits[index];
                    return ListTile(
                      tileColor: SikaraColors.softSurface,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      leading: CircleAvatar(
                        backgroundColor: item.avatarBg,
                        child: Text(
                          item.initials,
                          style: const TextStyle(
                            color: SikaraColors.primary,
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      title: Text(
                        item.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      subtitle: Text(
                        '${item.description} • ${item.weight}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 11),
                      ),
                      trailing: Text(
                        item.points,
                        style: const TextStyle(
                          color: SikaraColors.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMonthlyReportDialog() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Ringkasan Laporan Desa'),
        content: Text(
          'Desa Adat Ubud • Banjar Taman\n'
          '• Total Upakara Bulan Ini: ${formatNumber(_adminState.monthlyWeightKg)} kg\n'
          '• Total Setoran Tercatat: ${_adminState.recentDeposits.length} setoran\n'
          '• Status Tagihan Pickup Aktif: '
          '${_adminState.isPaymentVerified ? 'Lunas' : 'Menunggu Pembayaran'}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
  }

  String get _headerTitle {
    switch (_selectedNavIndex) {
      case 0:
        return 'Dasbor';
      case 1:
        return 'Catat';
      case 2:
        return 'Pickup';
      case 3:
        return 'Kas';
      case 4:
        return 'Warga';
      default:
        return 'Dasbor';
    }
  }

  void _openCatatTab() {
    setState(() {
      _selectedNavIndex = 1;
    });
  }

  void _openPickupTab() {
    setState(() {
      _selectedNavIndex = 2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _adminState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: SikaraColors.pageBackground,
          body: SafeArea(
            bottom: false,
            child: Column(
              children: [
                AdminTopHeaderBar(
                  title: _headerTitle,
                  onNotificationTap: () => _showActionInfo(
                    '2 notifikasi baru: kapasitas bak 78% & pickup H-3.',
                  ),
                  onProfileTap: () =>
                      Navigator.of(context).pushNamed('/profil-admin'),
                ),
                Expanded(
                  child: IndexedStack(
                    index: _selectedNavIndex,
                    children: [
                      _buildDashboardContent(),
                      PencatatanLimbahPage(adminState: _adminState),
                      PickupPage(
                        adminState: _adminState,
                        onProceedToPayment: () {
                          setState(() {
                            _selectedNavIndex = 3;
                          });
                        },
                      ),
                      PembayaranPage(adminState: _adminState),
                      WargaBanjarPage(
                        kramaList: _adminState.kramaList,
                        onRecordForKrama: (kramaIndex) {
                          _adminState.selectKrama(kramaIndex);
                          setState(() {
                            _selectedNavIndex = 1;
                          });
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          bottomNavigationBar: AdminBottomNavBar(
            selectedIndex: _selectedNavIndex,
            onTap: (index) {
              setState(() {
                _selectedNavIndex = index;
              });
            },
          ),
        );
      },
    );
  }

  Widget _buildDashboardContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const GreetingDepoCard(),
        const SizedBox(height: 14),
        UrgentBannerCard(onOrderPickup: _openPickupTab),
        const SizedBox(height: 14),
        MetricsGrid(
          monthlyWeightFormatted: formatNumber(_adminState.monthlyWeightKg),
        ),
        const SizedBox(height: 14),
        OngoingPickupCard(
          onTrackTap: () =>
              _showActionInfo('Melacak posisi Truk Engkel DK 8241 FE...'),
        ),
        const SizedBox(height: 20),
        QuickActionsSection(
          onActionTap: (msg) {
            if (msg.contains('Verifikasi Poin')) {
              setState(() => _selectedNavIndex = 4);
              return;
            }
            if (msg.contains('Laporan Desa')) {
              _showMonthlyReportDialog();
              return;
            }
            _showActionInfo(msg);
          },
          onCatatTap: _openCatatTab,
          onPickupTap: _openPickupTab,
        ),
        const SizedBox(height: 20),
        RecentDepositsCard(
          deposits: _adminState.recentDeposits.take(3).toList(),
          onSeeAllTap: _showAllDepositsSheet,
        ),
        const SizedBox(height: 16),
        const PalemahanQuoteCard(),
        const SizedBox(height: 8),
      ],
    );
  }
}
