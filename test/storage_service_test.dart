import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/models/playlist_model.dart';
import 'package:localsongs/models/song_model.dart';
import 'package:localsongs/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('StorageService.formatBytes', () {
    test('formatta correttamente 0, B, KB, MB, GB', () {
      expect(StorageService.formatBytes(0), '0 B');
      expect(StorageService.formatBytes(500), '500 B');
      expect(StorageService.formatBytes(2048), '2.0 KB');
      expect(StorageService.formatBytes(15 * 1024 * 1024), '15.0 MB');
      expect(StorageService.formatBytes((3.5 * 1024 * 1024 * 1024).toInt()), '3.50 GB');
    });
  });

  group('StorageService.sortSongs', () {
    const songs = [
      SongModel(
        id: '1',
        title: 'Zeppelin',
        artist: 'Charlie',
        album: 'A',
        path: '/1.mp3',
        dateModifiedMs: 2000,
      ),
      SongModel(
        id: '2',
        title: 'Alpha',
        artist: 'Bravo',
        album: 'A',
        path: '/2.mp3',
        dateModifiedMs: 3000,
      ),
      SongModel(
        id: '3',
        title: 'Beta',
        artist: 'Bravo',
        album: 'A',
        path: '/3.mp3',
        dateModifiedMs: 3000,
      ),
      SongModel(
        id: '4',
        title: 'Gamma',
        artist: 'Alpha',
        album: 'A',
        path: '/4.mp3',
        dateModifiedMs: 1000,
      ),
    ];

    test('newestFirst ordina per data decrescente e poi titolo A-Z', () {
      final sorted = StorageService.sortSongs(songs, SongSortOrder.newestFirst);
      expect(sorted.map((s) => s.title).toList(), ['Alpha', 'Beta', 'Zeppelin', 'Gamma']);
    });

    test('oldestFirst ordina per data crescente e poi titolo A-Z', () {
      final sorted = StorageService.sortSongs(songs, SongSortOrder.oldestFirst);
      expect(sorted.map((s) => s.title).toList(), ['Gamma', 'Zeppelin', 'Alpha', 'Beta']);
    });

    test('titleAsc ordina alfabeticamente A-Z', () {
      final sorted = StorageService.sortSongs(songs, SongSortOrder.titleAsc);
      expect(sorted.map((s) => s.title).toList(), ['Alpha', 'Beta', 'Gamma', 'Zeppelin']);
    });

    test('titleDesc ordina alfabeticamente Z-A', () {
      final sorted = StorageService.sortSongs(songs, SongSortOrder.titleDesc);
      expect(sorted.map((s) => s.title).toList(), ['Zeppelin', 'Gamma', 'Beta', 'Alpha']);
    });

    test('artistAsc ordina per artista A-Z e poi titolo A-Z', () {
      final sorted = StorageService.sortSongs(songs, SongSortOrder.artistAsc);
      expect(sorted.map((s) => s.title).toList(), ['Gamma', 'Alpha', 'Beta', 'Zeppelin']);
    });
  });

  group('StorageService CRUD & Stats', () {
    late StorageService storage;

    setUp(() async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      storage = StorageService(prefs);
    });

    test('gestisce cartelle, preferiti e playlist', () async {
      await storage.addFolder('/music/rock');
      await storage.addFolder('/music/rock');
      await storage.addFolder('/music/jazz');
      expect(storage.getFolders(), ['/music/rock', '/music/jazz']);

      await storage.removeFolder('/music/jazz');
      expect(storage.getFolders(), ['/music/rock']);

      expect(storage.isFavorite('/music/rock/a.mp3'), isFalse);
      await storage.toggleFavorite('/music/rock/a.mp3');
      expect(storage.isFavorite('/music/rock/a.mp3'), isTrue);
      await storage.toggleFavorite('/music/rock/a.mp3');
      expect(storage.isFavorite('/music/rock/a.mp3'), isFalse);

      const pl = PlaylistModel(id: 'pl1', name: 'Workout', songPaths: ['/a.mp3']);
      await storage.savePlaylist(pl);
      await storage.addSongToPlaylist('pl1', '/b.mp3');
      await storage.addSongToPlaylist('pl1', '/b.mp3');
      expect(storage.getPlaylists().single.songPaths, ['/a.mp3', '/b.mp3']);

      await storage.removeSongFromPlaylist('pl1', '/a.mp3');
      expect(storage.getPlaylists().single.songPaths, ['/b.mp3']);

      final stats = storage.getLibraryStats([
        const SongModel(
          id: '1',
          title: 'S1',
          artist: 'A1',
          album: 'Al',
          path: '/b.mp3',
          fileSize: 2048,
        ),
      ]);
      expect(stats.totalSongs, 1);
      expect(stats.totalBytes, 2048);
      expect(stats.formattedSize, '2.0 KB');
      expect(stats.totalPlaylists, 1);
      expect(stats.totalFolders, 1);

      await storage.deletePlaylist('pl1');
      expect(storage.getPlaylists(), isEmpty);
    });

    test('scanConfiguredFolders legge file audio nell\'isolate e applica il filtro byte', () async {
      final tempDir = Directory.systemTemp.createTempSync('localsongs_test_');
      addTearDown(() {
        if (tempDir.existsSync()) {
          tempDir.deleteSync(recursive: true);
        }
      });

      final bigMp3 = File('${tempDir.path}${Platform.pathSeparator}Artist - Big Track.mp3');
      final smallMp3 = File('${tempDir.path}${Platform.pathSeparator}Artist - Short Note.mp3');
      final noteTxt = File('${tempDir.path}${Platform.pathSeparator}notes.txt');

      bigMp3.writeAsBytesSync(List<int>.filled(250 * 1024, 0));
      smallMp3.writeAsBytesSync(List<int>.filled(10 * 1024, 0));
      noteTxt.writeAsStringSync('not an audio file');

      await storage.addFolder(tempDir.path);

      final all = await storage.scanConfiguredFolders();
      expect(all.length, 2);

      final filtered = await storage.scanConfiguredFolders(minDurationSeconds: 15);
      expect(filtered.length, 1);
      expect(filtered.single.title, 'Big Track');
    });

    test('salva, legge, limita a >= 0 e cancella ultima sessione di riproduzione', () async {
      expect(storage.getLastSongPath(), isNull);
      expect(storage.getLastPositionMs(), 0);

      await storage.saveLastPlaybackState('/music/track.mp3', 42500);
      expect(storage.getLastSongPath(), '/music/track.mp3');
      expect(storage.getLastPositionMs(), 42500);

      await storage.saveLastPlaybackState('/music/track.mp3', -500);
      expect(storage.getLastPositionMs(), 0);

      await storage.clearLastPlaybackState();
      expect(storage.getLastSongPath(), isNull);
      expect(storage.getLastPositionMs(), 0);
    });
  });
}
