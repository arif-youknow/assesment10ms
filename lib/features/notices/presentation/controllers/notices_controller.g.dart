// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notices_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(FailedSaveEvents)
final failedSaveEventsProvider = FailedSaveEventsProvider._();

final class FailedSaveEventsProvider
    extends $NotifierProvider<FailedSaveEvents, FailedSave?> {
  FailedSaveEventsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'failedSaveEventsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$failedSaveEventsHash();

  @$internal
  @override
  FailedSaveEvents create() => FailedSaveEvents();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(FailedSave? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<FailedSave?>(value),
    );
  }
}

String _$failedSaveEventsHash() => r'0a3b4e262f4f733833b03cc45dc050d232c4ed8e';

abstract class _$FailedSaveEvents extends $Notifier<FailedSave?> {
  FailedSave? build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<FailedSave?, FailedSave?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<FailedSave?, FailedSave?>,
              FailedSave?,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(NoticesController)
final noticesControllerProvider = NoticesControllerProvider._();

final class NoticesControllerProvider
    extends $AsyncNotifierProvider<NoticesController, List<Notice>> {
  NoticesControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'noticesControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$noticesControllerHash();

  @$internal
  @override
  NoticesController create() => NoticesController();
}

String _$noticesControllerHash() => r'b7bc947977e007724b351bc9ec2d20b93dcab5d2';

abstract class _$NoticesController extends $AsyncNotifier<List<Notice>> {
  FutureOr<List<Notice>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<List<Notice>>, List<Notice>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Notice>>, List<Notice>>,
              AsyncValue<List<Notice>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
