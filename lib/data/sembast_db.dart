// Conditional export: selects the correct sembast database factory
// for the current platform at compile time.
//
//  - dart.library.io   → native (Android, iOS, macOS, Linux, Windows)
//  - dart.library.html → web (Flutter Web)
export 'sembast_db_io.dart' if (dart.library.html) 'sembast_db_web.dart';
