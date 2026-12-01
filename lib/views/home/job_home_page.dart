import 'package:go_router/go_router.dart';
import 'package:neopop/neopop.dart';

import '../../model/job.dart';
import '../../ui.dart';
import '../navigation/app_routes.dart';
import '../widgets/error_banner.dart';
import '../widgets/location_entry_dialog.dart';
import '../widgets/neo_pop_shimmer_loader.dart';
import 'widgets/filter_bottom_sheet.dart';
import 'widgets/job_list_view.dart';
import 'widgets/job_map_view.dart';

/// Main job hub. Toggles between the map and list views.
/// Loading and error states are driven by [JobViewModel]'s [ValueNotifier]s.
class JobHomePage extends StatefulWidget {
  const JobHomePage({super.key});

  @override
  State<JobHomePage> createState() => _JobHomePageState();
}

class _JobHomePageState extends State<JobHomePage> {
  int _tab = 0; // 0 = list, 1 = map

  void _onJobTap(Job job) {
    context.jobViewModel.selectJob(job.id);
    JobDetailPageRoute(jobId: job.id).push(context);
  }

  void _openFilter() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => FilterBottomSheet(
        currentFilter: context.jobState.filter,
        onApply: (_) {},
      ),
    );
  }

  Future<void> _openLocationDialog() async {
    await showLocationEntryDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeoPopColors.background,
      appBar: AppBar(
        backgroundColor: NeoPopColors.background,
        titleSpacing: 16,
        title: const Text(
          'WORK~AROUND',
          style: TextStyle(
            color: NeoPopColors.accentYellow,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
            fontSize: 16,
          ),
        ),
        actions: <Widget>[
          // Location icon with badge when manual location is active
          ValueListenableBuilder<String?>(
            valueListenable: context.jobViewModel.manualLocationLabel,
            builder: (_, label, __) {
              return Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  IconButton(
                    icon: Icon(
                      label != null
                          ? Icons.location_pin
                          : Icons.my_location_rounded,
                      color: label != null
                          ? NeoPopColors.accentYellow
                          : NeoPopColors.textPrimary,
                    ),
                    tooltip: label ?? 'Set location',
                    onPressed: _openLocationDialog,
                  ),
                  if (label != null)
                    Positioned(
                      top: 8,
                      right: 8,
                      child: Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: NeoPopColors.accentYellow,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          // Search icon
          IconButton(
            icon: const Icon(Icons.search, color: NeoPopColors.textPrimary),
            onPressed: () => context.push('/search'),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: NeoPopColors.border),
        ),
      ),
      floatingActionButton: Stack(
        alignment: Alignment.bottomRight,
        children: <Widget>[
          // Filter button (above the main FAB)
          Positioned(
            bottom: 80,
            right: 16,
            child: SizedBox(
              width: 56,
              height: 56,
              child: NeoPopButton(
                color: NeoPopColors.background,
                buttonPosition: Position.center,
                border: Border.all(
                    color: NeoPopColors.accentYellow.withAlpha(180),
                    width: 1.5),
                onTapUp: _openFilter,
                child: const Padding(
                  padding: EdgeInsets.all(14),
                  child: Icon(
                    Icons.tune,
                    color: NeoPopColors.accentYellow,
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
          // Main FAB (refresh/recenter)
          Positioned(
            bottom: 8,
            right: 16,
            child: _FloatingActionButtons(
              tab: _tab,
              onRefresh: () => context.jobViewModel.searchJobs(),
            ),
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          // Error banner
          ValueListenableBuilder<String?>(
            valueListenable: context.jobViewModel.lastError,
            builder: (_, error, __) {
              if (error == null) return const SizedBox.shrink();
              return ErrorBanner(
                message: error,
                onRetry: () {
                  context.jobViewModel.clearError();
                  context.jobViewModel.searchJobs();
                },
              );
            },
          ),
          // Location label strip when manual location is active
          ValueListenableBuilder<String?>(
            valueListenable: context.jobViewModel.manualLocationLabel,
            builder: (_, label, __) {
              if (label == null) return const SizedBox.shrink();
              return Container(
                color: NeoPopColors.accentYellow.withAlpha(20),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Row(
                  children: <Widget>[
                    const Icon(Icons.location_pin,
                        size: 12, color: NeoPopColors.accentYellow),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: NeoPopColors.accentYellow,
                          fontSize: 11,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () => context.jobViewModel.clearManualLocation(),
                      child: const Icon(Icons.close,
                          size: 14, color: NeoPopColors.accentYellow),
                    ),
                  ],
                ),
              );
            },
          ),
          // Tab toggle
          Container(
            color: NeoPopColors.surface,
            child: Row(
              children: <Widget>[
                _TabButton(
                  label: 'LIST',
                  icon: Icons.list,
                  selected: _tab == 0,
                  onTap: () => setState(() => _tab = 0),
                ),
                _TabButton(
                  label: 'MAP',
                  icon: Icons.map_outlined,
                  selected: _tab == 1,
                  onTap: () => setState(() => _tab = 1),
                ),
              ],
            ),
          ),
          // Content
          Expanded(
            child: ValueListenableBuilder<bool>(
              valueListenable: context.jobViewModel.isLoading,
              builder: (_, loading, __) {
                if (loading) {
                  return _tab == 0
                      ? const NeoPopShimmerLoader()
                      : const Center(
                          child: CircularProgressIndicator(
                            color: NeoPopColors.accentYellow,
                            strokeWidth: 2,
                          ),
                        );
                }
                return IndexedStack(
                  index: _tab,
                  children: <Widget>[
                    JobListView(onJobTap: _onJobTap),
                    JobMapView(
                      onJobTap: _onJobTap,
                      onRecenter: () {},
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

/// FAB changes based on the active tab:
/// - List tab → refresh
/// - Map tab → re-center (handled via a callback through [JobMapView])
class _FloatingActionButtons extends StatelessWidget {
  const _FloatingActionButtons({required this.tab, required this.onRefresh});

  final int tab;
  final VoidCallback onRefresh;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: NeoPopButton(
        color: NeoPopColors.background,
        buttonPosition: Position.center,
        border: Border.all(
            color: NeoPopColors.accentYellow.withAlpha(180), width: 1.5),
        onTapUp:
            tab == 0 ? onRefresh : () => JobMapView.recenterNotifier.notify(),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Icon(
            tab == 0 ? Icons.refresh_rounded : Icons.my_location_rounded,
            color: NeoPopColors.accentYellow,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color color =
        selected ? NeoPopColors.accentYellow : NeoPopColors.textSecondary;
    return Expanded(
      child: NeoPopButton(
        color: NeoPopColors.surface,
        buttonPosition: Position.center,
        border: selected
            ? const Border(
                bottom: BorderSide(color: NeoPopColors.accentYellow, width: 2))
            : null,
        onTapUp: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
