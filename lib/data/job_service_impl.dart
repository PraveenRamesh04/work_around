import 'package:sembast/sembast.dart';
import 'package:sembast/sembast.dart' as sembast;

import '../core/api/api_client.dart';
import '../core/exceptions/exceptions.dart';
import '../core/services/job_service.dart';
import '../env/environment.dart';
import '../model/job.dart';
import 'sembast_db.dart';

class JobServiceImpl extends ApiClient implements JobService {
  JobServiceImpl(this._env);

  final Environment _env;
  Database? _db;

  static final _store = sembast.stringMapStoreFactory.store('jobs');

  // ── AppService ────────────────────────────────────────────────────────────

  @override
  Future<void> init() async {
    _db = await openJobsDatabase();
  }

  @override
  Future<void> dispose() async {
    await _db?.close();
    _db = null;
  }

  // ── ApiClient (stub overrides — RapidAPI uses header-level auth) ──────────

  @override
  void setAuthHandlers({
    Future<void> Function()? onLogout,
    Future<void> Function()? onRefresh,
  }) {}

  @override
  void setAuthorizationKey(String? key) {}

  @override
  void setTenantCompanyID({
    required String tid,
    required String cid,
  }) {}

  @override
  Map<String, String> get defaultHeaders => <String, String>{
        'x-rapidapi-key': _env.rapidApiKey,
        'x-rapidapi-host': _env.rapidApiHost,
        'Content-Type': 'application/json',
      };

  // ── JobService ────────────────────────────────────────────────────────────

  @override
  Future<List<Job>> fetchJobs({
    required double lat,
    required double lng,
    required double radiusKm,
    String? keyword,
  }) async {
    // When radiusKm is unbounded (fallback mode), drop "near me" so the API
    // performs a global keyword search instead of a location-anchored one.
    // With "near me" and no resolvable device location the API returns data:[].
    final bool isFallback = radiusKm >= 9999;
    final String kw = keyword?.isNotEmpty == true ? keyword! : 'jobs';
    final String queryStr = isFallback ? kw : '$kw near me';
    final String query = Uri.encodeComponent(queryStr);

    final Uri url = Uri.parse(
      'https://${_env.rapidApiHost}/search'
      '?query=$query'
      '&page=1'
      '&num_pages=2'
      '&date_posted=all',
    );

    final response = await get(url);

    if (response.statusCode == 429) {
      throw JobFetchException('API quota exceeded. Showing cached results.');
    }

    if (response.hasError) {
      throw JobFetchException(
        'Failed to fetch jobs (HTTP ${response.statusCode}).',
      );
    }

    final Map<String, dynamic>? body = response.jsonMap;
    final List<dynamic> data = (body?['data'] as List<dynamic>?) ?? <dynamic>[];

    final List<Job> allJobs = data
        .whereType<Map<String, dynamic>>()
        .map(
          (json) => Job.fromRapidApiJson(
            json,
            userLat: lat,
            userLng: lng,
          ),
        )
        .where((job) => job.id.isNotEmpty)
        // Local radius filter — skipped in fallback mode (radiusKm >= 9999).
        .where((job) {
      if (isFallback) return true;
      final d = job.distanceKm;
      return d == null || d <= radiusKm;
    }).toList()
      ..sort((a, b) => (a.distanceKm ?? double.maxFinite)
          .compareTo(b.distanceKm ?? double.maxFinite));

    // Only overwrite the cache when we actually received results, so a
    // transient empty API response doesn't wipe valid cached data.
    if (allJobs.isNotEmpty) {
      await cacheJobs(allJobs);
    }
    return allJobs;
  }

  @override
  Future<List<Job>> getCachedJobs() async {
    final db = _db;
    if (db == null) return <Job>[];

    final List<RecordSnapshot<String, Map<String, Object?>>> snapshots =
        await _store.find(db);

    return snapshots
        .map((s) => Job.fromJson(Map<String, dynamic>.from(s.value)))
        .whereType<Job>()
        .toList();
  }

  @override
  Future<void> cacheJobs(List<Job> jobs) async {
    final db = _db;
    if (db == null) return;

    await db.transaction((txn) async {
      // Clear existing cache before writing fresh results.
      await _store.delete(txn);
      for (final job in jobs) {
        final Map<String, dynamic>? json = job.toJson();
        if (json != null) {
          await _store.record(job.id).put(
                txn,
                Map<String, Object?>.from(json),
              );
        }
      }
    });
  }
}
