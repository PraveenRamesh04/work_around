import 'package:flutter/material.dart';

import '../../utils/app_constants.dart';

/// Shown above the job list when 0 results exist within the requested radius
/// and the results displayed are from a broader (unconstrained) search.
class FallbackBanner extends StatelessWidget {
  const FallbackBanner({
    super.key,
    required this.radiusKm,
    this.keyword,
    required this.onWiden,
  });

  final double radiusKm;
  final String? keyword;
  final VoidCallback onWiden;

  @override
  Widget build(BuildContext context) {
    final kwText = keyword?.isNotEmpty == true ? ' for "$keyword"' : '';
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      decoration: BoxDecoration(
        color: NeoPopColors.distanceMid.withAlpha(15),
        border: Border.all(
          color: NeoPopColors.distanceMid.withAlpha(120),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(
            Icons.info_outline_rounded,
            color: NeoPopColors.distanceMid,
            size: 16,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  '0 jobs found within ${radiusKm.round()} km$kwText.',
                  style: const TextStyle(
                    color: NeoPopColors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Showing broader results — these may be outside your radius.',
                  style: TextStyle(
                    color: NeoPopColors.textSecondary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: onWiden,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      border:
                          Border.all(color: NeoPopColors.distanceMid, width: 1),
                    ),
                    child: const Text(
                      'WIDEN SEARCH',
                      style: TextStyle(
                        color: NeoPopColors.distanceMid,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
