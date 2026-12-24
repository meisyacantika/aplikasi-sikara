import 'package:flutter/material.dart';

/// Logo SIKARA berbentuk lingkaran di pojok kiri atas header modul Warga Desa.
class WargaHeaderLogo extends StatelessWidget {
  final VoidCallback? onTap;

  const WargaHeaderLogo({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    final badge = Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFF274D16).withValues(alpha: 0.15),
        ),
      ),
      child: ClipOval(
        child: Image.asset(
          'assets/logo-sikara.png',
          fit: BoxFit.contain,
          errorBuilder: (_, _, _) => const Icon(
            Icons.eco,
            color: Color(0xFF103602),
          ),
        ),
      ),
    );

    if (onTap == null) return badge;

    return GestureDetector(
      onTap: onTap,
      child: badge,
    );
  }
}
