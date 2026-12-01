import 'package:flutter/material.dart';
import 'package:neopop/neopop.dart';

import '../../utils/app_constants.dart';

/// A full-width error strip with a NeoPOP "Retry" button.
class ErrorBanner extends StatelessWidget {
  const ErrorBanner({
    super.key,
    required this.message,
    required this.onRetry,
  });

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NeoPopColors.distanceFar.withAlpha(20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: <Widget>[
          const Icon(Icons.error_outline,
              color: NeoPopColors.distanceFar, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: NeoPopColors.textSecondary,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 8),
          NeoPopButton(
            color: NeoPopColors.surface,
            buttonPosition: Position.center,
            border: Border.all(
              color: NeoPopColors.accentYellow,
              width: 1,
            ),
            onTapUp: onRetry,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: Text(
                'Retry',
                style: TextStyle(
                  color: NeoPopColors.accentYellow,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
