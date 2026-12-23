import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/models/playlist_model.dart';

void main() {
  group('PlaylistModel Tests', () {
    test('serializzazione e deserializzazione JSON completa', () {
      const pl = PlaylistModel(
        id: 'pl-1',
        name: 'Favorites Mix',
        songPaths: ['/music/a.mp3', '/music/b.mp3'],
      );

      final restored = PlaylistModel.fromJson(pl.toJson());
      expect(restored.id, 'pl-1');
      expect(restored.name, 'Favorites Mix');
      expect(restored.songPaths, ['/music/a.mp3', '/music/b.mp3']);
    });

    test('valori di fallback se mancano campi nel JSON', () {
      final restored = PlaylistModel.fromJson({});
      expect(restored.id, '');
      expect(restored.name, 'Playlist');
      expect(restored.songPaths, isEmpty);
    });

    test('copyWith aggiunge e rimuove brani senza mutare l\'originale', () {
      const pl = PlaylistModel(
        id: '1',
        name: 'Rock',
        songPaths: ['/path/song1.mp3'],
      );

      final withAdded = pl.copyWith(
        songPaths: [...pl.songPaths, '/path/song2.mp3'],
      );
      expect(pl.songPaths, ['/path/song1.mp3']);
      expect(withAdded.songPaths, ['/path/song1.mp3', '/path/song2.mp3']);

      final withRemoved = withAdded.copyWith(
        songPaths: withAdded.songPaths.where((p) => p != '/path/song1.mp3').toList(),
      );
      expect(withRemoved.songPaths, ['/path/song2.mp3']);
    });
  });
}
