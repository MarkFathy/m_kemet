import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/job_seeker/presentation/shared/job_seeker_skeleton_dummies.dart';

void main() {
  test('company dummy has opportunity and location details populated', () {
    final co = JobSeekerSkeletonDummies.company;
    expect(co.companyName, isNotEmpty);
    expect(co.hasOpportunityDetails, isTrue);
    expect(co.hasLocationDetails, isTrue);
    expect(JobSeekerSkeletonDummies.companyList(), hasLength(4));
  });
}
