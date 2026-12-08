import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/models/notice_filter.dart';

class NoticesEmptyView extends StatelessWidget {
  const NoticesEmptyView({super.key, required this.activeFilter});

  final NoticeFilter activeFilter;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    final (titleKey, subtitleKey, icon) = switch (activeFilter) {
      NoticeFilter.unread => (
        'empty_unread_title',
        'empty_unread_subtitle',
        Icons.done_all_rounded,
      ),
      NoticeFilter.all => (
        'empty_title',
        'empty_subtitle',
        Icons.campaign_rounded,
      ),
      _ => (
        'empty_category_title',
        'empty_category_subtitle',
        Icons.filter_list_off_rounded,
      ),
    };

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: scheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 32, color: scheme.primary),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              titleKey.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitleKey.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: scheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
