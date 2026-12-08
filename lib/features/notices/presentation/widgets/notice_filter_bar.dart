import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../domain/models/notice_filter.dart';

class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.activeFilter,
    required this.unreadCount,
    required this.onSelect,
  });

  final NoticeFilter activeFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.xs,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: Wrap(
        spacing: AppSpacing.xs,
        runSpacing: AppSpacing.xs,
        children: NoticeFilter.values.map((filter) {
          final isSelected = filter == activeFilter;
          final label = filter == NoticeFilter.unread && unreadCount > 0
              ? '${filter.translationKey.tr()} ($unreadCount)'
              : filter.translationKey.tr();

          return ChoiceChip(
            label: Text(label),
            selected: isSelected,
            showCheckmark: false,
            onSelected: (_) => onSelect(filter),
            backgroundColor: scheme.surface,
            selectedColor: scheme.primary,
            side: BorderSide(
              color: isSelected ? scheme.primary : scheme.outline,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
            ),
            labelStyle: theme.textTheme.labelLarge?.copyWith(
              color: isSelected ? scheme.onPrimary : scheme.onSurfaceVariant,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            ),
          );
        }).toList(),
      ),
    );
  }
}
