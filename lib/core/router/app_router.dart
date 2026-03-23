import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../features/dashboard/views/dashboard_view.dart';
import '../../features/scanner/views/scanner_view.dart';
import '../../features/analysis/views/analysis_view.dart';
// Note: Placeholder for other views

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardView(),
      ),
      GoRoute(
        path: '/scanner',
        builder: (context, state) => const ScannerView(),
      ),
      GoRoute(
        path: '/analysis',
        builder: (context, state) => const AnalysisView(),
      ),
      // TODO: Add Scanner, Analysis, Analytics routes
    ],
  );
}
