import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_flags.dart';

/// Debug-only switch: make the next load or save fail once.
class DebugMenu extends ConsumerWidget {
  const DebugMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final flags = ref.watch(debugFlagsProvider);
    final notifier = ref.read(debugFlagsProvider.notifier);
    return PopupMenuButton<int>(
      icon: const Icon(Icons.bug_report_outlined),
      onSelected: (v) => v == 0
          ? notifier.setFailLoad(!flags.failNextLoad)
          : notifier.setFailSave(!flags.failNextSave),
      itemBuilder: (_) => [
        CheckedPopupMenuItem(
          value: 0,
          checked: flags.failNextLoad,
          child: Text('debug.failLoad'.tr()),
        ),
        CheckedPopupMenuItem(
          value: 1,
          checked: flags.failNextSave,
          child: Text('debug.failSave'.tr()),
        ),
      ],
    );
  }
}
