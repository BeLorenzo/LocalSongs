import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/song_model.dart';
import '../../services/audio_handler.dart';
import '../../services/settings_service.dart';
import '../../services/storage_service.dart';
import '../widgets/mini_player.dart';
import '../widgets/song_tile.dart';

class PlaylistDetailScreen extends StatefulWidget {
  final String title;
  final List<SongModel> songs;
  final String? playlistId;
  final MusicAudioHandler audioHandler;
  final StorageService storageService;
  final SettingsService settingsService;
  final VoidCallback onPlaylistUpdated;

  const PlaylistDetailScreen({
    super.key,
    required this.title,
    required this.songs,
    this.playlistId,
    required this.audioHandler,
    required this.storageService,
    required this.settingsService,
    required this.onPlaylistUpdated,
  });

  @override
  State<PlaylistDetailScreen> createState() => _PlaylistDetailScreenState();
}

class _PlaylistDetailScreenState extends State<PlaylistDetailScreen> {
  late List<SongModel> _currentSongs;

  @override
  void initState() {
    super.initState();
    _currentSongs = List.from(widget.songs);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return ListenableBuilder(
      listenable: widget.settingsService,
      builder: (context, _) {
        final accentColor = widget.settingsService.accentColor;
        final bgColor = widget.settingsService.backgroundColor;

        return Scaffold(
          backgroundColor: bgColor,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            title: Text(widget.title, style: const TextStyle(color: Colors.white)),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      l10n.songsCount(_currentSongs.length),
                      style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                    if (_currentSongs.isNotEmpty)
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: accentColor,
                              foregroundColor: Colors.black,
                            ),
                            icon: const Icon(Icons.play_arrow_rounded),
                            label: Text(l10n.play),
                            onPressed: () {
                              widget.audioHandler.playSongList(_currentSongs, 0);
                            },
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: Icon(Icons.shuffle_rounded, color: accentColor),
                            tooltip: l10n.shuffle,
                            onPressed: () {
                              widget.audioHandler.playShuffled(_currentSongs);
                            },
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              Expanded(
                child: _currentSongs.isEmpty
                    ? Center(
                        child: Text(
                          l10n.noSongsInPlaylist,
                          style: const TextStyle(color: Colors.grey),
                        ),
                      )
                    : StreamBuilder<PlaybackState>(
                        stream: widget.audioHandler.playbackState,
                        builder: (context, playSnapshot) {
                          final isPlayingAudio = playSnapshot.data?.playing ?? false;
                          return StreamBuilder<MediaItem?>(
                            stream: widget.audioHandler.mediaItem,
                            builder: (context, mediaSnapshot) {
                              final currentMediaId = mediaSnapshot.data?.id;
                              return ListView.builder(
                                itemCount: _currentSongs.length,
                                itemBuilder: (context, index) {
                                  final song = _currentSongs[index];
                                  final isCurrent = currentMediaId == song.path;

                                  return SongTile(
                                    song: song,
                                    isPlaying: isCurrent,
                                    isPlayingAudio: isPlayingAudio,
                                    storageService: widget.storageService,
                                    cleanTitlesEnabled: widget.settingsService.cleanTitlesEnabled,
                                    onTap: () {
                                      widget.audioHandler.playSongList(_currentSongs, index);
                                    },
                                    onStateChanged: () {
                                      setState(() {});
                                      widget.onPlaylistUpdated();
                                    },
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),
              ),
              MiniPlayer(
                audioHandler: widget.audioHandler,
                storageService: widget.storageService,
                settingsService: widget.settingsService,
              ),
            ],
          ),
        );
      },
    );
  }
}
