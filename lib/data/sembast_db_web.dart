import 'package:sembast_web/sembast_web.dart';

/// Opens (or creates) the sembast database on Flutter Web.
/// Data is persisted in IndexedDB under the key `jobs_cache`.
Future<Database> openJobsDatabase() async {
  return databaseFactoryWeb.openDatabase('jobs_cache');
}
