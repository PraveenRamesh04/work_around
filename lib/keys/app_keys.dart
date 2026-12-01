import '../ui.dart';

class HomePageKeys {
  ValueKey<String> get increment => const ValueKey<String>('increment');
}

class JobPageKeys {
  ValueKey<String> get jobList => const ValueKey<String>('job_list');
  ValueKey<String> get jobMap => const ValueKey<String>('job_map');
  ValueKey<String> get searchField =>
      const ValueKey<String>('job_search_field');
  ValueKey<String> get applyButton =>
      const ValueKey<String>('job_apply_button');
  ValueKey<String> get filterSheet =>
      const ValueKey<String>('job_filter_sheet');
}

abstract class AppKeys {
  final HomePageKeys homePageKeys = HomePageKeys();
  final JobPageKeys jobPageKeys = JobPageKeys();
}
