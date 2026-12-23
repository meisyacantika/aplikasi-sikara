import 'package:flutter/material.dart';

/// Palet warna bersama untuk modul Mitra TPS3R Desa.
class MitraColors {
  MitraColors._();

  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color surface = Color(0xFFF1FCF3);
  static const Color white = Color(0xFFFFFFFF);
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color surfaceHigh = Color(0xFFE0EBE2);
  static const Color surfaceHighest = Color(0xFFDAE5DC);
  static const Color onSurface = Color(0xFF141E18);
  static const Color muted = Color(0xFF43493D);
  static const Color outline = Color(0xFF73796C);
  static const Color errorColor = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color errorText = Color(0xFF93000A);
}

/// Bottom navigation tunggal bersama untuk 5 tab Mitra TPS3R:
/// 0 = Beranda, 1 = Permintaan, 2 = Jadwal, 3 = Saldo, 4 = Profil.
class MitraBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;
  final String? requestBadge;

  const MitraBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
    this.requestBadge = '4',
  });

  static const _items = [
    (Icons.home, 'Beranda'),
    (Icons.assignment, 'Permintaan'),
    (Icons.event_available, 'Jadwal'),
    (Icons.account_balance_wallet, 'Saldo'),
    (Icons.storefront, 'Profil'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.97),
        boxShadow: [
          BoxShadow(
            color: MitraColors.primary.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (index) {
              final isSelected = selectedIndex == index;
              final item = _items[index];
              final badge = index == 1 ? requestBadge : null;

              return InkWell(
                onTap: () => onTap(index),
                child: SizedBox(
                  width: 65,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? MitraColors.secondaryContainer
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Stack(
                          clipBehavior: Clip.none,
                          children: [
                            Icon(
                              item.$1,
                              size: 22,
                              color: isSelected
                                  ? MitraColors.primary
                                  : MitraColors.muted,
                            ),
                            if (badge != null)
                              Positioned(
                                top: -5,
                                right: -10,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 5,
                                    vertical: 1.5,
                                  ),
                                  decoration: BoxDecoration(
                                    color: MitraColors.primaryContainer,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    badge,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.$2,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w500,
                          color: isSelected
                              ? MitraColors.primary
                              : MitraColors.muted,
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
}
