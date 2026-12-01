import 'package:flutter_test/flutter_test.dart';
import 'package:work_around/model/job.dart';

void main() {
  test('maps a JSearch result and measures distance from the user', () {
    final Job job = Job.fromRapidApiJson(
      <String, dynamic>{
        'job_id': '1',
        'job_title': 'Flutter Developer',
        'employer_name': 'Sample Studio',
        'job_city': 'Chennai',
        'job_country': 'IN',
        'job_latitude': 13.0827,
        'job_longitude': 80.2707,
      },
      userLat: 13.0,
      userLng: 80.2707,
    );

    expect(job.title, 'Flutter Developer');
    expect(job.company, 'Sample Studio');
    expect(job.location, 'Chennai, IN');
    expect(job.distanceKm, closeTo(9.2, 0.1));
  });
}
