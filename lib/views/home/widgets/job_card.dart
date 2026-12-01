import 'package:flutter/material.dart';

import '../../../model/job.dart';
import '../../../utils/app_constants.dart';
import '../../widgets/distance_badge.dart';

/// A NeoPOP-styled card displaying a single [Job] summary.
/// Features a company monogram, employment-type chip, "X days ago" date,
/// and a subtle scale animation on press.
class JobCard extends StatefulWidget {
  const JobCard({super.key, required this.job, required this.onTap});

  final Job job;
  final VoidCallback onTap;

  @override
  State<JobCard> createState() => _JobCardState();
}

class _JobCardState extends State<JobCard> with SingleTickerProviderStateMixin {
  late AnimationController _scale;

  @override
  void initState() {
    super.initState();
    _scale = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 80),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _scale.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final job = widget.job;
    final String initial =
        job.company.isNotEmpty ? job.company[0].toUpperCase() : '?';
    final String? postedLabel = _timeAgo(job.postedAt);

    return GestureDetector(
      onTapDown: (_) => _scale.reverse(),
      onTapUp: (_) {
        _scale.forward();
        widget.onTap();
      },
      onTapCancel: () => _scale.forward(),
      child: AnimatedBuilder(
        animation: _scale,
        builder: (_, child) => Transform.scale(
          scale: _scale.value,
          child: child,
        ),
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: const BoxDecoration(
            color: NeoPopColors.surface,
            border: Border(
              left: BorderSide(color: NeoPopColors.accentYellow, width: 3),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                // ── Company monogram ──────────────────────────────────────
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: NeoPopColors.accentYellow.withAlpha(20),
                    border: Border.all(
                      color: NeoPopColors.accentYellow.withAlpha(80),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    initial,
                    style: const TextStyle(
                      color: NeoPopColors.accentYellow,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // ── Content ───────────────────────────────────────────────
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      // Top row: title + employment chip
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Expanded(
                            child: Text(
                              job.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: NeoPopColors.textPrimary,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                height: 1.3,
                              ),
                            ),
                          ),
                          if (job.employmentType != null) ...<Widget>[
                            const SizedBox(width: 6),
                            _TypeChip(label: job.employmentType!),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Company name
                      Text(
                        job.company,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: NeoPopColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 8),
                      // Footer: location + distance + date
                      Row(
                        children: <Widget>[
                          const Icon(
                            Icons.location_on_outlined,
                            size: 11,
                            color: NeoPopColors.textSecondary,
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            child: Text(
                              job.location,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: NeoPopColors.textSecondary,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          if (job.distanceKm != null) ...<Widget>[
                            const SizedBox(width: 6),
                            DistanceBadge(km: job.distanceKm!),
                          ],
                          if (postedLabel != null) ...<Widget>[
                            const SizedBox(width: 6),
                            Text(
                              postedLabel,
                              style: const TextStyle(
                                color: NeoPopColors.textSecondary,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Returns "X days ago", "Today", "1 month ago" etc. from an ISO-8601 string.
  String? _timeAgo(String? iso) {
    if (iso == null) return null;
    try {
      final dt = DateTime.parse(iso).toLocal();
      final diff = DateTime.now().difference(dt);
      if (diff.inDays == 0) return 'Today';
      if (diff.inDays == 1) return '1d ago';
      if (diff.inDays < 30) return '${diff.inDays}d ago';
      final months = (diff.inDays / 30).floor();
      return '${months}mo ago';
    } catch (_) {
      return null;
    }
  }
}

class _TypeChip extends StatelessWidget {
  const _TypeChip({required this.label});
  final String label;

  String _display() {
    switch (label.toUpperCase()) {
      case 'FULLTIME':
        return 'Full-time';
      case 'PARTTIME':
        return 'Part-time';
      case 'CONTRACTOR':
        return 'Contract';
      case 'INTERN':
        return 'Intern';
      default:
        return label;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      decoration: BoxDecoration(
        border: Border.all(
            color: NeoPopColors.accentYellow.withAlpha(100), width: 1),
      ),
      child: Text(
        _display(),
        style: const TextStyle(
          color: NeoPopColors.accentYellow,
          fontSize: 9,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
        ),
      ),
    );
  }
}
