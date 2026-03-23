// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scanner_controller.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(ScannerController)
final scannerControllerProvider = ScannerControllerProvider._();

final class ScannerControllerProvider
    extends $AsyncNotifierProvider<ScannerController, ScannerState> {
  ScannerControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'scannerControllerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$scannerControllerHash();

  @$internal
  @override
  ScannerController create() => ScannerController();
}

String _$scannerControllerHash() => r'203265ce6be02fce72c1617890f23f4c65a2f045';

abstract class _$ScannerController extends $AsyncNotifier<ScannerState> {
  FutureOr<ScannerState> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final ref = this.ref as $Ref<AsyncValue<ScannerState>, ScannerState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<ScannerState>, ScannerState>,
              AsyncValue<ScannerState>,
              Object?,
              Object?
            >;
    element.handleCreate(ref, build);
  }
}
