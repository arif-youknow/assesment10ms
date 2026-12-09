import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../domain/notice.dart';

/// One notice. Unread = tinted card, thick border, bold title and a "New" label
/// (so it never relies on colour alone). Read = faded. Expanded = full text.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.expanded,
    required this.onTap,
  });

  final Notice notice;
  final bool expanded;
  final VoidCallback onTap;

  static IconData _iconFor(NoticeCategory c) => switch (c) {
        NoticeCategory.exams => Icons.campaign_outlined,
        NoticeCategory.classes => Icons.videocam_outlined,
        NoticeCategory.general => Icons.description_outlined,
      };

  String _timeLabel() {
    if (notice.daysAgo == 0) return notice.publishedAt.substring(0, 5);
    if (notice.daysAgo == 1) return 'yesterday'.tr();
    return 'daysAgo'.tr(args: ['${notice.daysAgo}']);
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final lang = context.locale.languageCode;
    final unread = !notice.isRead;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: unread || expanded ? 1 : 0.6,
      child: Card(
        elevation: 0,
        margin: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        color: unread ? scheme.primaryContainer : scheme.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radius),
          side: BorderSide(
            color: unread ? scheme.primary : scheme.outlineVariant,
            width: unread ? 1.5 : 1,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: scheme.primaryContainer,
                      borderRadius: BorderRadius.circular(AppSpacing.md),
                    ),
                    child: Icon(_iconFor(notice.category), color: scheme.primary),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          notice.title(lang),
                          style: text.titleSmall?.copyWith(
                            fontWeight: unread ? FontWeight.w800 : FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          '${_timeLabel()} · ${'category.${notice.category.name}'.tr()}',
                          style: text.bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
                        ),
                        if (expanded) ...[
                          const SizedBox(height: AppSpacing.sm),
                          Text(notice.body(lang), style: text.bodyMedium),
                        ],
                      ],
                    ),
                  ),
                  if (unread) ...[
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'new'.tr(),
                      style: text.labelLarge?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
