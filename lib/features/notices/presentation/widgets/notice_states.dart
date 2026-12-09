import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/theme/app_theme.dart';
import '../../../../core/localization/locale_keys.dart';

/// Skeleton placeholders shown during the 5-second mock load.
class NoticeSkeletonList extends StatefulWidget {
  const NoticeSkeletonList({super.key});

  @override
  State<NoticeSkeletonList> createState() => _NoticeSkeletonListState();
}

class _NoticeSkeletonListState extends State<NoticeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final spacing = theme.spacing;
    return Semantics(
      label: LocaleKeys.loading.tr(),
      child: ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.all(spacing.pagePadding),
        itemCount: 6,
        separatorBuilder: (_, _) => SizedBox(height: spacing.md),
        itemBuilder: (context, index) => AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            final alpha = 0.35 + (_controller.value * 0.35);
            final color = theme.colorScheme.outlineVariant.withValues(
              alpha: alpha,
            );
            Widget bar(double width, double height) => Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(6.r),
              ),
            );
            return Container(
              padding: EdgeInsets.all(spacing.lg),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(spacing.cardRadius),
                border: Border.all(color: theme.colorScheme.outlineVariant),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  bar(90.w, 12.h),
                  SizedBox(height: spacing.md),
                  bar(220.w, 16.h),
                  SizedBox(height: spacing.sm),
                  bar(double.infinity, 12.h),
                  SizedBox(height: spacing.sm),
                  bar(160.w, 12.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class NoticeEmptyView extends StatelessWidget {
  const NoticeEmptyView({
    super.key,
    required this.allCaughtUp,
    required this.onRefresh,
  });

  final bool allCaughtUp;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          SizedBox(height: 180.h),
          Icon(
            allCaughtUp ? Icons.celebration_outlined : Icons.inbox_outlined,
            size: 64.sp,
            color: theme.colorScheme.primary,
          ),
          SizedBox(height: theme.spacing.lg),
          Text(
            (allCaughtUp ? LocaleKeys.allCaughtUp : LocaleKeys.emptyTitle).tr(),
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall,
          ),
          SizedBox(height: theme.spacing.sm),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.w),
            child: Text(
              (allCaughtUp ? LocaleKeys.allCaughtUpBody : LocaleKeys.emptyBody)
                  .tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),
        ],
      ),
    );
  }
}

class NoticeErrorView extends StatelessWidget {
  const NoticeErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(theme.spacing.xl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_outlined,
              size: 64.sp,
              color: theme.colorScheme.error,
            ),
            SizedBox(height: theme.spacing.lg),
            Text(
              LocaleKeys.errorTitle.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.headlineSmall,
            ),
            SizedBox(height: theme.spacing.sm),
            Text(
              LocaleKeys.errorBody.tr(),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            SizedBox(height: theme.spacing.xl),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: Text(LocaleKeys.retry.tr()),
            ),
          ],
        ),
      ),
    );
  }
}
