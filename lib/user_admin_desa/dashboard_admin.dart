import 'package:flutter/material.dart';

import '../core/theme/sikara_colors.dart';
import '../core/widgets/sikara_ui.dart';
import 'pembayaran.dart';
import 'pencatatan_limbah.dart';
import 'pickup.dart';
import 'widgets/dashboard/admin_shell_widgets.dart';
import 'widgets/dashboard/dashboard_activity_widgets.dart';
import 'widgets/dashboard/dashboard_summary_widgets.dart';

class DashboardAdminPage extends StatefulWidget {
  const DashboardAdminPage({super.key});

  @override
  State<DashboardAdminPage> createState() => _DashboardAdminPageState();
}

class _DashboardAdminPageState extends State<DashboardAdminPage> {
  int _selectedNavIndex = 0;

  void _showActionInfo(String message) => showSikaraSnackBar(context, message);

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
              child: _selectedNavIndex == 0
                  ? _buildDashboardContent()
                  : _selectedNavIndex == 1
                      ? const PencatatanLimbahPage()
                      : _selectedNavIndex == 2
                          ? PickupPage(
                              onProceedToPayment: () {
                                setState(() {
                                  _selectedNavIndex = 3;
                                });
                              },
                            )
                          : _selectedNavIndex == 3
                              ? const PembayaranPage()
                              : AdminTabPlaceholder(
                                  index: _selectedNavIndex,
                                  onBackToDashboard: () =>
                                      setState(() => _selectedNavIndex = 0),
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
  }

  Widget _buildDashboardContent() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const GreetingDepoCard(),
        const SizedBox(height: 14),
        UrgentBannerCard(onOrderPickup: _openPickupTab),
        const SizedBox(height: 14),
        const MetricsGrid(),
        const SizedBox(height: 14),
        OngoingPickupCard(
          onTrackTap: () =>
              _showActionInfo('Melacak posisi Truk Engkel DK 8241 FE...'),
        ),
        const SizedBox(height: 20),
        QuickActionsSection(
          onActionTap: _showActionInfo,
          onCatatTap: _openCatatTab,
          onPickupTap: _openPickupTab,
        ),
        const SizedBox(height: 20),
        RecentDepositsCard(
          onSeeAllTap: () => _showActionInfo(
            'Menampilkan seluruh riwayat setoran di balai.',
          ),
        ),
        const SizedBox(height: 16),
        const PalemahanQuoteCard(),
        const SizedBox(height: 8),
      ],
    );
  }
}
