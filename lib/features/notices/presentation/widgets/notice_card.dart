import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/utils/time_formatter.dart';
import '../../domain/models/notice.dart';
import 'notice_card_parts.dart';

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.isExpanded,
    required this.onTap,
    required this.onSwipeToggleRead,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final bool isExpanded;
  final VoidCallback onTap;
  final VoidCallback onSwipeToggleRead;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    final lang = context.locale.languageCode;
    final isUnread = !notice.isRead;

    final cardBg = isUnread
        ? scheme.surface
        : (isDark ? AppColors.darkReadSurface : AppColors.lightReadSurface);
    final titleColor = isUnread
        ? scheme.onSurface
        : scheme.onSurfaceVariant.withValues(alpha: 0.75);
    final metaColor = scheme.onSurfaceVariant.withValues(
      alpha: isUnread ? 0.9 : 0.65,
    );

    return Dismissible(
      key: ValueKey('dismiss_${notice.id}_${notice.isRead}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        onSwipeToggleRead();
        return false;
      },
      background: NoticeSwipeBackground(
        alignment: Alignment.centerLeft,
        isUnread: isUnread,
      ),
      secondaryBackground: NoticeSwipeBackground(
        alignment: Alignment.centerRight,
        isUnread: isUnread,
      ),
      child: Material(
        color: cardBg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(
                color: isUnread
                    ? scheme.primary.withValues(alpha: 0.35)
                    : scheme.outline.withValues(alpha: 0.6),
                width: isUnread ? 1.2 : 1.0,
              ),
            ),
            padding: AppSpacing.cardPadding,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    NoticeCategoryIcon(
                      category: notice.category,
                      isUnread: isUnread,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notice.localizedTitle(lang),
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: titleColor,
                              fontWeight: isUnread
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                              height: 1.25,
                            ),
                          ),
                          const SizedBox(height: AppSpacing.xxs),
                          Text(
                            '${TimeFormatter.formatPublishedTime(notice.publishedAt)} · ${'category_${notice.category}'.tr()}',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: metaColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (isUnread) ...[
                      const SizedBox(width: AppSpacing.xs),
                      NoticeNewBadge(primary: scheme.primary),
                    ],
                  ],
                ),
                AnimatedCrossFade(
                  firstChild: const SizedBox.shrink(),
                  secondChild: _ExpandedBody(
                    notice: notice,
                    lang: lang,
                    onAttachmentTap: onAttachmentTap,
                  ),
                  crossFadeState: isExpanded
                      ? CrossFadeState.showSecond
                      : CrossFadeState.showFirst,
                  duration: const Duration(milliseconds: 200),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ExpandedBody extends StatelessWidget {
  const _ExpandedBody({
    required this.notice,
    required this.lang,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final String lang;
  final ValueChanged<String> onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: scheme.outlineVariant, height: 1),
          const SizedBox(height: AppSpacing.sm),
          Text(
            notice.localizedBody(lang),
            style: theme.textTheme.bodyMedium?.copyWith(
              color: scheme.onSurface.withValues(alpha: 0.9),
              height: 1.45,
            ),
          ),
          if (notice.hasAttachment) ...[
            const SizedBox(height: AppSpacing.sm),
            ActionChip(
              avatar: Icon(Icons.attach_file, size: 16, color: scheme.primary),
              label: Text(
                notice.localizedAttachmentLabel(lang) ?? 'attachment_view'.tr(),
              ),
              backgroundColor: scheme.primaryContainer,
              side: BorderSide.none,
              labelStyle: theme.textTheme.labelMedium?.copyWith(
                color: scheme.primary,
                fontWeight: FontWeight.w600,
              ),
              onPressed: () => onAttachmentTap(notice.attachmentUrl!),
            ),
          ],
        ],
      ),
    );
  }
}
