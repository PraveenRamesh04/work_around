import 'package:go_router/go_router.dart';
import 'package:neopop/neopop.dart';

import '../../ui.dart';

/// Entry point of the app. Initialises the repository and starts fetching
/// jobs while showing the brand screen.
///
/// Staggered entry animations:
///   - Icon:    fade + scale  0 → 500 ms
///   - Title:   slide + fade  200 → 700 ms
///   - Tagline: fade          400 → 900 ms
///   - CTA:     fade         600 → 1100 ms
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  bool _ready = false;

  // ── Entry animation controller ─────────────────────────────────────────
  late final AnimationController _entryCtrl;
  late final Animation<double> _iconFade;
  late final Animation<double> _iconScale;
  late final Animation<double> _titleFade;
  late final Animation<Offset> _titleSlide;
  late final Animation<double> _taglineFade;
  late final Animation<double> _ctaFade;

  // ── Pulse for the loading spinner ──────────────────────────────────────
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();

    // Entry: 1100 ms total
    _entryCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    )..forward();

    _iconFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.00, 0.45, curve: Curves.easeIn),
    );
    _iconScale = Tween<double>(begin: 0.6, end: 1.0).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.00, 0.45, curve: Curves.elasticOut),
      ),
    );
    _titleFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.18, 0.64, curve: Curves.easeIn),
    );
    _titleSlide = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entryCtrl,
        curve: const Interval(0.18, 0.64, curve: Curves.easeOut),
      ),
    );
    _taglineFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.36, 0.82, curve: Curves.easeIn),
    );
    _ctaFade = CurvedAnimation(
      parent: _entryCtrl,
      curve: const Interval(0.55, 1.00, curve: Curves.easeIn),
    );

    // Pulse: 900 ms repeating (shown while loading)
    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _pulse = Tween<double>(begin: 0.92, end: 1.08).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _bootstrap();
  }

  @override
  void dispose() {
    _entryCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  Future<void> _bootstrap() async {
    await context.appViewModel.init();
    if (!mounted) return;
    // ignore: discarded_futures
    context.jobViewModel.init();
    if (mounted) setState(() => _ready = true);
  }

  void _goHome() => context.go('/home');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: NeoPopColors.background,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            const Spacer(flex: 3),

            // ── Icon ────────────────────────────────────────────────────
            FadeTransition(
              opacity: _iconFade,
              child: ScaleTransition(
                scale: _iconScale,
                child: _ready
                    ? const Icon(
                        Icons.work_rounded,
                        size: 72,
                        color: NeoPopColors.accentYellow,
                      )
                    // Pulsing while loading
                    : ScaleTransition(
                        scale: _pulse,
                        child: const Icon(
                          Icons.work_rounded,
                          size: 72,
                          color: NeoPopColors.accentYellow,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 24),

            // ── Title ───────────────────────────────────────────────────
            FadeTransition(
              opacity: _titleFade,
              child: SlideTransition(
                position: _titleSlide,
                child: const Text(
                  'WORK~AROUND',
                  style: TextStyle(
                    color: NeoPopColors.textPrimary,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 4,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),

            // ── Tagline ─────────────────────────────────────────────────
            FadeTransition(
              opacity: _taglineFade,
              child: const Text(
                'Find jobs around you',
                style: TextStyle(
                  color: NeoPopColors.textSecondary,
                  fontSize: 14,
                  letterSpacing: 1,
                ),
              ),
            ),

            const Spacer(flex: 2),

            // ── CTA / Spinner ────────────────────────────────────────────
            FadeTransition(
              opacity: _ctaFade,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: _ready
                      ? NeoPopTiltedButton(
                          isFloating: true,
                          onTapUp: _goHome,
                          decoration: const NeoPopTiltedButtonDecoration(
                            color: NeoPopColors.accentYellow,
                            plunkColor: NeoPopColors.accentYellowShadow,
                            shadowColor: Colors.black,
                            showShimmer: true,
                          ),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 60, vertical: 14),
                            child: Text(
                              'EXPLORE JOBS',
                              style: TextStyle(
                                color: NeoPopColors.background,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(
                          height: 24,
                          child: LinearProgressIndicator(
                            color: NeoPopColors.accentYellow,
                            backgroundColor: NeoPopColors.surface,
                            minHeight: 2,
                          ),
                        ),
                ),
              ),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
