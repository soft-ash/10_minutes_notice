import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';

class NoticeCategoryIcon extends StatelessWidget {
  const NoticeCategoryIcon({
    super.key,
    required this.category,
    required this.isUnread,
  });

  final String category;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final icon = switch (category) {
      'exams' => Icons.campaign_rounded,
      'classes' => Icons.videocam_rounded,
      _ => Icons.notifications_none_rounded,
    };

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: isUnread
            ? scheme.primaryContainer
            : scheme.outline.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Icon(
        icon,
        size: 20,
        color: isUnread
            ? scheme.primary
            : scheme.onSurfaceVariant.withValues(alpha: 0.6),
      ),
    );
  }
}

class NoticeNewBadge extends StatelessWidget {
  const NoticeNewBadge({super.key, required this.primary});

  final Color primary;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: primary, shape: BoxShape.circle),
        ),
        const SizedBox(width: 5),
        Text(
          'badge_new'.tr(),
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
            color: primary,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class NoticeSwipeBackground extends StatelessWidget {
  const NoticeSwipeBackground({
    super.key,
    required this.alignment,
    required this.isUnread,
  });

  final Alignment alignment;
  final bool isUnread;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      child: Icon(
        isUnread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        color: scheme.primary,
      ),
    );
  }
}
