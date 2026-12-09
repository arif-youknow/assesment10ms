
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/notice.dart';
import '../controllers/notices_controller.dart';
import '../controllers/selected_filter.dart';
import '../widgets/filter_bar.dart';
import '../widgets/notice_card.dart';
import '../widgets/skeleton_list.dart';
import '../widgets/state_message.dart';

class NoticesScreen extends ConsumerStatefulWidget {
  const NoticesScreen({super.key});

  @override
  ConsumerState<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends ConsumerState<NoticesScreen> {
  String? _expandedId;

  void _onTap(Notice notice) {
    setState(() {
      _expandedId = _expandedId == notice.id ? null : notice.id;
    });

    if (!notice.isRead) {
      ref
          .read(noticesControllerProvider.notifier)
          .markRead(notice.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final lang = context.locale.languageCode;
    final controller = ref.read(noticesControllerProvider.notifier);

    ref.listen<FailedSave?>(
      failedSaveEventsProvider,
      (_, failed) {
        if (failed == null) return;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text('saveFailed'.tr()),
              action: SnackBarAction(
                label: 'retry'.tr(),
                onPressed: () => controller.retrySave(failed),
              ),
            ),
          );
      },
    );

    final async = ref.watch(noticesControllerProvider);

    // Riverpod 3: use value instead of valueOrNull.
    final List<Notice>? notices =
        async.hasError ? null : async.value;

    final unreadCount =
        notices?.where((n) => !n.isRead).length ?? 0;

    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Text('notices'.tr()),
            if (unreadCount > 0) ...[
              const SizedBox(width: AppSpacing.sm),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                decoration: BoxDecoration(
                  color: scheme.primary,
                  borderRadius: BorderRadius.circular(AppSpacing.lg),
                ),
                child: Text(
                  '$unreadCount',
                  style: TextStyle(
                    color: scheme.onPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (notices != null)
            TextButton(
              onPressed:
                  unreadCount > 0 ? controller.markAllRead : null,
              child: Text('markAllRead'.tr()),
            ),
          IconButton(
            tooltip: 'switchLanguage'.tr(),
            icon: const Icon(Icons.translate),
            onPressed: () {
              context.setLocale(
                Locale(lang == 'en' ? 'bn' : 'en'),
              );
            },
          ),
        ],
      ),
      body: SafeArea(
        child: async.when(
          skipLoadingOnReload: true,
          loading: () => const SkeletonList(),
          error: (_, _) => StateMessage(
            icon: Icons.warning_amber_rounded,
            isError: true,
            title: 'error.title'.tr(),
            body: 'error.body'.tr(),
            onRetry: controller.reload,
          ),
          data: _buildContent,
        ),
      ),
    );
  }

  Widget _buildContent(List<Notice> all) {
    final filter = ref.watch(selectedFilterProvider);
    final controller = ref.read(noticesControllerProvider.notifier);

    // Keep the expanded notice visible even if it leaves the filter.
    final visible = [
      for (final notice in all)
        if (filter.matches(notice) || notice.id == _expandedId)
          notice,
    ];

    return Column(
      children: [
        if (all.isNotEmpty)
          FilterBar(
            selected: filter,
            onSelected:
                ref.read(selectedFilterProvider.notifier).select,
          ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: controller.refresh,
            child: visible.isEmpty
                ? CustomScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      SliverFillRemaining(
                        hasScrollBody: false,
                        child: _emptyView(all.isEmpty, filter),
                      ),
                    ],
                  )
                : ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.xl,
                    ),
                    itemCount: visible.length,
                    itemBuilder: (_, i) {
                      final notice = visible[i];

                      return NoticeCard(
                        key: ValueKey(notice.id),
                        notice: notice,
                        expanded: notice.id == _expandedId,
                        onTap: () => _onTap(notice),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  Widget _emptyView(
    bool noNoticesAtAll,
    NoticeFilter filter,
  ) {
    if (noNoticesAtAll) {
      return StateMessage(
        icon: Icons.campaign_outlined,
        title: 'empty.title'.tr(),
        body: 'empty.body'.tr(),
      );
    }

    if (filter == NoticeFilter.unread) {
      return StateMessage(
        icon: Icons.check_circle_outline,
        title: 'caughtUp.title'.tr(),
        body: 'caughtUp.body'.tr(),
      );
    }

    return StateMessage(
      icon: Icons.inbox_outlined,
      title: 'noMatch.title'.tr(),
      body: 'noMatch.body'.tr(),
    );
  }
}
