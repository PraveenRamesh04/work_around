import 'dart:ui';

import 'package:go_router/go_router.dart';
import 'package:neopop/neopop.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../model/job.dart';
import '../../ui.dart';
import '../../view_model/job_view_model.dart';
import '../widgets/distance_badge.dart';

/// Full job detail screen. Reads [selectedJob] from [JobViewModel].
/// The [jobId] param is used to re-select from state if needed (e.g. deep link).
class JobDetailPage extends StatefulWidget {
  const JobDetailPage({super.key, required this.jobId});

  final String jobId;

  @override
  State<JobDetailPage> createState() => _JobDetailPageState();
}

class _JobDetailPageState extends State<JobDetailPage> {
  @override
  void initState() {
    super.initState();
    // Defer selection to post-frame callback. Use read() not watch() since
    // we're outside the normal build phase (post-frame isn't in build context).
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<JobViewModel>().selectJob(widget.jobId);
    });
  }

  Future<void> _apply(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null && await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _share(Job job) async {
    await SharePlus.instance.share(
      ShareParams(text: '${job.title} at ${job.company}\n${job.sourceUrl}'),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Job? job = context.jobState.selectedJob;

    if (job == null) {
      return Scaffold(
        backgroundColor: NeoPopColors.background,
        appBar: AppBar(
          backgroundColor: NeoPopColors.background,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: NeoPopColors.textPrimary),
            onPressed: () => context.pop(),
          ),
        ),
        body: const Center(
          child: Text(
            'Job not found.',
            style: TextStyle(color: NeoPopColors.textSecondary),
          ),
        ),
      );
    }

    final String initial =
        job.company.isNotEmpty ? job.company[0].toUpperCase() : '?';

    return Scaffold(
      backgroundColor: NeoPopColors.background,
      appBar: AppBar(
        backgroundColor: NeoPopColors.background,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: NeoPopColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          job.company,
          style: const TextStyle(
            color: NeoPopColors.textSecondary,
            fontSize: 14,
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.share_outlined,
                color: NeoPopColors.textSecondary, size: 20),
            tooltip: 'Share job',
            onPressed: () => _share(job),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: NeoPopColors.border),
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  // ── Company monogram hero ─────────────────────────────
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Container(
                        width: 56,
                        height: 56,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: NeoPopColors.accentYellow.withAlpha(20),
                          border: Border.all(
                            color: NeoPopColors.accentYellow.withAlpha(100),
                            width: 1.5,
                          ),
                        ),
                        child: Text(
                          initial,
                          style: const TextStyle(
                            color: NeoPopColors.accentYellow,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Text(
                              job.title,
                              style: const TextStyle(
                                color: NeoPopColors.textPrimary,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                                height: 1.25,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: <Widget>[
                                const Icon(
                                  Icons.business_outlined,
                                  size: 12,
                                  color: NeoPopColors.textSecondary,
                                ),
                                const SizedBox(width: 3),
                                Expanded(
                                  child: Text(
                                    '${job.company} · ${job.location}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      color: NeoPopColors.textSecondary,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // ── Badge row ─────────────────────────────────────────
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: <Widget>[
                      if (job.distanceKm != null)
                        DistanceBadge(km: job.distanceKm!),
                      if (job.employmentType != null)
                        _Chip(label: job.employmentType!),
                      if (job.postedAt != null)
                        _Chip(label: _timeAgo(job.postedAt!)),
                    ],
                  ),

                  // ── Highlights / tags ─────────────────────────────────
                  if (job.tags.isNotEmpty) ...<Widget>[
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Divider(color: NeoPopColors.border, height: 1),
                    ),
                    _SectionLabel(label: 'HIGHLIGHTS'),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children:
                          job.tags.map((t) => _TagChip(label: t)).toList(),
                    ),
                  ],

                  // ── About this role ───────────────────────────────────
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Divider(color: NeoPopColors.border, height: 1),
                  ),
                  if (job.description != null) ...<Widget>[
                    _SectionLabel(label: 'ABOUT THIS ROLE'),
                    const SizedBox(height: 12),
                    Text(
                      job.description!,
                      style: const TextStyle(
                        color: NeoPopColors.textSecondary,
                        fontSize: 14,
                        height: 1.7,
                      ),
                    ),
                  ],
                  const SizedBox(height: 100), // Space for sticky button
                ],
              ),
            ),
          ),

          // ── Sticky Apply button with backdrop blur ────────────────────
          ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
              child: Container(
                color: NeoPopColors.background.withAlpha(200),
                padding: EdgeInsets.fromLTRB(
                  20,
                  12,
                  20,
                  12 + MediaQuery.of(context).padding.bottom,
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: NeoPopButton(
                    color: NeoPopColors.accentGreen,
                    bottomShadowColor: NeoPopColors.accentGreenShadow,
                    rightShadowColor: NeoPopColors.accentGreenShadow,
                    buttonPosition: Position.fullBottom,
                    onTapUp: () => _apply(job.sourceUrl),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(
                        child: Text(
                          'APPLY NOW',
                          style: TextStyle(
                            color: NeoPopColors.background,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Relative time from ISO-8601 string.
  String _timeAgo(String iso) {
    try {
      final dt = DateTime.parse(iso).toLocal();
      final diff = DateTime.now().difference(dt);
      if (diff.inDays == 0) return 'Today';
      if (diff.inDays == 1) return '1d ago';
      if (diff.inDays < 30) return '${diff.inDays}d ago';
      final months = (diff.inDays / 30).floor();
      return '${months}mo ago';
    } catch (_) {
      return iso;
    }
  }
}

/// Yellow-label section header (e.g. "ABOUT THIS ROLE").
class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Container(
          width: 3,
          height: 14,
          color: NeoPopColors.accentYellow,
        ),
        const SizedBox(width: 8),
        Text(
          label,
          style: const TextStyle(
            color: NeoPopColors.accentYellow,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}

/// Plain border chip (for employment type, date).
class _Chip extends StatelessWidget {
  const _Chip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: NeoPopColors.border),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: NeoPopColors.textSecondary,
          fontSize: 11,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}

/// Accent chip for tags / highlights.
class _TagChip extends StatelessWidget {
  const _TagChip({required this.label});
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: NeoPopColors.accentYellow.withAlpha(18),
        border: Border.all(
          color: NeoPopColors.accentYellow.withAlpha(70),
          width: 1,
        ),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: NeoPopColors.accentYellow,
          fontSize: 11,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
