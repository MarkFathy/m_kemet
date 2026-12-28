import 'package:flutter_test/flutter_test.dart';
import 'package:m_kemet/core/services/cache_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await CacheStorage.init(await SharedPreferences.getInstance());
  });

  setUp(() async {
    await CacheStorage.deleteAll();
  });

  group('CacheStorage', () {
    test('writes and reads String, int, double, bool, and List<String>', () async {
      await CacheStorage.write('str', 'hello');
      await CacheStorage.write('num', 42);
      await CacheStorage.write('dbl', 3.14);
      await CacheStorage.write('flag', true);
      await CacheStorage.write('list', ['a', 'b']);

      expect(CacheStorage.read('str'), 'hello');
      expect(CacheStorage.read('num'), 42);
      expect(CacheStorage.read('dbl'), 3.14);
      expect(CacheStorage.read('flag'), true);
      expect(CacheStorage.read('list'), ['a', 'b']);
    });

    test('writes and decodes Map<String, dynamic> when isDecoded is true', () async {
      await CacheStorage.write('user', {'id': 1, 'name': 'Kemet'});

      expect(CacheStorage.read('user', isDecoded: true), {'id': 1, 'name': 'Kemet'});
      expect(CacheStorage.read('missing', isDecoded: true), isNull);
    });

    test('returns null when isDecoded is true on invalid JSON', () async {
      await CacheStorage.write('bad_json', 'not-json');
      expect(CacheStorage.read('bad_json', isDecoded: true), isNull);
    });

    test('delete removes a single key and deleteAll clears all keys', () async {
      await CacheStorage.write('k1', 'v1');
      await CacheStorage.write('k2', 'v2');

      await CacheStorage.delete('k1');
      expect(CacheStorage.read('k1'), isNull);
      expect(CacheStorage.read('k2'), 'v2');

      await CacheStorage.deleteAll();
      expect(CacheStorage.read('k2'), isNull);
    });

    test('init can be called twice without throwing LateInitializationError', () async {
      final prefs = await SharedPreferences.getInstance();
      await expectLater(CacheStorage.init(prefs), completes);
    });

    test('write throws ArgumentError for unsupported value types', () async {
      await expectLater(
        CacheStorage.write('unsupported', Object()),
        throwsArgumentError,
      );
    });
  });
}
