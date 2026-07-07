import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_text_styles.dart';

/// Member Progress Tile untuk Ticket Page
/// Menampilkan avatar member, nama, subtitle, dan ring progress berbasis logika bisnis
class MemberProgressTile extends StatelessWidget {
  final String name;
  final String subtitle; // Format: "9 Jul 30 AM" atau waktu lain
  final double? percent; // null kalau sudah selesai (pakai checklist)
  final String? avatarUrl; // Optional: kalau null pakai inisial
  final bool isDark;

  const MemberProgressTile({
    super.key,
    required this.name,
    required this.subtitle,
    required this.isDark,
    this.percent,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    // Warna ring berdasarkan persentase (logika bisnis)
    final ringColor = percent != null
        ? AppColors.getProgressColor(percent!)
        : AppColors.green;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.indigo,
            backgroundImage: avatarUrl != null
                ? NetworkImage(avatarUrl!)
                : null,
            child: avatarUrl == null
                ? Text(
                    name[0].toUpperCase(),
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  )
                : null,
          ),
          AppSpacing.hmd,
          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.bodyLight.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isDark
                        ? AppColors.textPrimaryDark
                        : AppColors.textPrimaryStyle,
                  ),
                ),
                Text(
                  subtitle,
                  style: AppTextStyles.caption1Light.copyWith(
                    color: isDark
                        ? AppColors.textSecondaryDark
                        : AppColors.textSecondaryStyle,
                  ),
                ),
              ],
            ),
          ),
          // Progress Ring atau Checklist
          if (percent == null)
            // Sudah selesai - checklist hijau
            Icon(
              Icons.check_circle,
              color: AppColors.green,
              size: 22,
            )
          else
            // Progress ring dengan warna berdasarkan persentase
            SizedBox(
              width: 32,
              height: 32,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Background ring
                  CircularProgressIndicator(
                    value: percent,
                    strokeWidth: 3,
                    backgroundColor: isDark
                        ? AppColors.surface3Dark
                        : AppColors.borderStyle,
                    valueColor: AlwaysStoppedAnimation(ringColor),
                  ),
                  // Percent text
                  Text(
                    '${(percent! * 100).toInt()}%',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? AppColors.textPrimaryDark
                          : AppColors.textPrimaryStyle,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
