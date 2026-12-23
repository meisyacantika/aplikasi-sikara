import 'package:flutter/material.dart';

import '../core/utils/formatters.dart';
import 'beranda_mitra_page.dart';
import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';
import 'widgets/mitra_header.dart';

class SaldoPage extends StatefulWidget {
  final bool showBottomNav;
  final ValueChanged<int>? onNavigateToTab;
  final MitraSessionState? mitraState;

  const SaldoPage({
    super.key,
    this.showBottomNav = true,
    this.onNavigateToTab,
    this.mitraState,
  });

  @override
  State<SaldoPage> createState() => _SaldoPageState();
}

class _SaldoPageState extends State<SaldoPage> {
  static const Color surface = MitraColors.surface;
  static const Color white = MitraColors.white;
  static const Color primary = MitraColors.primary;
  static const Color primaryContainer = MitraColors.primaryContainer;
  static const Color secondary = MitraColors.secondary;
  static const Color secondaryContainer = MitraColors.secondaryContainer;
  static const Color surfaceLow = MitraColors.surfaceLow;
  static const Color surfaceContainer = MitraColors.surfaceContainer;
  static const Color surfaceHigh = MitraColors.surfaceHigh;
  static const Color onSurface = MitraColors.onSurface;
  static const Color onSurfaceVariant = MitraColors.muted;

  bool showWithdrawMessage = false;
  int _lastWithdrawnAmount = 1850000;
  int _localBalance = 1850000;

  int get _balance => widget.mitraState?.currentBalance ?? _localBalance;

