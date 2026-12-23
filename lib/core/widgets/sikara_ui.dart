import 'package:flutter/material.dart';

import '../theme/sikara_colors.dart';

/// Dekorasi standar kartu putih SIKARA pada modul Admin Desa.
BoxDecoration sikaraCardDecoration() {
  return BoxDecoration(
    color: SikaraColors.cardSurface,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: SikaraColors.borderSubtle),
    boxShadow: [
      BoxShadow(
        color: SikaraColors.primary.withValues(alpha: 0.05),
        blurRadius: 14,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

/// Menampilkan notifikasi SnackBar bergaya standar SIKARA.
void showSikaraSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: SikaraColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}

/// Garis pegangan kecil di bagian atas modal bottom sheet.
class SikaraSheetHandle extends StatelessWidget {
  const SikaraSheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 40,
        height: 4,
        decoration: BoxDecoration(
          color: SikaraColors.borderSubtle,
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}
