import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/theme_provider.dart';
import '../controllers/notices_controller.dart';

class NoticesAppBar extends ConsumerWidget implements PreferredSizeWidget {
  const NoticesAppBar({super.key, required this.onMarkAllRead});

  final VoidCallback onMarkAllRead;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(noticesControllerProvider);
    final controller = ref.read(noticesControllerProvider.notifier);
    final theme = Theme.of(context);
    final unreadCount = state.unreadCount;
    final canMarkAll =
        !state.isLoading && !state.isMarkingAllRead && unreadCount > 0;

    return AppBar(
      titleSpacing: AppSpacing.md,
      title: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text('app_title'.tr()),
          if (!state.isLoading && unreadCount > 0) ...[
            const SizedBox(width: AppSpacing.xs),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.xs,
                vertical: 2,
              ),
              decoration: BoxDecoration(
                color: theme.colorScheme.primaryContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                '$unreadCount',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: theme.colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ],
      ),
      actions: [
        TextButton(
          onPressed: canMarkAll ? onMarkAllRead : null,
          child: Text(
            'mark_all_read'.tr(),
            style: theme.textTheme.labelLarge?.copyWith(
              color: canMarkAll
                  ? theme.colorScheme.primary
                  : theme.colorScheme.onSurfaceVariant.withValues(alpha: 0.45),
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.more_vert),
          onSelected: (value) async {
            switch (value) {
              case 'fail_load':
                controller.toggleFailNextLoadOnce();
              case 'fail_save':
                controller.toggleFailNextSaveOnce();
              case 'theme':
                ref.read(appThemeModeProvider.notifier).toggle();
              case 'locale':
                final isBn = context.locale.languageCode == 'bn';
                await context.setLocale(
                  isBn ? const Locale('en') : const Locale('bn'),
                );
            }
          },
          itemBuilder: (context) => [
            CheckedPopupMenuItem<String>(
              value: 'fail_load',
              checked: state.failNextLoadOnce,
              child: Text('debug_fail_next_load'.tr()),
            ),
            CheckedPopupMenuItem<String>(
              value: 'fail_save',
              checked: state.failNextSaveOnce,
              child: Text('debug_fail_next_save'.tr()),
            ),
            const PopupMenuDivider(),
            PopupMenuItem<String>(
              value: 'theme',
              child: Text('debug_toggle_theme'.tr()),
            ),
            PopupMenuItem<String>(
              value: 'locale',
              child: Text('debug_toggle_language'.tr()),
            ),
          ],
        ),
      ],
    );
  }
}
