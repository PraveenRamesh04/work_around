import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../model/job.dart';
import '../../../ui.dart';
import '../../widgets/distance_badge.dart';

/// Feature flag: enable dummy test data on the map for testing purposes.
/// TODO: remove this before production release.
const bool _enableDummyMapData = false;

/// A minimal change-notifier used to signal the map to re-center.
class _SimpleNotifier {
  final List<VoidCallback> _listeners = [];
  void addListener(VoidCallback cb) => _listeners.add(cb);
  void removeListener(VoidCallback cb) => _listeners.remove(cb);
  void notify() {
    for (final cb in _listeners) {
      cb();
    }
  }
}

/// Interactive map showing user location and nearby job markers.
/// Uses CartoDB Dark Matter tiles to match the NeoPOP dark theme.
/// Tapping a pin shows a slide-up mini card; tapping "View Details" navigates.
class JobMapView extends StatefulWidget {
  const JobMapView({
    super.key,
    required this.onJobTap,
    this.onRecenter,
  });

  final void Function(Job job) onJobTap;
  final VoidCallback? onRecenter;

  /// Static notifier — FAB calls `JobMapView.recenterNotifier.notify()` to
  /// re-center the map without needing direct access to the controller.
  // ignore: library_private_types_in_public_api
  static final _SimpleNotifier recenterNotifier = _SimpleNotifier();

  // Chennai default centre when GPS is unavailable.
  static const LatLng _defaultCenter = LatLng(13.0827, 80.2707);

  @override
  State<JobMapView> createState() => _JobMapViewState();
}

