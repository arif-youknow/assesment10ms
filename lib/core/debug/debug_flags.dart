import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_flags.g.dart';

class DebugFlagsState {
  const DebugFlagsState({this.failNextLoad = false, this.failNextSave = false});

  final bool failNextLoad;
  final bool failNextSave;

  DebugFlagsState copyWith({bool? failNextLoad, bool? failNextSave}) =>
      DebugFlagsState(
        failNextLoad: failNextLoad ?? this.failNextLoad,
        failNextSave: failNextSave ?? this.failNextSave,
      );
}

/// Debug switch: makes the next load or save fail once, then resets itself.
@Riverpod(keepAlive: true)
class DebugFlags extends _$DebugFlags {
  @override
  DebugFlagsState build() => const DebugFlagsState();

  void setFailLoad(bool value) => state = state.copyWith(failNextLoad: value);
  void setFailSave(bool value) => state = state.copyWith(failNextSave: value);

  bool takeLoadFailure() {
    final fail = state.failNextLoad;
    if (fail) setFailLoad(false);
    return fail;
  }

  bool takeSaveFailure() {
    final fail = state.failNextSave;
    if (fail) setFailSave(false);
    return fail;
  }
}
