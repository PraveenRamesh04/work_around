import '../model/app_state.dart';
import '../model/job_state.dart';
import '../ui.dart';
import '../view_model/app_view_model.dart';
import '../view_model/job_view_model.dart';

extension ProviderUtils on BuildContext {
  AppViewModel get appViewModel => read<AppViewModel>();
  AppState get appState => watch<AppState>();

  JobViewModel get jobViewModel => read<JobViewModel>();
  JobState get jobState => watch<JobState>();
}

mixin AppProviderMixin<S extends StatefulWidget> on State<S> {
  AppState get appState => context.watch<AppState>();
}
