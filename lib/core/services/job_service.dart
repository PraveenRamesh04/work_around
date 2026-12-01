import '../../model/job.dart';
import 'app_service.dart';

abstract class JobService extends AppService {
  /// Fetch jobs near [lat]/[lng] within [radiusKm].
  /// Optionally filter by free-text [keyword].
  Future<List<Job>> fetchJobs({
    required double lat,
    required double lng,
    required double radiusKm,
    String? keyword,
  });

  /// Return the most recently cached jobs from local storage.
  Future<List<Job>> getCachedJobs();

  /// Persist [jobs] to local storage, replacing any previous cache.
  Future<void> cacheJobs(List<Job> jobs);
}
