import 'environment.dart';

class ProdEnvironment extends Environment {
  ProdEnvironment() : super.public() {
    Environment.env = this;
  }

  @override
  EnvironmentType get type => EnvironmentType.prod;

  /// Supply at build time: flutter build apk --dart-define=RAPID_API_KEY=xxx
  @override
  String get rapidApiKey => const String.fromEnvironment('RAPID_API_KEY');
}
