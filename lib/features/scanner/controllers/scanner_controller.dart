import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'scanner_controller.g.dart';

@riverpod
class ScannerController extends _$ScannerController {
  @override
  FutureOr<ScannerState> build() async {
    return const ScannerState.idle();
  }

  Future<void> startSanning() async {
    state = const AsyncLoading();
    // Simulate camera initialization and scanning
    await Future.delayed(const Duration(seconds: 1));
    state = const AsyncData(ScannerState.scanning());
  }

  Future<void> captureImage() async {
    state = const AsyncLoading();
    // Simulate image capture and initial AI deconstruction
    await Future.delayed(const Duration(seconds: 2));
    state = const AsyncData(ScannerState.analyzing());
  }
}

enum ScannerStatus { idle, scanning, analyzing, completed }

class ScannerState {
  final ScannerStatus status;

  const ScannerState._(this.status);
  const ScannerState.idle() : this._(ScannerStatus.idle);
  const ScannerState.scanning() : this._(ScannerStatus.scanning);
  const ScannerState.analyzing() : this._(ScannerStatus.analyzing);
  const ScannerState.completed() : this._(ScannerStatus.completed);
}
