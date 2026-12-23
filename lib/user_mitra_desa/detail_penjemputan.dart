import 'dart:async';
import 'package:flutter/material.dart';

import 'state/mitra_state.dart';
import 'widgets/mitra_bottom_nav.dart';

class DetailPenjemputanPage extends StatefulWidget {
  const DetailPenjemputanPage({super.key});

  @override
  State<DetailPenjemputanPage> createState() => _DetailPenjemputanPageState();
}

class _DetailPenjemputanPageState extends State<DetailPenjemputanPage> {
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
  static const Color outline = MitraColors.outline;

  bool isConnecting = false;
  bool isNavigationActive = false;

  final String profileImage =
      'https://lh3.googleusercontent.com/aida/ALJJyrBGcw53KjwdjKNu1-TcKEc_xDUp4Hhw4jGJGj6N7WCFmzG2dS-hbd87N6SjzTYNf-ZqnRXdAYCPgzJBNnrojJ1aS77v-EoaIkQtF5Ioyrfsz-j7DFZX9WJ1_InMQdoHC_Gh68U-7QqndKlHo4EJUPqmQFWjMiOyrmDcVJItQU3jYYm3eHRWydWDV7NQsSLvzIN7_0jCNnT6S8TEIPKr4UQ3Lpnbw3wiOMgjTwTBweQF5JXfUiOhKw0CP5Q';

  final String mapImage =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCV_epsZoZX9r6K0aWknMNd1LLX0rFxW8SSByQuHxbL0Dl8h085a-qLgeSf14AiWSQkGUCmv41KsXA48wmT7L2xTP7vOwsiTwZY5GAqKks2ZrUM4G3JiQ3iSOFzYrjckoUnrV8Y8CU07Y0E0TjPID_uKgxyreSDoqnCxBuChJJ4UG4ZK7LjWBERl6EHcNebab8eTpjsR_8uXn-IZXlK_AidXcyNcfBMi1rNkle6oPM';

