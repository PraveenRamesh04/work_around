import 'environment.dart';

class StageEnvironment extends Environment {
  StageEnvironment() : super.public() {
    Environment.env = this;
  }

  @override
  EnvironmentType get type => EnvironmentType.stage;

  @override
  String get rapidApiKey => const String.fromEnvironment(
        'RAPID_API_KEY',
        defaultValue: 'YOUR_STAGE_RAPID_API_KEY',
      );
}
