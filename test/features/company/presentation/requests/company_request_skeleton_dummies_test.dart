import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/features/company/presentation/requests/widgets/company_request_skeleton_dummies.dart';

void main() {
  test('contactRequest dummy has populated fields and null candidate', () {
    const req = CompanyRequestSkeletonDummies.contactRequest;
    expect(req.name, isNotEmpty);
    expect(req.profession, isNotEmpty);
    expect(req.code, isNotEmpty);
    expect(req.candidate, isNull);
    expect(CompanyRequestSkeletonDummies.contactRequestList(), hasLength(4));
  });
}
