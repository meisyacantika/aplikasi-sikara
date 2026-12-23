import 'package:flutter/material.dart';

/// Palet warna bersama untuk modul Warga / Krama Desa.
class WargaColors {
  WargaColors._();

  static const Color primary = Color(0xFF103602);
  static const Color primaryContainer = Color(0xFF274D16);
  static const Color secondary = Color(0xFF2F6B0E);
  static const Color secondaryContainer = Color(0xFFAFF589);
  static const Color background = Color(0xFFF1FCF3);
  static const Color surface = Colors.white;
  static const Color surfaceLow = Color(0xFFEBF7ED);
  static const Color surfaceContainer = Color(0xFFE5F1E7);
  static const Color textColor = Color(0xFF141E18);
  static const Color textSecondary = Color(0xFF43493D);
  static const Color outline = Color(0xFF73796C);

  static const String fontFamily = 'PlusJakartaSans';
}

/// Bottom navigation bersama untuk 5 tab Warga / Krama Desa:
/// 0 = Beranda, 1 = Peta, 2 = Setor, 3 = Poin, 4 = Profil.
class WargaBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const WargaBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: WargaColors.background.withValues(alpha: 0.97),
        boxShadow: [
          BoxShadow(
            color: WargaColors.primary.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 75,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                label: 'Beranda',
                active: selectedIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: selectedIndex == 1 ? Icons.map : Icons.map_outlined,
                label: 'Peta',
                active: selectedIndex == 1,
                onTap: () => onTap(1),
              ),
              GestureDetector(
                onTap: () => onTap(2),
                child: Transform.translate(
                  offset: const Offset(0, -8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 55,
                        height: 55,
                        decoration: BoxDecoration(
                          color: selectedIndex == 2
                              ? WargaColors.primary
                              : WargaColors.primaryContainer,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color:
                                  WargaColors.primary.withValues(alpha: 0.2),
                              blurRadius: 12,
                              offset: const Offset(0, 5),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.eco,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 3),
                      const Text(
                        'Setor',
                        style: TextStyle(
                          fontFamily: WargaColors.fontFamily,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: WargaColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              _NavItem(
                icon: Icons.stars,
                label: 'Poin',
                active: selectedIndex == 3,
                onTap: () => onTap(3),
              ),
              _NavItem(
                icon: selectedIndex == 4
                    ? Icons.account_circle
                    : Icons.account_circle_outlined,
                label: 'Profil',
                active: selectedIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 65,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 44,
              height: 32,
              decoration: BoxDecoration(
                color: active
                    ? WargaColors.secondaryContainer.withValues(alpha: 0.5)
                    : Colors.transparent,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Icon(
                icon,
                color: active ? WargaColors.primary : WargaColors.textSecondary,
                size: 24,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              label,
              style: TextStyle(
                fontFamily: WargaColors.fontFamily,
                fontSize: 10,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? WargaColors.primary : WargaColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
