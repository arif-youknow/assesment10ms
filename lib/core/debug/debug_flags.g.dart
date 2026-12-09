// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_flags.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Debug switch: makes the next load or save fail once, then resets itself.

@ProviderFor(DebugFlags)
final debugFlagsProvider = DebugFlagsProvider._();

/// Debug switch: makes the next load or save fail once, then resets itself.
final class DebugFlagsProvider
    extends $NotifierProvider<DebugFlags, DebugFlagsState> {
  /// Debug switch: makes the next load or save fail once, then resets itself.
  DebugFlagsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'debugFlagsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$debugFlagsHash();

  @$internal
  @override
  DebugFlags create() => DebugFlags();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DebugFlagsState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DebugFlagsState>(value),
    );
  }
}

String _$debugFlagsHash() => r'8e2113c3623f1ec6542f7b62fedb7305c1114e96';

/// Debug switch: makes the next load or save fail once, then resets itself.

abstract class _$DebugFlags extends $Notifier<DebugFlagsState> {
  DebugFlagsState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DebugFlagsState, DebugFlagsState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DebugFlagsState, DebugFlagsState>,
              DebugFlagsState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
