import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import '../../../../core/theme/app_spacing.dart';
import '../controllers/selected_filter.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final NoticeFilter selected;
  final ValueChanged<NoticeFilter> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.sm,
        AppSpacing.lg,
        AppSpacing.md,
      ),
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final filter in NoticeFilter.values)
            ChoiceChip(
              label: Text('filter.${filter.name}'.tr()),
              selected: filter == selected,
              showCheckmark: false,
              selectedColor: scheme.primary,
              labelStyle: TextStyle(
                color: filter == selected
                    ? scheme.onPrimary
                    : scheme.onSurface,
              ),
              onSelected: (_) => onSelected(filter),
            ),
        ],
      ),
    );
  }
}
