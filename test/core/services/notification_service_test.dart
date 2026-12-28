import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/di/notifications_di.dart';
import 'package:m_kemet/core/navigation/named_routes.dart';
import 'package:m_kemet/core/services/notification_service.dart';
import 'package:m_kemet/core/services/session_manager.dart';

void main() {
  tearDown(() => SessionManager.updateCachedAccessToken(null));

  group('NotificationService.resolveNotificationRoute', () {
    test('returns null when logged out regardless of payload type', () {
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'contact_request'},
          isLoggedIn: false,
          userType: 'job_seeker',
        ),
        isNull,
      );
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'general'},
          isLoggedIn: false,
          userType: null,
        ),
        isNull,
      );
    });

    test(
      'routes contact_request to companyMain for employer and myContactRequests for job_seeker',
      () {
        expect(
          NotificationService.resolveNotificationRoute(
            data: const {'type': 'contact_request'},
            isLoggedIn: true,
            userType: 'employer',
          ),
          NamedRoutes.companyMain,
        );
        expect(
          NotificationService.resolveNotificationRoute(
            data: const {'type': 'request'},
            isLoggedIn: true,
            userType: 'job_seeker',
          ),
          NamedRoutes.myContactRequests,
        );
      },
    );

    test('routes non-request notifications to notifications when logged in', () {
      expect(
        NotificationService.resolveNotificationRoute(
          data: const {'type': 'system'},
          isLoggedIn: true,
          userType: 'employer',
        ),
        NamedRoutes.notifications,
      );
    });
  });

  test('refreshNotificationsIfActive is a no-op when inactive or logged out', () {
    SessionManager.updateCachedAccessToken(null);
    expect(refreshNotificationsIfActive, returnsNormally);
  });
}
