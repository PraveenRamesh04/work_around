import 'package:neopop/neopop.dart';

import '../../../model/job_search_filter.dart';
import '../../../ui.dart';
import '../../widgets/location_entry_dialog.dart';

/// A modal bottom sheet that lets users adjust the job search radius and
/// keyword. Calls [onApply] with the updated [JobSearchFilter] on confirm.
class FilterBottomSheet extends StatefulWidget {
  const FilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.onApply,
  });

  final JobSearchFilter? currentFilter;
  final void Function(JobSearchFilter) onApply;

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late double _radiusKm;
  late TextEditingController _keywordCtrl;

  @override
  void initState() {
    super.initState();
    _radiusKm = widget.currentFilter?.radiusKm ?? 10.0;
    _keywordCtrl = TextEditingController(
      text: widget.currentFilter?.keyword ?? '',
    );
  }

  @override
  void dispose() {
    _keywordCtrl.dispose();
    super.dispose();
  }

  Future<void> _changeLocation() async {
    Navigator.of(context).pop(); // close sheet first
    await showLocationEntryDialog(context);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: NeoPopColors.surface,
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 3,
              color: NeoPopColors.border,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'FILTER JOBS',
            style: TextStyle(
              color: NeoPopColors.accentYellow,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          // Radius slider
          Row(
            children: <Widget>[
              const Text(
                'Radius',
                style: TextStyle(
                  color: NeoPopColors.textPrimary,
                  fontSize: 14,
                ),
              ),
              const Spacer(),
              Text(
                '${_radiusKm.round()} km',
                style: const TextStyle(
                  color: NeoPopColors.accentYellow,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: NeoPopColors.accentYellow,
              thumbColor: NeoPopColors.accentYellow,
              inactiveTrackColor: NeoPopColors.border,
              overlayColor: NeoPopColors.accentYellow.withAlpha(30),
            ),
            child: Slider(
              value: _radiusKm,
              min: 5,
              max: 50,
              divisions: 9,
              onChanged: (v) => setState(() => _radiusKm = v),
            ),
          ),
          const SizedBox(height: 12),
          // Keyword field
          const Text(
            'Keyword',
            style: TextStyle(
              color: NeoPopColors.textPrimary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _keywordCtrl,
            style: const TextStyle(color: NeoPopColors.textPrimary),
            decoration: InputDecoration(
              hintText: 'e.g. software engineer, plumber…',
              hintStyle: const TextStyle(
                color: NeoPopColors.textSecondary,
                fontSize: 13,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: NeoPopColors.border),
              ),
              focusedBorder: const OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide:
                    BorderSide(color: NeoPopColors.accentYellow, width: 1.5),
              ),
              filled: true,
              fillColor: NeoPopColors.background,
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            ),
          ),
          const SizedBox(height: 16),
          // Location section
          const Text(
            'LOCATION',
            style: TextStyle(
              color: NeoPopColors.textPrimary,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ValueListenableBuilder<String?>(
            valueListenable: context.jobViewModel.manualLocationLabel,
            builder: (_, label, __) {
              final isManual = label != null;
              return Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: NeoPopColors.background,
                  border: Border.all(
                    color: isManual
                        ? NeoPopColors.accentYellow
                        : NeoPopColors.border,
                    width: isManual ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Icon(
                      isManual ? Icons.location_pin : Icons.my_location_rounded,
                      size: 14,
                      color: isManual
                          ? NeoPopColors.accentYellow
                          : NeoPopColors.textSecondary,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isManual ? label : 'Using GPS',
                        style: TextStyle(
                          color: isManual
                              ? NeoPopColors.textPrimary
                              : NeoPopColors.textSecondary,
                          fontSize: 13,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    GestureDetector(
                      onTap: _changeLocation,
                      child: const Text(
                        'CHANGE',
                        style: TextStyle(
                          color: NeoPopColors.accentYellow,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          // Apply button
          SizedBox(
            width: double.infinity,
            child: NeoPopButton(
              color: NeoPopColors.accentYellow,
              bottomShadowColor: NeoPopColors.accentYellowShadow,
              rightShadowColor: NeoPopColors.accentYellowShadow,
              onTapUp: _apply,
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14),
                child: Center(
                  child: Text(
                    'APPLY FILTER',
                    style: TextStyle(
                      color: NeoPopColors.background,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.5,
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

  void _apply() {
    final filter = JobSearchFilter(
      (b) => b
        ..radiusKm = _radiusKm
        ..keyword =
            _keywordCtrl.text.trim().isEmpty ? null : _keywordCtrl.text.trim(),
    );
    context.jobViewModel.updateFilter(filter);
    widget.onApply(filter);
    Navigator.of(context).pop();
  }
}
