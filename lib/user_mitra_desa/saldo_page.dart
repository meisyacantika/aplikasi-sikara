import 'package:flutter/material.dart';

class SaldoPage extends StatefulWidget {
  const SaldoPage({super.key});

  @override
  State<SaldoPage> createState() => _SaldoPageState();
}

class _SaldoPageState extends State<SaldoPage> {
  static const Color surface = Color(0xFFF1FCF3);
  static const Color white = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color surfaceHigh = Color(0xFFE0EBE2);
  static const Color onSurface = Color(0xFF141E18);
  static const Color onSurfaceVariant = Color(0xFF43493D);
  static const Color outline = Color(0xFF73796C);

  bool showWithdrawMessage = false;

  final String profileImage =
      'https://lh3.googleusercontent.com/aida/ALJJyrBGcw53KjwdjKNu1-TcKEc_xDUp4Hhw4jGJGj6N7WCFmzG2dS-hbd87N6SjzTYNf-ZqnRXdAYCPgzJBNnrojJ1aS77v-EoaIkQtF5Ioyrfsz-j7DFZX9WJ1_InMQdoHC_Gh68U-7QqndKlHo4EJUPqmQFWjMiOyrmDcVJItQU3jYYm3eHRWydWDV7NQsSLvzIN7_0jCNnT6S8TEIPKr4UQ3Lpnbw3wiOMgjTwTBweQF5JXfUiOhKw0CP5Q';

  void withdraw() {
    setState(() {
      showWithdrawMessage = true;
    });

    Future.delayed(const Duration(milliseconds: 3500), () {
      if (!mounted) return;

      setState(() {
        showWithdrawMessage = false;
      });
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Widget header() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: white.withOpacity(0.96),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: surfaceContainer,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: primaryContainer.withOpacity(0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const Icon(Icons.eco, color: primary, size: 22),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: secondaryContainer,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, color: secondary, size: 8),
                    SizedBox(width: 6),
                    Text(
                      'Siap Angkut',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF357215),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Stack(
                children: [
                  IconButton(
                    onPressed: () {
                      showMessage('Belum ada notifikasi baru.');
                    },
                    icon: const Icon(
                      Icons.notifications_none,
                      color: onSurfaceVariant,
                      size: 24,
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: const Color(0xFFBA1A1A),
                        shape: BoxShape.circle,
                        border: Border.all(color: white, width: 1.5),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 5),
              ClipOval(
                child: Image.network(
                  profileImage,
                  width: 32,
                  height: 32,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => const CircleAvatar(
                    backgroundColor: surfaceHigh,
                    child: Icon(Icons.person, color: primary),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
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
            color: primaryContainer.withOpacity(0.22),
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
                color: primaryContainer.withOpacity(0.6),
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
                color: white.withOpacity(0.05),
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
              const Text(
                'Rp 1.850.000',
                style: TextStyle(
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
                  color: primaryContainer.withOpacity(0.07),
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
            color: primaryContainer.withOpacity(0.06),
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
                  ? secondaryContainer.withOpacity(0.6)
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
                      ? secondaryContainer.withOpacity(0.7)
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
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.check_circle, color: Color(0xFFA6D38D), size: 22),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Permintaan pencairan Rp 1.850.000 ke BPD Bali •••• 4821 sedang diproses.',
              style: TextStyle(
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

  Widget bottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: white.withOpacity(0.97),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withOpacity(0.08),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              navItem(Icons.home_outlined, 'Beranda'),
              navItem(Icons.assignment_outlined, 'Permintaan', badge: '4'),
              navItem(Icons.event_available, 'Jadwal'),
              navItem(Icons.account_balance_wallet, 'Saldo', active: true),
              navItem(Icons.storefront_outlined, 'Profil'),
            ],
          ),
        ),
      ),
    );
  }

  Widget navItem(
    IconData icon,
    String label, {
    bool active = false,
    String? badge,
  }) {
    return InkWell(
      onTap: () {
        if (!active) {
          showMessage('Membuka halaman $label...');
        }
      },
      child: SizedBox(
        width: 68,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                if (active)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: secondaryContainer,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Icon(icon, color: const Color(0xFF357215), size: 20),
                  )
                else
                  Icon(icon, color: onSurfaceVariant, size: 24),
                if (badge != null)
                  Positioned(
                    top: -5,
                    right: -9,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: primaryContainer,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          color: white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? primary : onSurfaceVariant,
              ),
            ),
          ],
        ),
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
                          onTap: () {
                            showMessage('Membuka riwayat pembayaran...');
                          },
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
                          onPressed: () {
                            showMessage('Menampilkan semua transaksi...');
                          },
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
                        transactionItem(
                          icon: Icons.arrow_downward,
                          title: 'Ritase Banjar Tebesaya',
                          date: 'Hari ini, 11:20 WITA',
                          amount: '+Rp 200.000',
                          status: 'Lunas',
                        ),
                        const SizedBox(height: 10),
                        transactionItem(
                          icon: Icons.arrow_downward,
                          title: 'Ritase Banjar Padangtegal',
                          date: 'Kemarin',
                          amount: '+Rp 250.000',
                          status: 'Lunas',
                        ),
                        const SizedBox(height: 10),
                        transactionItem(
                          icon: Icons.arrow_upward,
                          title: 'Pencairan ke BPD Bali',
                          date: '24 Sep 2026',
                          amount: '-Rp 1.500.000',
                          status: 'Berhasil',
                          isIncome: false,
                        ),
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
      bottomNavigationBar: bottomNavigation(),
    );
  }
}