  Future<void> startTrip() async {
    if (isConnecting || isNavigationActive) return;

    setState(() {
      isConnecting = true;
    });

    await Future.delayed(const Duration(milliseconds: 1200));

    if (!mounted) return;

    setState(() {
      isConnecting = false;
      isNavigationActive = true;
    });
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  Widget card({
    required Widget child,
    EdgeInsetsGeometry padding = const EdgeInsets.all(16),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget sectionIcon(
    IconData icon, {
    double size = 40,
    Color background = surfaceLow,
    Color foreground = primaryContainer,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: foreground, size: size == 40 ? 24 : 20),
    );
  }

  Widget smallLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w600,
        color: onSurfaceVariant,
        letterSpacing: 0.7,
      ),
    );
  }

  Widget bodyText(
    String text, {
    Color color = onSurfaceVariant,
    double size = 14,
    FontWeight weight = FontWeight.w400,
  }) {
    return Text(
      text,
      style: TextStyle(
        fontSize: size,
        color: color,
        fontWeight: weight,
        height: 1.45,
      ),
    );
  }

  Widget header() {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: white.withValues(alpha: 0.96),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.06),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          InkWell(
            onTap: () => Navigator.maybePop(context),
            borderRadius: BorderRadius.circular(30),
            child: const SizedBox(
              width: 44,
              height: 44,
              child: Icon(Icons.arrow_back, color: onSurface, size: 22),
            ),
          ),
          const SizedBox(width: 8),
          const Expanded(
            child: Text(
              'Detail Penjemputan',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: onSurface,
              ),
            ),
          ),
          ClipOval(
            child: Image.network(
              profileImage,
              width: 34,
              height: 34,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const CircleAvatar(
                backgroundColor: surfaceHigh,
                child: Icon(Icons.person, color: primary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  DetailPenjemputanArgs get _args {
    final arg = ModalRoute.of(context)?.settings.arguments;
    if (arg is DetailPenjemputanArgs) return arg;
    return const DetailPenjemputanArgs();
  }

  Widget statusSection() {
    final args = _args;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: secondaryContainer,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: secondary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 7),
              Text(
                args.statusText,
                style: const TextStyle(
                  fontSize: 12,
                  color: Color(0xFF357215),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              args.orderNumber,
              style: const TextStyle(
                color: primary,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
            bodyText(args.banjarShort, size: 11),
          ],
        ),
      ],
    );
  }

  Widget locationCard() {
    final args = _args;
    return card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              sectionIcon(Icons.location_on_outlined),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    smallLabel('TITIK JEMPUT DEPO'),
                    const SizedBox(height: 4),
                    Text(
                      args.locationTitle,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: onSurface,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 4),
                    bodyText(args.address),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Tampilan peta statis
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              height: 160,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    mapImage,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      color: surfaceHigh,
                      child: const Center(
                        child: Icon(
                          Icons.map_outlined,
                          size: 48,
                          color: primary,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 10,
                    bottom: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: white.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.near_me, color: secondary, size: 18),
                          const SizedBox(width: 7),
                          bodyText(
                            '2.4 km (± 8 Menit dari TPS3R)',
                            color: onSurface,
                            size: 12,
                            weight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              onPressed: () {
                showMessage('Membuka Google Maps...');
              },
              icon: const Icon(Icons.explore_outlined, size: 20),
              label: const Text('Buka Google Maps / Navigasi'),
              style: ElevatedButton.styleFrom(
                backgroundColor: surfaceContainer,
                foregroundColor: primary,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                textStyle: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget loadSummaryCard() {
    final components = [
      'Canang sari basah',
      'Sisa janur kelapa',
      'Danyuh kering',
      'Abu & dupa padam',
    ];

    return card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.compost, color: primary, size: 21),
              const SizedBox(width: 7),
              const Expanded(
                child: Text(
                  'Ringkasan Muatan Upakara',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: primary,
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: surfaceHigh,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: bodyText(
                  'Organik Ritual',
                  size: 10,
                  weight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: _summaryBox(
                  title: 'Estimasi Total',
                  value: _args.weightText,
                  subtitle: '~17 karung goni',
                  valueColor: primaryContainer,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _summaryBox(
                  title: 'Komposisi Sampah',
                  value: 'Canang & Janur',
                  subtitle: 'Danyuh + dupa padam',
                  valueSize: 14,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: surfaceLow,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                smallLabel('Rincian Komponen Sisa Upakara:'),
                const SizedBox(height: 9),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: components.map((item) {
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: white,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: bodyText(item, color: onSurface, size: 12),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          coordinatorCard(),
        ],
      ),
    );
  }

  Widget _summaryBox({
    required String title,
    required String value,
    required String subtitle,
    Color valueColor = onSurface,
    double valueSize = 20,
  }) {
    return Container(
      constraints: const BoxConstraints(minHeight: 106),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          bodyText(title, size: 11),
          const SizedBox(height: 5),
          Text(
            value,
            style: TextStyle(
              color: valueColor,
              fontSize: valueSize,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          bodyText(subtitle, color: outline, size: 11),
        ],
      ),
    );
  }

  Widget coordinatorCard() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: surfaceHigh.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: const BoxDecoration(
              color: Color(0xFFDAE5DC),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.account_circle_outlined,
              color: onSurface,
              size: 23,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Koordinator Lapangan',
                  style: TextStyle(fontSize: 12, color: onSurfaceVariant),
                ),
                SizedBox(height: 3),
                Text(
                  'Pak Wayan Suardana',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: onSurface,
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  'Prajuru Banjar',
                  style: TextStyle(
                    fontSize: 11,
                    color: primary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          Material(
            color: primaryContainer,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: () {
                showMessage('Menghubungi Pak Wayan Suardana...');
              },
              child: const SizedBox(
                width: 44,
                height: 44,
                child: Icon(Icons.call, color: white, size: 20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget driverNote() {
    return card(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          sectionIcon(
            Icons.vpn_key_outlined,
            size: 36,
            background: surfaceContainer,
            foreground: primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Catatan Khusus Pengemudi',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: onSurface,
                  ),
                ),
                const SizedBox(height: 4),
                bodyText(
                  'Kunci gerbang depo dipegang pecalang jaga pos wantilan sebelah timur.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget safetyInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: surfaceLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.verified_user_outlined, color: primary, size: 23),
          const SizedBox(width: 12),
          Expanded(
            child: bodyText(
              'Pastikan terpal bak truk terpasang rapat sebelum keberangkatan untuk mencegah ceceran bunga dan janur di jalan.',
              size: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomAction() {
    final Color buttonColor = isNavigationActive ? secondary : primaryContainer;

    String buttonText;
    IconData buttonIcon;

    if (isConnecting) {
      buttonText = 'Menghubungkan GPS...';
      buttonIcon = Icons.sync;
    } else if (isNavigationActive) {
      buttonText = 'Navigasi Aktif - Dalam Rute';
      buttonIcon = Icons.navigation;
    } else {
      buttonText = 'Mulai Perjalanan ke Lokasi';
      buttonIcon = Icons.arrow_forward;
    }

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
      decoration: BoxDecoration(
        color: white.withValues(alpha: 0.97),
        boxShadow: [
          BoxShadow(
            color: primaryContainer.withValues(alpha: 0.12),
            blurRadius: 24,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            onPressed: isConnecting ? null : startTrip,
            style: ElevatedButton.styleFrom(
              backgroundColor: buttonColor,
              foregroundColor: white,
              disabledBackgroundColor: primaryContainer.withValues(alpha: 0.9),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isConnecting)
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      color: white,
                      strokeWidth: 2,
                    ),
                  )
                else if (isNavigationActive)
                  Icon(buttonIcon, size: 22)
                else
                  const SizedBox.shrink(),
                if (isConnecting || isNavigationActive)
                  const SizedBox(width: 9),
                Text(
                  buttonText,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (!isConnecting && !isNavigationActive) ...[
                  const SizedBox(width: 9),
                  Icon(buttonIcon, size: 22),
                ],
              ],
            ),
          ),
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
                    statusSection(),
                    const SizedBox(height: 16),
                    locationCard(),
                    const SizedBox(height: 16),
                    loadSummaryCard(),
                    const SizedBox(height: 16),
                    driverNote(),
                    const SizedBox(height: 16),
                    safetyInfo(),
                    const SizedBox(height: 12),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomAction(),
    );
  }
}
