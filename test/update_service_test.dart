import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/services/update_service.dart';

void main() {
  group('UpdateService.isNewer', () {
    test('rileva correttamente incrementi major, minor e patch', () {
      expect(UpdateService.isNewer('2.0.0', '1.9.9'), isTrue);
      expect(UpdateService.isNewer('1.2.0', '1.1.9'), isTrue);
      expect(UpdateService.isNewer('1.0.6', '1.0.5'), isTrue);
    });

    test('gestisce prefissi v/V, build metadata e suffissi pre-release', () {
      expect(UpdateService.isNewer('v2.0.0', '1.0.5'), isTrue);
      expect(UpdateService.isNewer('V1.0.6', '1.0.5+6'), isTrue);
      expect(UpdateService.isNewer('1.0.6-beta', '1.0.5'), isTrue);
    });

    test('restituisce false per versioni uguali o precedenti', () {
      expect(UpdateService.isNewer('1.0.5', '1.0.5'), isFalse);
      expect(UpdateService.isNewer('v1.0.5', '1.0.5+6'), isFalse);
      expect(UpdateService.isNewer('1.0.4', '1.0.5'), isFalse);
      expect(UpdateService.isNewer('0.9.9', '1.0.0'), isFalse);
    });

    test('gestisce stringhe corte o malformate senza eccezioni', () {
      expect(UpdateService.isNewer('2', '1.0.0'), isTrue);
      expect(UpdateService.isNewer('invalid', '1.0.0'), isFalse);
    });
  });

  group('UpdateInfo JSON', () {
    test('serializza e deserializza correttamente tutti i campi', () {
      const info = UpdateInfo(
        hasUpdate: true,
        currentVersion: '1.0.5',
        latestVersion: '2.0.0',
        releaseUrl: 'https://github.com/BeLorenzo/LocalSongs/releases/tag/v2.0.0',
        apkDownloadUrl: 'https://github.com/BeLorenzo/LocalSongs/releases/download/v2.0.0/app-release.apk',
        releaseNotes: 'Major release',
      );

      final restored = UpdateInfo.fromJson(info.toJson());
      expect(restored.hasUpdate, isTrue);
      expect(restored.currentVersion, '1.0.5');
      expect(restored.latestVersion, '2.0.0');
      expect(restored.releaseUrl, info.releaseUrl);
      expect(restored.apkDownloadUrl, info.apkDownloadUrl);
      expect(restored.releaseNotes, 'Major release');
    });
  });
}
