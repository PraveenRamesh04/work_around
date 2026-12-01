import 'package:flutter/material.dart';
import 'package:neopop/neopop.dart';

import '../../provider/provider_utils.dart';
import '../../utils/app_constants.dart';

/// Shows a NeoPOP-styled dialog for manual location entry.
/// Geocodes via Nominatim and updates [JobViewModel] on confirm.
///
/// Returns `true` if a location was successfully set.
Future<bool> showLocationEntryDialog(BuildContext context) async {
  return await showDialog<bool>(
        context: context,
        barrierColor: Colors.black.withAlpha(180),
        builder: (ctx) => const _LocationEntryDialog(),
      ) ??
      false;
}

class _LocationEntryDialog extends StatefulWidget {
  const _LocationEntryDialog();

  @override
  State<_LocationEntryDialog> createState() => _LocationEntryDialogState();
}

class _LocationEntryDialogState extends State<_LocationEntryDialog> {
  final TextEditingController _ctrl = TextEditingController();
  String? _errorText;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _confirm() async {
    final query = _ctrl.text.trim();
    if (query.isEmpty) {
      setState(() => _errorText = 'Please enter a city or address.');
      return;
    }
    setState(() => _errorText = null);

    final success = await context.jobViewModel.setManualLocation(query);
    if (!mounted) return;
    if (success) {
      Navigator.of(context).pop(true);
    } else {
      setState(() =>
          _errorText = 'Location not found. Try a different city or address.');
    }
  }

  Future<void> _useGps() async {
    await context.jobViewModel.clearManualLocation();
    if (mounted) Navigator.of(context).pop(false);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        decoration: BoxDecoration(
          color: NeoPopColors.surface,
          border: Border.all(color: NeoPopColors.border, width: 1),
        ),
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Header
            Row(
              children: <Widget>[
                const Icon(
                  Icons.location_pin,
                  color: NeoPopColors.accentYellow,
                  size: 18,
                ),
                const SizedBox(width: 8),
                const Text(
                  'SET LOCATION',
                  style: TextStyle(
                    color: NeoPopColors.accentYellow,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                  ),
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(false),
                  child: const Icon(
                    Icons.close,
                    color: NeoPopColors.textSecondary,
                    size: 18,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Text field
            ValueListenableBuilder<bool>(
              valueListenable: context.jobViewModel.isGeocodingLocation,
              builder: (_, loading, __) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    TextField(
                      controller: _ctrl,
                      autofocus: true,
                      enabled: !loading,
                      style: const TextStyle(
                        color: NeoPopColors.textPrimary,
                        fontSize: 14,
                      ),
                      onSubmitted: (_) => _confirm(),
                      decoration: InputDecoration(
                        hintText: 'City, area or address…',
                        hintStyle: const TextStyle(
                          color: NeoPopColors.textSecondary,
                          fontSize: 13,
                        ),
                        errorText: _errorText,
                        errorStyle: const TextStyle(
                          color: NeoPopColors.distanceFar,
                          fontSize: 11,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide:
                              const BorderSide(color: NeoPopColors.border),
                        ),
                        focusedBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide: BorderSide(
                              color: NeoPopColors.accentYellow, width: 1.5),
                        ),
                        errorBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide: BorderSide(
                              color: NeoPopColors.distanceFar, width: 1),
                        ),
                        focusedErrorBorder: const OutlineInputBorder(
                          borderRadius: BorderRadius.zero,
                          borderSide: BorderSide(
                              color: NeoPopColors.distanceFar, width: 1.5),
                        ),
                        filled: true,
                        fillColor: NeoPopColors.background,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        prefixIcon: const Icon(
                          Icons.search,
                          color: NeoPopColors.textSecondary,
                          size: 16,
                        ),
                        suffixIcon: loading
                            ? const Padding(
                                padding: EdgeInsets.all(12),
                                child: SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: CircularProgressIndicator(
                                    color: NeoPopColors.accentYellow,
                                    strokeWidth: 1.5,
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Confirm button
                    SizedBox(
                      width: double.infinity,
                      child: NeoPopButton(
                        color: NeoPopColors.accentYellow,
                        bottomShadowColor: NeoPopColors.accentYellowShadow,
                        rightShadowColor: NeoPopColors.accentYellowShadow,
                        onTapUp: loading ? null : _confirm,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          child: Center(
                            child: loading
                                ? const Text(
                                    'Locating…',
                                    style: TextStyle(
                                      color: NeoPopColors.background,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.5,
                                      fontSize: 13,
                                    ),
                                  )
                                : const Text(
                                    'SET THIS LOCATION',
                                    style: TextStyle(
                                      color: NeoPopColors.background,
                                      fontWeight: FontWeight.w700,
                                      letterSpacing: 1.5,
                                      fontSize: 13,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Use GPS link
                    GestureDetector(
                      onTap: loading ? null : _useGps,
                      child: const Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(Icons.my_location_rounded,
                                size: 13, color: NeoPopColors.textSecondary),
                            SizedBox(width: 6),
                            Text(
                              'Use my current GPS location',
                              style: TextStyle(
                                color: NeoPopColors.textSecondary,
                                fontSize: 12,
                                decoration: TextDecoration.underline,
                                decorationColor: NeoPopColors.textSecondary,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
