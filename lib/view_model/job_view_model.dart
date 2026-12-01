import 'package:flutter_state_notifier/flutter_state_notifier.dart';

import '../core/exceptions/exceptions.dart';
import '../core/view_model/view_model.dart';
import '../data/repository.dart';
import '../model/job.dart';
import '../model/job_search_filter.dart';
import '../model/job_state.dart';
import '../provider/app_state_notifier.dart';
import '../ui.dart';

/// Provides [JobViewModel] and [JobState] to the widget sub-tree.
/// Wrap this around any screen that needs job feature state.
class JobProvider extends StatelessWidget {
  const JobProvider({super.key, required this.repo, required this.child});

  final AppRepository repo;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return StateNotifierProvider<JobViewModel, JobState>(
      create: (_) => JobViewModel(repo),
      child: child,
    );
  }
}

class JobViewModel extends AppStateNotifier<JobState>
    implements AppBaseViewModel {
  JobViewModel(this._repo) : super(JobState());

  final AppRepository _repo;

  /// Transient loading flag.
  final ValueNotifier<bool> isLoading = ValueNotifier(false);

  /// Last error message, or null when clear.
  final ValueNotifier<String?> lastError = ValueNotifier(null);

  /// True when the displayed results are outside the requested radius
  /// (fallback broadened search).
  final ValueNotifier<bool> isFallbackResult = ValueNotifier(false);

  /// Human-readable label of the manually entered location, or null when
  /// using the device GPS.
  final ValueNotifier<String?> manualLocationLabel = ValueNotifier(null);

  /// Tracks whether a geocoding lookup is in progress.
  final ValueNotifier<bool> isGeocodingLocation = ValueNotifier(false);

  // ── Lifecycle ─────────────────────────────────────────────────────────────

  @override
  Future<void> init() async {
    await loadLocation();
    await searchJobs();
  }

  @override
  void dispose() {
    isLoading.dispose();
    lastError.dispose();
    isFallbackResult.dispose();
    manualLocationLabel.dispose();
    isGeocodingLocation.dispose();
    super.dispose();
  }

  // ── Location ──────────────────────────────────────────────────────────────

  /// Load position from device GPS.
  Future<void> loadLocation() async {
    try {
      final (lat: lat, lng: lng) =
          await _repo.locationService.getCurrentLocation();
      state = state.rebuild(
        (b) => b
          ..userLat = lat
          ..userLng = lng
          ..locationPermissionDenied = false,
      );
    } on LocationPermissionDeniedException {
      state = state.rebuild((b) => b.locationPermissionDenied = true);
    } catch (_) {
      // Non-permission errors (GPS timeout) silently swallowed.
    }
  }

  /// Geocodes [query] via Nominatim and updates the active location.
  /// Returns `true` if geocoding succeeded, `false` otherwise.
  Future<bool> setManualLocation(String query) async {
    if (query.trim().isEmpty) return false;
    isGeocodingLocation.value = true;
    try {
      final result = await _repo.geocodingService.search(query);
      if (result == null) return false;
      manualLocationLabel.value = result.label;
      state = state.rebuild(
        (b) => b
          ..userLat = result.lat
          ..userLng = result.lng
          ..locationPermissionDenied = false,
      );
      await searchJobs();
      return true;
    } finally {
      isGeocodingLocation.value = false;
    }
  }

  /// Clears the manual location and reverts to GPS.
  Future<void> clearManualLocation() async {
    manualLocationLabel.value = null;
    await loadLocation();
    await searchJobs();
  }

  // ── Job search ────────────────────────────────────────────────────────────

  Future<void> searchJobs({String? keyword, double? radiusKm}) async {
    isLoading.value = true;
    lastError.value = null;
    isFallbackResult.value = false;

    final double lat = state.userLat ?? 13.0827;
    final double lng = state.userLng ?? 80.2707;
    final double radius = radiusKm ?? state.filter?.radiusKm ?? 10.0;
    final String? kw = keyword ?? state.filter?.keyword;

    try {
      final List<Job> jobs = await _repo.jobService.fetchJobs(
        lat: lat,
        lng: lng,
        radiusKm: radius,
        keyword: kw,
      );

      if (jobs.isEmpty) {
        // No jobs in radius — broaden and flag as fallback.
        final List<Job> broader = await _repo.jobService.fetchJobs(
          lat: lat,
          lng: lng,
          radiusKm: 9999,
          keyword: kw,
        );
        isFallbackResult.value = broader.isNotEmpty;
        state = state.rebuild((b) => b.jobs..replace(broader));
      } else {
        state = state.rebuild((b) => b.jobs..replace(jobs));
      }
    } catch (e) {
      lastError.value = e.toString();
      final List<Job> cached = await _repo.jobService.getCachedJobs();
      if (cached.isNotEmpty) {
        state = state.rebuild((b) => b.jobs..replace(cached));
      }
    } finally {
      isLoading.value = false;
    }
  }

  // ── Selection ─────────────────────────────────────────────────────────────

  void selectJob(String id) {
    final Job? job = state.jobs
        .cast<Job?>()
        .firstWhere((j) => j?.id == id, orElse: () => null);
    state = state.rebuild((b) => b.selectedJob = job?.toBuilder());
  }

  // ── Filter ────────────────────────────────────────────────────────────────

  Future<void> updateFilter(JobSearchFilter filter) async {
    state = state.rebuild((b) => b.filter = filter.toBuilder());
    await searchJobs(
      keyword: filter.keyword,
      radiusKm: filter.radiusKm,
    );
  }

  // ── Error ─────────────────────────────────────────────────────────────────

  void clearError() => lastError.value = null;
}
