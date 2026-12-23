import 'package:flutter/material.dart';

import 'mitra_bottom_nav.dart';

/// Header atas bersama pada seluruh halaman utama Mitra TPS3R.
class MitraHeaderBar extends StatelessWidget {
  final IconData leadingIcon;
  final bool isOperationalActive;
  final bool showNotificationDot;
  final String? avatarImageUrl;
  final VoidCallback onNotificationTap;
  final VoidCallback onProfileTap;

  const MitraHeaderBar({
    super.key,
    this.leadingIcon = Icons.eco,
    this.isOperationalActive = true,
    this.showNotificationDot = true,
    this.avatarImageUrl,
    required this.onNotificationTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        boxShadow: [
          BoxShadow(
            color: MitraColors.primary.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: const BoxDecoration(
              color: MitraColors.surfaceContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(leadingIcon, color: MitraColors.primary, size: 22),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: isOperationalActive
                      ? MitraColors.secondaryContainer
                      : MitraColors.surfaceHigh,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      size: 10,
                      color: isOperationalActive
                          ? MitraColors.secondary
                          : MitraColors.muted,
                    ),
                    const SizedBox(width: 5),
                    Text(
                      isOperationalActive ? 'Siap Angkut' : 'Istirahat',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: isOperationalActive
                            ? MitraColors.primary
                            : MitraColors.muted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Stack(
                children: [
                  IconButton(
                    onPressed: onNotificationTap,
                    icon: const Icon(
                      Icons.notifications_none,
                      color: MitraColors.muted,
                      size: 25,
                    ),
                  ),
                  if (showNotificationDot)
                    Positioned(
                      right: 10,
                      top: 9,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: MitraColors.errorColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 4),
              GestureDetector(
                onTap: onProfileTap,
                child: avatarImageUrl != null
                    ? ClipOval(
                        child: Image.network(
                          avatarImageUrl!,
                          width: 34,
                          height: 34,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const CircleAvatar(
                            radius: 17,
                            backgroundColor: MitraColors.surfaceContainer,
                            child: Icon(
                              Icons.person,
                              color: MitraColors.primary,
                              size: 20,
                            ),
                          ),
                        ),
                      )
                    : const CircleAvatar(
                        radius: 17,
                        backgroundColor: MitraColors.surfaceContainer,
                        child: Icon(
                          Icons.person,
                          color: MitraColors.primary,
                          size: 20,
                        ),
                      ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
