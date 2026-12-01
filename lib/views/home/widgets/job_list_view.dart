import '../../../model/job.dart';
import '../../../model/job_search_filter.dart';
import '../../../ui.dart';
import '../../widgets/fallback_banner.dart';
import 'job_card.dart';

/// A pull-to-refresh list of [Job]s read from [context.jobState].
/// Navigates to `/job/:id` when a card is tapped.
class JobListView extends StatelessWidget {
  const JobListView({super.key, required this.onJobTap});

  final void Function(Job job) onJobTap;

  @override
  Widget build(BuildContext context) {
    final jobs = context.jobState.jobs;
    final filter = context.jobState.filter;

    if (jobs.isEmpty) {
      return const Center(
        child: Text(
          'No jobs found.\nTry adjusting the filter or location.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: NeoPopColors.textSecondary,
            fontSize: 14,
          ),
        ),
      );
    }

    return RefreshIndicator(
      color: NeoPopColors.accentYellow,
      backgroundColor: NeoPopColors.surface,
      onRefresh: () => context.jobViewModel.searchJobs(),
      child: ValueListenableBuilder<bool>(
        valueListenable: context.jobViewModel.isFallbackResult,
        builder: (_, isFallback, __) {
          return ListView.builder(
            padding: const EdgeInsets.only(bottom: 12),
            itemCount: jobs.length + (isFallback ? 1 : 0),
            itemBuilder: (_, index) {
              if (isFallback && index == 0) {
                return FallbackBanner(
                  radiusKm: filter?.radiusKm ?? 10.0,
                  keyword: filter?.keyword,
                  onWiden: () => context.jobViewModel.updateFilter(
                    (filter ?? context.jobState.filter)?.rebuild(
                          (b) => b.radiusKm = 50.0,
                        ) ??
                        JobSearchFilter((b) => b.radiusKm = 50.0),
                  ),
                );
              }
              final jobIndex = isFallback ? index - 1 : index;
              final job = jobs[jobIndex];
              return Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 0),
                child: JobCard(
                  job: job,
                  onTap: () => onJobTap(job),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
