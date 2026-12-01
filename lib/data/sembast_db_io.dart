import 'package:path_provider/path_provider.dart';
import 'package:sembast/sembast_io.dart';

/// Opens (or creates) the sembast database on native platforms.
/// The file is stored at `<app documents dir>/jobs_cache.db`.
Future<Database> openJobsDatabase() async {
  final dir = await getApplicationDocumentsDirectory();
  final dbPath = '${dir.path}/jobs_cache.db';
  return databaseFactoryIo.openDatabase(dbPath);
}