  void _handleTabTap(int index) {
    if (widget.onNavigateToTab != null) {
      widget.onNavigateToTab!(index);
      return;
    }
    if (index == 3) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => BerandaMitraPage(initialTab: index)),
    );
  }

  final String profileImage =
      'https://lh3.googleusercontent.com/aida/ALJJyrBGcw53KjwdjKNu1-TcKEc_xDUp4Hhw4jGJGj6N7WCFmzG2dS-hbd87N6SjzTYNf-ZqnRXdAYCPgzJBNnrojJ1aS77v-EoaIkQtF5Ioyrfsz-j7DFZX9WJ1_InMQdoHC_Gh68U-7QqndKlHo4EJUPqmQFWjMiOyrmDcVJItQU3jYYm3eHRWydWDV7NQsSLvzIN7_0jCNnT6S8TEIPKr4UQ3Lpnbw3wiOMgjTwTBweQF5JXfUiOhKw0CP5Q';

  void withdraw() {
    if (_balance <= 0) {
      showMessage('Tidak ada saldo yang tersedia untuk dicairkan.');
      return;
    }

    final amount = widget.mitraState != null
        ? widget.mitraState!.withdrawAll()
        : _balance;
    if (widget.mitraState == null) {
      _localBalance = 0;
    }

    setState(() {
      _lastWithdrawnAmount = amount;
      showWithdrawMessage = true;
    });

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (!mounted) return;

      setState(() {
        showWithdrawMessage = false;
      });
    });
  }

  void _showAllTransactions() {
    final txs = widget.mitraState?.transactions ?? const [];
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Riwayat Mutasi Saldo Mitra',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 12),
              for (final tx in txs)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    backgroundColor: (tx['isIncome'] as bool)
                        ? secondaryContainer
                        : surfaceContainer,
                    child: Icon(
                      (tx['isIncome'] as bool)
                          ? Icons.arrow_downward
                          : Icons.arrow_upward,
                      color: primary,
                      size: 18,
                    ),
                  ),
                  title: Text(
                    tx['title'] as String,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${tx['date']} • ${tx['status']}',
                    style: const TextStyle(fontSize: 11),
                  ),
                  trailing: Text(
                    tx['amount'] as String,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: (tx['isIncome'] as bool) ? secondary : onSurface,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Widget header() {
    return MitraHeaderBar(
      leadingIcon: Icons.eco,
      isOperationalActive: widget.mitraState?.isOpActive ?? true,
      showNotificationDot: widget.mitraState?.showNewRequest ?? true,
      avatarImageUrl: profileImage,
      onNotificationTap: () => showMessage('Belum ada notifikasi baru.'),
      onProfileTap: () => _handleTabTap(4),
    );
  }

  Widget balanceCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.22),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            top: -35,
            right: -35,
            child: Container(
              width: 145,
              height: 145,
              decoration: BoxDecoration(
                color: primaryContainer.withValues(alpha: 0.6),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            bottom: -65,
            left: -35,
            child: Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                color: white.withValues(alpha: 0.05),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Hak Pembayaran Siap Tarik',
                      style: TextStyle(
                        color: Color(0xFFA6D38D),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: primaryContainer,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.verified,
                          color: Color(0xFF91BE7A),
                          size: 14,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Terverifikasi',
                          style: TextStyle(
                            color: Color(0xFF91BE7A),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                formatRupiah(_balance),
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w800,
                  color: white,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: withdraw,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: secondaryContainer,
                    foregroundColor: const Color(0xFF357215),
                    elevation: 1,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Tarik Saldo ke Rekening',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(width: 9),
                      Icon(Icons.arrow_forward, size: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget quickAction({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: Material(
        color: white,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: primaryContainer.withValues(alpha: 0.07),
                  blurRadius: 16,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: surfaceContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: primary, size: 22),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: onSurface,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: onSurfaceVariant, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget sectionTitle(String title, {String? trailing}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: onSurface,
            ),
          ),
        ),
        if (trailing != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: surfaceContainer,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              trailing,
              style: const TextStyle(
                color: onSurfaceVariant,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }

  Widget statisticCard({
    required IconData icon,
    required String title,
    required String value,
    Color valueColor = onSurface,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: surfaceLow,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: secondary),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.centerLeft,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget transactionItem({
    required IconData icon,
    required String title,
    required String date,
    required String amount,
    required String status,
    bool isIncome = true,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isIncome
                  ? secondaryContainer.withValues(alpha: 0.6)
                  : surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: isIncome ? const Color(0xFF357215) : onSurfaceVariant,
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: onSurface,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: onSurfaceVariant, fontSize: 11),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: TextStyle(
                  color: isIncome ? secondary : onSurface,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: isIncome
                      ? secondaryContainer.withValues(alpha: 0.7)
                      : surfaceHigh,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Text(
                  status,
                  style: TextStyle(
                    color: isIncome
                        ? const Color(0xFF357215)
                        : onSurfaceVariant,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget withdrawToast() {
    if (!showWithdrawMessage) {
      return const SizedBox.shrink();
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF29332C),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Color(0xFFA6D38D), size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'Permintaan pencairan ${formatRupiah(_lastWithdrawnAmount)} ke BPD Bali •••• 4821 sedang diproses.',
              style: const TextStyle(
                color: Color(0xFFE8F4EA),
                fontSize: 12,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: surface,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            header(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    balanceCard(),
                    const SizedBox(height: 16),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        quickAction(
                          icon: Icons.receipt_long,
                          title: 'Riwayat Pembayaran',
                          subtitle: 'Lihat semua mutasi',
                          onTap: _showAllTransactions,
                        ),
                        const SizedBox(width: 14),
                        quickAction(
                          icon: Icons.account_balance,
                          title: 'Kelola Rekening',
                          subtitle: 'Bank BPD Bali •••• 4821',
                          onTap: () {
                            showMessage('Membuka pengaturan rekening...');
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    sectionTitle('Ringkasan Bulan Ini', trailing: 'Sep 2026'),
                    const SizedBox(height: 12),

                    Row(
                      children: [
                        statisticCard(
                          icon: Icons.local_shipping_outlined,
                          title: 'Total Ritase',
                          value: '18 Rit',
                        ),
                        const SizedBox(width: 14),
                        statisticCard(
                          icon: Icons.trending_up,
                          title: 'Pendapatan',
                          value: 'Rp 3.850.000',
                          valueColor: secondary,
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),

                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Transaksi & Pencairan Terkini',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: onSurface,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: _showAllTransactions,
                          child: const Text(
                            'Lihat Semua',
                            style: TextStyle(
                              color: secondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),

                    Column(
                      children: [
                        for (int i = 0;
                            i <
                                (widget.mitraState?.transactions.length ?? 0);
                            i++) ...[
                          transactionItem(
                            icon: (widget.mitraState!.transactions[i]['isIncome']
                                    as bool)
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            title: widget.mitraState!.transactions[i]['title']
                                as String,
                            date: widget.mitraState!.transactions[i]['date']
                                as String,
                            amount: widget.mitraState!.transactions[i]['amount']
                                as String,
                            status: widget.mitraState!.transactions[i]['status']
                                as String,
                            isIncome: widget.mitraState!
                                .transactions[i]['isIncome'] as bool,
                          ),
                          if (i != widget.mitraState!.transactions.length - 1)
                            const SizedBox(height: 10),
                        ],
                      ],
                    ),
                    const SizedBox(height: 16),
                    withdrawToast(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: widget.showBottomNav
          ? MitraBottomNavBar(selectedIndex: 3, onTap: _handleTabTap)
          : null,
    );
  }
}