class _JobMapViewState extends State<JobMapView>
    with SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  Job? _previewJob;
  late AnimationController _anim;
  late Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 220),
    );
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _anim, curve: Curves.easeOutCubic));

    JobMapView.recenterNotifier.addListener(_recenter);
  }

  @override
  void dispose() {
    JobMapView.recenterNotifier.removeListener(_recenter);
    _anim.dispose();
    super.dispose();
  }

  void _recenter() {
    final jobState = context.jobState;
    final double? lat = jobState.userLat;
    final double? lng = jobState.userLng;
    if (lat != null && lng != null) {
      _mapController.move(LatLng(lat, lng), 12);
    }
  }

  void _onPinTap(Job job) {
    setState(() => _previewJob = job);
    _anim.forward(from: 0);
  }

  void _dismissPreview() {
    _anim.reverse().then((_) {
      if (mounted) setState(() => _previewJob = null);
    });
  }

  /// Generate dummy test markers around the user location for testing.
  /// TODO: remove this before production.
  List<Marker> _getDummyMarkers(double? centerLat, double? centerLng) {
    if (!_enableDummyMapData || centerLat == null || centerLng == null) {
      return [];
    }

    // Create 3 dummy test markers around the center location
    final dummyPositions = [
      LatLng(centerLat + 0.01, centerLng + 0.01),
      LatLng(centerLat - 0.015, centerLng + 0.008),
      LatLng(centerLat + 0.008, centerLng - 0.012),
    ];

    return dummyPositions.asMap().entries.map((entry) {
      final idx = entry.key;
      final point = entry.value;
      final isSelected = _previewJob?.id == 'dummy_$idx';
      return Marker(
        point: point,
        width: isSelected ? 44 : 36,
        height: isSelected ? 44 : 36,
        alignment: Alignment.center,
        child: GestureDetector(
          onTap: () {
            // Create a dummy job object for testing
            final dummyJob = Job(
              (b) => b
                ..id = 'dummy_$idx'
                ..title = 'Test Job ${idx + 1}'
                ..company = 'Test Company'
                ..location = 'Test Location'
                ..latitude = point.latitude
                ..longitude = point.longitude
                ..description = 'A test job for map testing.'
                ..sourceUrl = 'https://example.com'
                ..distanceKm = 1.5 + idx,
            );
            setState(() => _previewJob = dummyJob);
            _anim.forward(from: 0);
          },
          child: _JobPin(isSelected: isSelected),
        ),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final jobState = context.jobState;
    final double? lat = jobState.userLat;
    final double? lng = jobState.userLng;
    final LatLng center = (lat != null && lng != null)
        ? LatLng(lat, lng)
        : JobMapView._defaultCenter;

    return Stack(
      children: <Widget>[
        GestureDetector(
          onTap: _previewJob != null ? _dismissPreview : null,
          child: FlutterMap(
            mapController: _mapController,
            options: MapOptions(
              initialCenter: center,
              initialZoom: 12,
              onTap: (_, __) => _dismissPreview(),
            ),
            children: <Widget>[
              // ── CartoDB Dark Matter tiles ───────────────────────────────
              TileLayer(
                urlTemplate:
                    'https://a.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png',
                userAgentPackageName: 'com.example.work_around',
                additionalOptions: const {'r': '@2x'},
                maxZoom: 19,
              ),
              // ── User location beacon ────────────────────────────────────
              if (lat != null && lng != null)
                CircleLayer(
                  circles: <CircleMarker>[
                    CircleMarker(
                      point: LatLng(lat, lng),
                      radius: 60,
                      color: NeoPopColors.accentYellow.withAlpha(20),
                      borderColor: Colors.transparent,
                      borderStrokeWidth: 0,
                    ),
                    CircleMarker(
                      point: LatLng(lat, lng),
                      radius: 8,
                      color: NeoPopColors.accentYellow.withAlpha(220),
                      borderColor: NeoPopColors.background,
                      borderStrokeWidth: 2,
                    ),
                  ],
                ),
              // ── Job pins ────────────────────────────────────────────────
              MarkerLayer(
                markers: [
                  ...jobState.jobs.map((job) {
                    final bool isSelected = _previewJob?.id == job.id;
                    return Marker(
                      point: LatLng(job.latitude, job.longitude),
                      width: isSelected ? 44 : 36,
                      height: isSelected ? 44 : 36,
                      alignment: Alignment.center,
                      child: GestureDetector(
                        onTap: () => _onPinTap(job),
                        child: _JobPin(isSelected: isSelected),
                      ),
                    );
                  }),
                  // Dummy test markers (feature flag controlled)
                  if (lat != null && lng != null) ..._getDummyMarkers(lat, lng),
                ],
              ),
            ],
          ),
        ),

        // ── Slide-up mini job card ──────────────────────────────────────────
        if (_previewJob != null)
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: SlideTransition(
              position: _slideAnim,
              child: _JobPreviewCard(
                job: _previewJob!,
                onViewDetails: () {
                  _dismissPreview();
                  widget.onJobTap(_previewJob!);
                },
                onClose: _dismissPreview,
              ),
            ),
          ),
      ],
    );
  }
}

// ── Widgets ──────────────────────────────────────────────────────────────────

class _JobPin extends StatelessWidget {
  const _JobPin({required this.isSelected});
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: isSelected ? 40 : 32,
      height: isSelected ? 40 : 32,
      decoration: BoxDecoration(
        color: isSelected ? NeoPopColors.accentYellow : NeoPopColors.background,
        border: Border.all(
          color: NeoPopColors.accentYellow,
          width: isSelected ? 0 : 2,
        ),
        shape: BoxShape.circle,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: NeoPopColors.accentYellow.withAlpha(isSelected ? 120 : 60),
            blurRadius: isSelected ? 8 : 4,
            offset: const Offset(1, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.work_outline,
        size: isSelected ? 18 : 14,
        color: isSelected ? NeoPopColors.background : NeoPopColors.accentYellow,
      ),
    );
  }
}

class _JobPreviewCard extends StatelessWidget {
  const _JobPreviewCard({
    required this.job,
    required this.onViewDetails,
    required this.onClose,
  });

  final Job job;
  final VoidCallback onViewDetails;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: NeoPopColors.surface,
        border: const Border(
          left: BorderSide(color: NeoPopColors.accentYellow, width: 3),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withAlpha(120),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(14),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Close + title row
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
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: onClose,
                child: const Icon(Icons.close,
                    color: NeoPopColors.textSecondary, size: 16),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            job.company,
            style: const TextStyle(
              color: NeoPopColors.textSecondary,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 10),
          // Footer: distance + CTA
          Row(
            children: <Widget>[
              if (job.distanceKm != null) DistanceBadge(km: job.distanceKm!),
              const Spacer(),
              GestureDetector(
                onTap: onViewDetails,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  color: NeoPopColors.accentYellow,
                  child: const Text(
                    'VIEW DETAILS',
                    style: TextStyle(
                      color: NeoPopColors.background,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
