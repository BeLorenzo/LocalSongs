import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:localsongs/models/song_model.dart';

void main() {
  group('SongModel Tests', () {
    test('Dovrebbe parsare correttamente i nomi file "Artista - Titolo"', () {
      final file = File('/storage/emulated/0/Music/Queen - Bohemian Rhapsody.mp3');
      final song = SongModel.fromFile(file);

      expect(song.artist, 'Queen');
      expect(song.title, 'Bohemian Rhapsody');
      expect(song.path, file.path);
    });

    test('Dovrebbe gestire nomi file senza artista esplicito', () {
      final file = File('/storage/emulated/0/Music/Track_Number_One.mp3');
      final song = SongModel.fromFile(file);

      expect(song.artist, '');
      expect(SongModel.isUnknownArtist(song.artist), isTrue);
      expect(SongModel.isUnknownArtist('Artista sconosciuto'), isTrue);
      expect(SongModel.isUnknownArtist('Unknown Artist'), isTrue);
      expect(SongModel.isUnknownArtist('Queen'), isFalse);
      expect(song.title, 'Track Number One');
    });

    test('Clean Titles: pulizia tag spazzatura da YouTube/downloader', () {
      expect(
        SongModel.cleanSongTitle('yt1s.com - Imagine Dragons - Believer [Official Video]'),
        'Imagine Dragons - Believer',
      );
      expect(
        SongModel.cleanSongTitle('The Weeknd - Blinding Lights (Lyrics)'),
        'The Weeknd - Blinding Lights',
      );
      expect(
        SongModel.cleanSongTitle('[SPOTIFY-DOWNLOADER.COM] Coldplay - Viva La Vida [HQ]'),
        'Coldplay - Viva La Vida',
      );
      expect(
        SongModel.cleanSongTitle('Queen - Another One Bites The Dust (Remastered 2011)'),
        'Queen - Another One Bites The Dust',
      );
    });

    test('displayTitle rispetta il flag cleanTitlesEnabled', () {
      const song = SongModel(
        id: '1',
        title: 'Coldplay - Yellow [Official Video]',
        artist: 'Coldplay',
        album: 'Parachutes',
        path: '/yellow.mp3',
      );

      expect(song.displayTitle(false), 'Coldplay - Yellow [Official Video]');
      expect(song.displayTitle(true), 'Coldplay - Yellow');
    });

    test('fileSizeFormatted formatta correttamente sconosciuta, KB e MB', () {
      const songUnknown = SongModel(
        id: '0',
        title: 'T0',
        artist: 'A0',
        album: 'Al0',
        path: '/p0.mp3',
        fileSize: 0,
      );
      expect(songUnknown.fileSizeFormatted, 'Unknown size');

      const songSmall = SongModel(
        id: '1',
        title: 'T1',
        artist: 'A1',
        album: 'Al1',
        path: '/p1.mp3',
        fileSize: 512 * 1024,
      );
      expect(songSmall.fileSizeFormatted, '512.0 KB');

      const songBig = SongModel(
        id: '2',
        title: 'T2',
        artist: 'A2',
        album: 'Al2',
        path: '/p2.mp3',
        fileSize: 5 * 1024 * 1024,
      );
      expect(songBig.fileSizeFormatted, '5.00 MB');
    });

    test('Serializzazione e deserializzazione JSON', () {
      const song = SongModel(
        id: 'test_path',
        title: 'Canzone Test',
        artist: 'Artista Test',
        album: 'Album Test',
        path: '/path/test.mp3',
        durationMs: 185000,
        dateModifiedMs: 1700000000000,
        fileSize: 4096,
        fileExtension: '.mp3',
      );

      final json = song.toJson();
      final fromJson = SongModel.fromJson(json);

      expect(fromJson.title, song.title);
      expect(fromJson.artist, song.artist);
      expect(fromJson.album, song.album);
      expect(fromJson.path, song.path);
      expect(fromJson.durationMs, 185000);
      expect(fromJson.dateModifiedMs, 1700000000000);
      expect(fromJson.fileSize, 4096);
      expect(fromJson.fileExtension, '.mp3');
    });

    test('Uguaglianza e hashCode basati sul percorso file', () {
      const a = SongModel(
        id: '1',
        title: 'Title A',
        artist: 'Artist A',
        album: 'Album',
        path: '/music/song.mp3',
      );
      const b = SongModel(
        id: '2',
        title: 'Title B',
        artist: 'Artist B',
        album: 'Other',
        path: '/music/song.mp3',
      );
      const c = SongModel(
        id: '3',
        title: 'Title A',
        artist: 'Artist A',
        album: 'Album',
        path: '/music/other.mp3',
      );

      expect(a, equals(b));
      expect(a.hashCode, equals(b.hashCode));
      expect(a, isNot(equals(c)));
    });
  });
}
