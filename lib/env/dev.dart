import 'environment.dart';

class DevEnvironment extends Environment {
  DevEnvironment() : super.public() {
    Environment.env = this;
  }

  @override
  EnvironmentType get type => EnvironmentType.dev;

  /// Supply your own key from https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch
  /// with --dart-define=RAPID_API_KEY=xxx
  @override
  String get rapidApiKey => const String.fromEnvironment('RAPID_API_KEY');
}
