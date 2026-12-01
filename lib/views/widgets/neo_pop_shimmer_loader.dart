import 'package:flutter/material.dart';
import 'package:neopop/neopop.dart';

import '../../utils/app_constants.dart';

/// A shimmer-based skeleton loader displayed while job data is being fetched.
/// Shows [itemCount] shimmering card-shaped placeholders.
class NeoPopShimmerLoader extends StatelessWidget {
  const NeoPopShimmerLoader({super.key, this.itemCount = 5});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: itemCount,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (_, __) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: NeoPopShimmer(
          shimmerColor: NeoPopColors.accentYellow.withAlpha(60),
          child: Container(
            height: 96,
            decoration: const BoxDecoration(
              color: NeoPopColors.surface,
            ),
          ),
        ),
      ),
    );
  }
}
