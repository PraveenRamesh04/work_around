import '../core/services/geocoding_service.dart';
import '../core/services/job_service.dart';
import '../core/services/location_service.dart';
import '../core/services/notification_service.dart';
import '../env/environment.dart';
import 'geocoding_service_impl.dart';
import 'job_service_impl.dart';
import 'location_service_impl.dart';
import 'notification_service_impl.dart';

class AppRepository {
  AppRepository(this.env);

  final Environment env;

  late final NotificationService notificationService;
  late final LocationService locationService;
  late final JobService jobService;
  late final GeocodingService geocodingService;

  Future<void> init() async {
    notificationService = NotificationServiceImpl();
    locationService = LocationServiceImpl();
    jobService = JobServiceImpl(env);
    geocodingService = NominatimGeocodingServiceImpl();

    await Future.wait(<Future<void>>[
      locationService.init(),
      jobService.init(),
      geocodingService.init(),
    ]);
  }
}
