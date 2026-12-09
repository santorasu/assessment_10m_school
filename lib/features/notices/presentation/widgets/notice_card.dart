import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/localization/locale_keys.dart';
import '../../domain/entities/notice.dart';

String categoryLabelKey(NoticeCategory category) => switch (category) {
  NoticeCategory.classes => LocaleKeys.categoryClasses,
  NoticeCategory.exams => LocaleKeys.categoryExams,
  NoticeCategory.general => LocaleKeys.categoryGeneral,
  NoticeCategory.events => LocaleKeys.categoryEvents,
  NoticeCategory.results => LocaleKeys.categoryResults,
};

IconData categoryIcon(NoticeCategory category) => switch (category) {
  NoticeCategory.classes => Icons.school_outlined,
  NoticeCategory.exams => Icons.assignment_outlined,
  NoticeCategory.general => Icons.campaign_outlined,
  NoticeCategory.events => Icons.event_outlined,
  NoticeCategory.results => Icons.emoji_events_outlined,
};

class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.pending,
    required this.onTap,
    required this.onSwipeToggleRead,
  });

  final Notice notice;
  final bool expanded;
  final bool pending;
  final VoidCallback onTap;

  /// Returns true when the swipe action was accepted (item stays in list).
  final Future<bool> Function() onSwipeToggleRead;

  String _timeLabel(BuildContext context) {
    final parts = notice.publishedAt.split(':');
    if (parts.length < 2) return notice.publishedAt;
    final time = TimeOfDay(
      hour: int.tryParse(parts[0]) ?? 0,
      minute: int.tryParse(parts[1]) ?? 0,
    );
    return '${LocaleKeys.today.tr()} · ${time.format(context)}';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    final scheme = theme.colorScheme;
    final language = context.locale.languageCode;
    final unread = !notice.isRead;

    final card = Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(spacing.cardRadius),
      child: InkWell(
        borderRadius: BorderRadius.circular(spacing.cardRadius),
        onTap: pending ? null : onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            border: Border.all(
              color: unread ? scheme.primary : scheme.outlineVariant,
              width: unread ? 1.4 : 1,
            ),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(spacing.cardRadius),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Unread accent bar: shape + badge + weight, not colour alone.
                  Container(
                    width: 6.w,
                    decoration: BoxDecoration(
                      color: unread ? scheme.primary : Colors.transparent,
                      borderRadius: BorderRadius.horizontal(
                        left: Radius.circular(spacing.cardRadius),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.all(spacing.lg),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                categoryIcon(notice.category),
                                size: 18.sp,
                                color: scheme.primary,
                              ),
                              SizedBox(width: spacing.sm),
                              Expanded(
                                child: Text(
                                  categoryLabelKey(notice.category).tr(),
                                  style: theme.textTheme.labelMedium?.copyWith(
                                    color: scheme.primary,
                                  ),
                                ),
                              ),
                              if (unread)
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: spacing.sm,
                                    vertical: 2.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: scheme.error,
                                    borderRadius: BorderRadius.circular(999.r),
                                  ),
                                  child: Text(
                                    LocaleKeys.newBadge.tr(),
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 10.sp,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                )
                              else
                                Icon(
                                  Icons.done_all,
                                  size: 18.sp,
                                  color: scheme.onSurface.withValues(
                                    alpha: 0.45,
                                  ),
                                ),
                            ],
                          ),
                          SizedBox(height: spacing.sm),
                          Text(
                            notice.title(language),
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: unread
                                  ? FontWeight.w800
                                  : FontWeight.w500,
                              color: scheme.onSurface.withValues(
                                alpha: unread ? 1 : 0.62,
                              ),
                            ),
                          ),
                          SizedBox(height: spacing.xs),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 260),
                            curve: Curves.easeInOut,
                            alignment: Alignment.topCenter,
                            child: Text(
                              notice.body(language),
                              maxLines: expanded ? null : 2,
                              overflow: expanded
                                  ? TextOverflow.visible
                                  : TextOverflow.ellipsis,
                              style: theme.textTheme.bodyMedium?.copyWith(
                                color: scheme.onSurface.withValues(
                                  alpha: unread ? 0.88 : 0.58,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: spacing.md),
                          Row(
                            children: [
                              Icon(
                                Icons.schedule,
                                size: 15.sp,
                                color: scheme.onSurface.withValues(alpha: 0.55),
                              ),
                              SizedBox(width: spacing.xs),
                              Text(
                                _timeLabel(context),
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: scheme.onSurface.withValues(
                                    alpha: 0.6,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              if (pending)
                                SizedBox(
                                  width: 16.w,
                                  height: 16.w,
                                  child: const CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                )
                              else
                                Icon(
                                  expanded
                                      ? Icons.expand_less
                                      : Icons.expand_more,
                                  color: scheme.primary,
                                ),
                            ],
                          ),
                          if (expanded && notice.attachmentUrl != null) ...[
                            SizedBox(height: spacing.md),
                            ActionChip(
                              avatar: const Icon(Icons.attach_file, size: 16),
                              label: Text(LocaleKeys.attachment.tr()),
                              tooltip: LocaleKeys.openAttachment.tr(),
                              onPressed: () => launchUrl(
                                Uri.parse(notice.attachmentUrl!),
                                mode: LaunchMode.externalApplication,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );

    return Dismissible(
      key: ValueKey('notice-${notice.id}'),
      direction: DismissDirection.horizontal,
      confirmDismiss: (_) async {
        await onSwipeToggleRead();
        return false; // Item stays; only its read flag flips.
      },
      background: _swipeBackground(
        context,
        alignment: Alignment.centerLeft,
        icon: unread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        label: (unread ? LocaleKeys.swipeRead : LocaleKeys.swipeUnread).tr(),
      ),
      secondaryBackground: _swipeBackground(
        context,
        alignment: Alignment.centerRight,
        icon: unread
            ? Icons.mark_email_read_outlined
            : Icons.mark_email_unread_outlined,
        label: (unread ? LocaleKeys.swipeRead : LocaleKeys.swipeUnread).tr(),
      ),
      child: card,
    );
  }

  Widget _swipeBackground(
    BuildContext context, {
    required Alignment alignment,
    required IconData icon,
    required String label,
  }) {
    final theme = Theme.of(context);
    return Container(
      alignment: alignment,
      padding: EdgeInsets.symmetric(horizontal: theme.spacing.lg),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(theme.spacing.cardRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: theme.colorScheme.primary),
          SizedBox(width: theme.spacing.sm),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}
