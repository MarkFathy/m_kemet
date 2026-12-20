import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:m_kemet/src/core/services/internet_connection_service.dart';
import 'package:m_kemet/src/core/widgets/connectivity/internet_connection_wrapper.dart';
import 'package:material_ui/material_ui.dart';

const _noInterfaceMsg = 'لا يوجد اتصال بالإنترنت — حاول مرة أخرى';
const _noAccessMsg = 'متصل بالشبكة لكن بدون إنترنت — تأكد من رصيد الباقة';
const _captiveMsg = 'الشبكة محتاجة تسجيل دخول أو الباقة منتهية — اضغط للفحص';
const _unstableMsg = 'اتصال الإنترنت ضعيف — قد يتأخر التحميل';
const _restoredMsg = 'تم استعادة الاتصال بالإنترنت';

class _FakeConnectionService implements IInternetConnectionService {
  final _stateController = StreamController<NetworkState>.broadcast(sync: true);

  int checkNowCalls = 0;

  @override
  NetworkState currentState = NetworkState.checking;

  @override
  NetworkIssue lastIssue = NetworkIssue.none;

  void emit(NetworkState state, {NetworkIssue issue = NetworkIssue.none}) {
    currentState = state;
    lastIssue = issue;
    _stateController.add(state);
  }

  @override
  Stream<NetworkState> get stateStream => _stateController.stream;

  @override
  Stream<void> get connectivityRestoredStream => const Stream.empty();

  @override
  bool get isStable => currentState == NetworkState.connected;

  @override
  Future<bool> hasConnection() async => currentState == NetworkState.connected;

  @override
  Future<void> checkNow() async => checkNowCalls++;

  @override
  void reportLatency(int ms) {}

  @override
  void reportRequestFailure() {}

  @override
  void dispose() {
    unawaited(_stateController.close());
  }
}

class _Counter extends StatefulWidget {
  const _Counter();

  @override
  State<_Counter> createState() => _CounterState();
}

class _CounterState extends State<_Counter> {
  int _count = 0;

  @override
  Widget build(BuildContext context) => TextButton(
    onPressed: () => setState(() => _count++),
    child: Text('count:$_count'),
  );
}

void main() {
  late _FakeConnectionService service;

  setUp(() {
    service = _FakeConnectionService();
  });

  tearDown(() {
    service.dispose();
  });

  Widget buildApp(Widget child) => MaterialApp(
    locale: const Locale('ar'),
    localizationsDelegates: const [
      S.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    supportedLocales: S.delegate.supportedLocales,
    home: InternetConnectionWrapper(connectionService: service, child: child),
  );

  Future<void> settleBanner(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 350));
  }

  testWidgets('cold start checking -> connected shows no banner', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    expect(find.text(_noInterfaceMsg), findsNothing);
    expect(find.text(_restoredMsg), findsNothing);

    service.emit(NetworkState.connected);
    await settleBanner(tester);

    expect(find.text(_noInterfaceMsg), findsNothing);
    expect(find.text(_restoredMsg), findsNothing);
    expect(find.text('body'), findsOneWidget);
  });

  testWidgets('noInterface shows the red offline message', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInterface);
    await settleBanner(tester);

    expect(find.text(_noInterfaceMsg), findsOneWidget);
    expect(find.byIcon(Icons.wifi_off_rounded), findsOneWidget);
  });

  testWidgets('noInternet shows the data-balance message', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInternet);
    await settleBanner(tester);

    expect(find.text(_noAccessMsg), findsOneWidget);
    expect(find.byIcon(Icons.wifi_find_rounded), findsOneWidget);
  });

  testWidgets('captivePortal shows the sign-in message', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.captivePortal);
    await settleBanner(tester);

    expect(find.text(_captiveMsg), findsOneWidget);
    expect(find.byIcon(Icons.wifi_lock_rounded), findsOneWidget);
  });

  testWidgets('unstable shows the slow-connection message', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.unstable);
    await settleBanner(tester);

    expect(find.text(_unstableMsg), findsOneWidget);
    expect(find.byIcon(Icons.wifi_protected_setup_rounded), findsOneWidget);
  });

  testWidgets('banner text updates when the issue changes', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInterface);
    await settleBanner(tester);
    expect(find.text(_noInterfaceMsg), findsOneWidget);

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInternet);
    await settleBanner(tester);

    expect(find.text(_noInterfaceMsg), findsNothing);
    expect(find.text(_noAccessMsg), findsOneWidget);
  });

  testWidgets('restored banner appears and auto-hides after 1800ms', (
    tester,
  ) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInterface);
    await settleBanner(tester);
    expect(find.text(_noInterfaceMsg), findsOneWidget);

    service.emit(NetworkState.connected);
    await settleBanner(tester);
    expect(find.text(_restoredMsg), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1800));
    await tester.pump(const Duration(milliseconds: 350));
    expect(find.text(_restoredMsg), findsNothing);
  });

  testWidgets('tapping the banner triggers checkNow', (tester) async {
    await tester.pumpWidget(buildApp(const Text('body')));

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInterface);
    await settleBanner(tester);

    await tester.tap(find.byType(InkWell));
    await tester.pump();

    expect(service.checkNowCalls, 1);
  });

  testWidgets('child state survives the banner appearing', (tester) async {
    await tester.pumpWidget(buildApp(const _Counter()));
    await tester.pumpAndSettle();

    await tester.tap(find.text('count:0'));
    await tester.pump();
    expect(find.text('count:1'), findsOneWidget);

    service.emit(NetworkState.disconnected, issue: NetworkIssue.noInterface);
    await settleBanner(tester);

    expect(find.text('count:1'), findsOneWidget);
    expect(find.text(_noInterfaceMsg), findsOneWidget);
  });
}
