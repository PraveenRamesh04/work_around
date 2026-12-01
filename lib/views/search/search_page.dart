import 'dart:async';

import 'package:go_router/go_router.dart';

import '../../model/job.dart';
import '../../ui.dart';
import '../home/widgets/job_list_view.dart';
import '../widgets/neo_pop_shimmer_loader.dart';

/// Search screen with a debounced search bar + live job results.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _ctrl = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  void _onChanged(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 300), () {
      if (mounted) {
        context.jobViewModel
            .searchJobs(keyword: value.trim().isEmpty ? null : value.trim());
      }
    });
  }

  void _onJobTap(Job job) {
    context.jobViewModel.selectJob(job.id);
    context.go('/job/${job.id}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeoPopColors.background,
      appBar: AppBar(
        backgroundColor: NeoPopColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: NeoPopColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        titleSpacing: 0,
        title: TextField(
          controller: _ctrl,
          autofocus: true,
          style: const TextStyle(
            color: NeoPopColors.textPrimary,
            fontSize: 15,
          ),
          decoration: const InputDecoration(
            hintText: 'Search jobs, skills, companies…',
            hintStyle: TextStyle(
              color: NeoPopColors.textSecondary,
              fontSize: 15,
            ),
            border: InputBorder.none,
          ),
          onChanged: _onChanged,
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: NeoPopColors.border),
        ),
      ),
      body: ValueListenableBuilder<bool>(
        valueListenable: context.jobViewModel.isLoading,
        builder: (_, loading, __) {
          if (loading) return const NeoPopShimmerLoader();
          return JobListView(onJobTap: _onJobTap);
        },
      ),
    );
  }
}
