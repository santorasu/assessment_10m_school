import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../domain/entities/notice.dart';
import '../providers/notices_notifier.dart';
import '../providers/notices_state.dart';
import '../widgets/notice_card.dart';
import '../widgets/notice_states.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncState = ref.watch(noticesProvider);
    final theme = Theme.of(context);
    final spacing = theme.spacing;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text(LocaleKeys.appTitle.tr()),
            SizedBox(width: spacing.sm),
            asyncState.maybeWhen(
              data: (state) => state.unreadCount == 0
                  ? const SizedBox.shrink()
                  : Badge(
                      label: Text('${state.unreadCount}'),
                      backgroundColor: theme.colorScheme.error,
                    ),
              orElse: () => const SizedBox.shrink(),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: LocaleKeys.markAllRead.tr(),
            icon: const Icon(Icons.done_all),
            onPressed: () => _markAllRead(context, ref),
          ),
          IconButton(
            tooltip: LocaleKeys.debugTitle.tr(),
            icon: const Icon(Icons.tune),
            onPressed: () => _showSettings(context, ref),
          ),
        ],
      ),
      body: asyncState.when(
        loading: () => const NoticeSkeletonList(),
        error: (_, _) =>
            NoticeErrorView(onRetry: () => ref.invalidate(noticesProvider)),
        data: (state) => Column(
          children: [
            _FilterBar(state: state),
            Expanded(
              child: state.visibleNotices.isEmpty
                  ? NoticeEmptyView(
                      allCaughtUp:
                          state.filter == NoticeFilter.unread &&
                          state.notices.isNotEmpty,
                      onRefresh: () =>
                          ref.read(noticesProvider.notifier).refresh(),
                    )
                  : RefreshIndicator(
                      onRefresh: () =>
                          ref.read(noticesProvider.notifier).refresh(),
                      child: ListView.separated(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.fromLTRB(
                          spacing.pagePadding,
                          spacing.sm,
                          spacing.pagePadding,
                          spacing.xl,
                        ),
                        itemCount: state.visibleNotices.length,
                        separatorBuilder: (_, _) =>
                            SizedBox(height: spacing.md),
                        itemBuilder: (context, index) {
                          final notice = state.visibleNotices[index];
                          return NoticeCard(
                            notice: notice,
                            expanded: state.expandedId == notice.id,
                            pending: state.pendingIds.contains(notice.id),
                            onTap: () => _toggleExpanded(context, ref, notice),
                            onSwipeToggleRead: () =>
                                _swipeToggle(context, ref, notice),
                          );
                        },
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _toggleExpanded(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final result = await ref
        .read(noticesProvider.notifier)
        .toggleExpanded(notice);
    if (!context.mounted || result != SaveResult.failed) return;
    _showSaveFailed(
      context,
      messageKey: LocaleKeys.saveFailed,
      onRetry: () async {
        final retry = await ref
            .read(noticesProvider.notifier)
            .setRead(notice.id, true);
        if (context.mounted && retry == SaveResult.failed) {
          _showSaveFailed(
            context,
            messageKey: LocaleKeys.saveFailed,
            onRetry: () =>
                ref.read(noticesProvider.notifier).setRead(notice.id, true),
          );
        }
      },
    );
  }

  Future<bool> _swipeToggle(
    BuildContext context,
    WidgetRef ref,
    Notice notice,
  ) async {
    final target = !notice.isRead;
    final result = await ref
        .read(noticesProvider.notifier)
        .setRead(notice.id, target);
    if (!context.mounted) return true;
    if (result == SaveResult.failed) {
      _showSaveFailed(
        context,
        messageKey: target ? LocaleKeys.saveFailed : LocaleKeys.saveFailedRead,
        onRetry: () =>
            ref.read(noticesProvider.notifier).setRead(notice.id, target),
      );
    } else if (result == SaveResult.success) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              (target ? LocaleKeys.markedRead : LocaleKeys.markedUnread).tr(),
            ),
            action: SnackBarAction(
              label: LocaleKeys.undo.tr(),
              onPressed: () => ref
                  .read(noticesProvider.notifier)
                  .setRead(notice.id, !target),
            ),
          ),
        );
    }
    return true;
  }

  Future<void> _markAllRead(BuildContext context, WidgetRef ref) async {
    final result = await ref.read(noticesProvider.notifier).markAllRead();
    if (!context.mounted || result != SaveResult.failed) return;
    _showSaveFailed(
      context,
      messageKey: LocaleKeys.markAllFailed,
      onRetry: () => _markAllRead(context, ref),
    );
  }

  void _showSaveFailed(
    BuildContext context, {
    required String messageKey,
    required VoidCallback onRetry,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(messageKey.tr()),
          action: SnackBarAction(
            label: LocaleKeys.retry.tr(),
            onPressed: onRetry,
          ),
        ),
      );
  }

  void _showSettings(BuildContext context, WidgetRef ref) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (sheetContext) => _SettingsSheet(parentContext: context),
    );
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar({required this.state});
  final NoticesState state;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final notifier = ref.read(noticesProvider.notifier);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.pagePadding,
        spacing.sm,
        spacing.pagePadding,
        spacing.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              ChoiceChip(
                label: Text(
                  LocaleKeys.all.tr(),
                  style: TextStyle(
                    color: state.filter == NoticeFilter.all
                        ? Colors.white
                        : theme.colorScheme.onSurface,
                  ),
                ),
                selected: state.filter == NoticeFilter.all,
                onSelected: (_) => notifier.setFilter(NoticeFilter.all),
              ),
              SizedBox(width: spacing.sm),
              ChoiceChip(
                label: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      LocaleKeys.unread.tr(),
                      style: TextStyle(
                        color: state.filter == NoticeFilter.unread
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    if (state.unreadCount > 0) ...[
                      SizedBox(width: spacing.sm),
                      Badge(
                        label: Text('${state.unreadCount}'),
                        backgroundColor: theme.colorScheme.error,
                      ),
                    ],
                  ],
                ),
                selected: state.filter == NoticeFilter.unread,
                onSelected: (_) => notifier.setFilter(NoticeFilter.unread),
              ),
              const Spacer(),
              Text(
                LocaleKeys.unreadCount.tr(args: ['${state.unreadCount}']),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          SizedBox(height: spacing.sm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ChoiceChip(
                  label: Text(
                    LocaleKeys.categoryAll.tr(),
                    style: TextStyle(
                      color: state.category == null
                          ? Colors.white
                          : theme.colorScheme.onSurface,
                    ),
                  ),
                  selected: state.category == null,
                  onSelected: (_) => notifier.setCategory(null),
                ),
                for (final category in NoticeCategory.values) ...[
                  SizedBox(width: spacing.sm),
                  ChoiceChip(
                    avatar: Icon(categoryIcon(category), size: 16.sp),
                    label: Text(
                      categoryLabelKey(category).tr(),
                      style: TextStyle(
                        color: state.category == category
                            ? Colors.white
                            : theme.colorScheme.onSurface,
                      ),
                    ),
                    selected: state.category == category,
                    onSelected: (_) => notifier.setCategory(category),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSheet extends ConsumerStatefulWidget {
  const _SettingsSheet({required this.parentContext});
  final BuildContext parentContext;

  @override
  ConsumerState<_SettingsSheet> createState() => _SettingsSheetState();
}

class _SettingsSheetState extends ConsumerState<_SettingsSheet> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final flags = ref.watch(debugFlagsProvider);
    final themeMode = ref.watch(themeModeProvider);
    final isBn = context.locale.languageCode == 'bn';
    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(theme.spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              LocaleKeys.debugTitle.tr(),
              style: theme.textTheme.titleMedium,
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.failNextLoad.tr()),
              subtitle: Text(LocaleKeys.failNextLoadBody.tr()),
              value: flags.failNextLoad,
              onChanged: (value) => setState(() => flags.failNextLoad = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.failNextSave.tr()),
              subtitle: Text(LocaleKeys.failNextSaveBody.tr()),
              value: flags.failNextSave,
              onChanged: (value) => setState(() => flags.failNextSave = value),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(LocaleKeys.emptyResponse.tr()),
              subtitle: Text(LocaleKeys.emptyResponseBody.tr()),
              value: flags.emptyResponse,
              onChanged: (value) => setState(() => flags.emptyResponse = value),
            ),
            const Divider(),
            SizedBox(
              width: double.infinity,
              child: Wrap(
                alignment: WrapAlignment.spaceBetween,
                crossAxisAlignment: WrapCrossAlignment.center,
                spacing: theme.spacing.md,
                runSpacing: theme.spacing.sm,
                children: [
                  Text(LocaleKeys.language.tr()),
                  SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(value: false, label: Text('EN')),
                      ButtonSegment(value: true, label: Text('বাংলা')),
                    ],
                    selected: {isBn},
                    onSelectionChanged: (selection) {
                      context.setLocale(
                        selection.first
                            ? const Locale('bn')
                            : const Locale('en'),
                      );
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),
            SizedBox(height: theme.spacing.md),
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(LocaleKeys.theme.tr()),
                SizedBox(height: theme.spacing.sm),
                SegmentedButton<ThemeMode>(
                  segments: [
                    ButtonSegment(
                      value: ThemeMode.system,
                      label: Text(LocaleKeys.system.tr()),
                    ),
                    ButtonSegment(
                      value: ThemeMode.light,
                      label: Text(LocaleKeys.light.tr()),
                    ),
                    ButtonSegment(
                      value: ThemeMode.dark,
                      label: Text(LocaleKeys.dark.tr()),
                    ),
                  ],
                  selected: {themeMode},
                  onSelectionChanged: (selection) =>
                      ref.read(themeModeProvider.notifier).set(selection.first),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
