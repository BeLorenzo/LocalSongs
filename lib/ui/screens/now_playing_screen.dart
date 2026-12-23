import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/song_model.dart';
import '../../services/audio_handler.dart';
import '../../services/settings_service.dart';
import '../../services/storage_service.dart';
import '../widgets/artwork_widget.dart';
import '../widgets/queue_bottom_sheet.dart';
import '../widgets/sleep_timer_dialog.dart';
import '../widgets/wavy_seek_bar.dart';
import 'car_mode_screen.dart';

class NowPlayingScreen extends StatefulWidget {
  final MusicAudioHandler audioHandler;
  final StorageService storageService;
  final SettingsService? settingsService;

  const NowPlayingScreen({
    super.key,
    required this.audioHandler,
    required this.storageService,
    this.settingsService,
  });

  @override
  State<NowPlayingScreen> createState() => _NowPlayingScreenState();
}

class _NowPlayingScreenState extends State<NowPlayingScreen> {
  double _dragDistance = 0;

  String _formatDuration(Duration? duration) {
    if (duration == null) return '--:--';
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
    final hours = duration.inHours > 0 ? '${duration.inHours}:' : '';
    return '$hours$minutes:$seconds';
  }

  Widget _buildSeekStepIcon(int seconds, {required bool isForward}) {
    switch (seconds) {
      case 5:
        return Icon(
          isForward ? Icons.forward_5_rounded : Icons.replay_5_rounded,
          color: Colors.white70,
          size: 26,
        );
      case 10:
        return Icon(
          isForward ? Icons.forward_10_rounded : Icons.replay_10_rounded,
          color: Colors.white70,
          size: 26,
        );
      case 30:
        return Icon(
          isForward ? Icons.forward_30_rounded : Icons.replay_30_rounded,
          color: Colors.white70,
          size: 26,
        );
      default:
        return SizedBox(
          width: 26,
          height: 26,
          child: Stack(
            alignment: Alignment.center,
            children: [
              isForward
                  ? Transform.flip(
                      flipX: true,
                      child: const Icon(Icons.replay_rounded, color: Colors.white70, size: 26),
                    )
                  : const Icon(Icons.replay_rounded, color: Colors.white70, size: 26),
              Positioned(
                top: 10,
                child: Text(
                  '$seconds',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 8.5,
                    fontWeight: FontWeight.bold,
                    height: 1,
                  ),
                ),
              ),
            ],
          ),
        );
    }
  }

  void _showOptionsMenu(BuildContext context, MediaItem? mediaItem) {
    final l10n = AppLocalizations.of(context);
    final accentColor = widget.settingsService?.accentColor ?? const Color(0xFF1DB954);
    final surfaceColor = widget.settingsService?.surfaceColor ?? const Color(0xFF1E1E1E);

    showModalBottomSheet(
      context: context,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        final rawTitle = mediaItem == null || mediaItem.title.isEmpty
            ? l10n.untitledTrack
            : mediaItem.title;
        final artistText = SongModel.isUnknownArtist(mediaItem?.artist)
            ? l10n.unknownArtist
            : mediaItem!.artist!;
        final albumText = (mediaItem?.album ?? '').isEmpty ? l10n.unknownAlbum : mediaItem!.album!;

        return SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.symmetric(vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // CAR MODE
                ListTile(
                  leading: Icon(Icons.directions_car_rounded, color: accentColor),
                  title: Text(l10n.carModeTitle, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(
                    l10n.carModeShortSubtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    if (widget.settingsService != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CarModeScreen(
                            audioHandler: widget.audioHandler,
                            storageService: widget.storageService,
                            settingsService: widget.settingsService!,
                          ),
                        ),
                      );
                    }
                  },
                ),
                // SYSTEM EQUALIZER
                ListTile(
                  leading: Icon(Icons.equalizer_rounded, color: accentColor),
                  title: Text(
                    l10n.systemEqualizerTitle,
                    style: const TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    l10n.systemEqualizerShortSubtitle,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () async {
                    final messenger = ScaffoldMessenger.of(context);
                    Navigator.pop(ctx);
                    final ok = await widget.audioHandler.openSystemEqualizer();
                    if (!ok) {
                      messenger.showSnackBar(
                        SnackBar(content: Text(l10n.systemEqualizerUnavailable)),
                      );
                    }
                  },
                ),
                // SHARE AUDIO FILE
                if (mediaItem != null)
                  ListTile(
                    leading: Icon(Icons.share_rounded, color: accentColor),
                    title: Text(l10n.shareAudioFile, style: const TextStyle(color: Colors.white)),
                    subtitle: Text(
                      l10n.shareAudioSubtitle,
                      style: const TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                    onTap: () {
                      Navigator.pop(ctx);
                      Share.shareXFiles(
                        [XFile(mediaItem.id)],
                        text: l10n.shareTrackMessage(rawTitle),
                      );
                    },
                  ),
                // SLEEP TIMER
                ListTile(
                  leading: Icon(Icons.timer_outlined, color: accentColor),
                  title: Text(l10n.sleepTimerTitle, style: const TextStyle(color: Colors.white)),
                  subtitle: widget.audioHandler.sleepTimerEndTime != null
                      ? Text(
                          l10n.sleepTimerActive(
                            widget.audioHandler.sleepTimerEndTime!
                                    .difference(DateTime.now())
                                    .inMinutes +
                                1,
                          ),
                          style: TextStyle(color: accentColor, fontSize: 12),
                        )
                      : Text(
                          l10n.sleepTimerOff,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                  onTap: () {
                    Navigator.pop(ctx);
                    SleepTimerDialog.show(
                      context,
                      audioHandler: widget.audioHandler,
                    );
                  },
                ),
                // PLAYBACK QUEUE
                ListTile(
                  leading: const Icon(Icons.queue_music_rounded, color: Colors.white70),
                  title: Text(l10n.playbackQueueTitle, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(
                    l10n.queueSongsCount(widget.audioHandler.queue.value.length),
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    QueueBottomSheet.show(
                      context,
                      audioHandler: widget.audioHandler,
                      settingsService: widget.settingsService,
                    );
                  },
                ),
                // FILE DETAILS
                ListTile(
                  leading: const Icon(Icons.info_outline_rounded, color: Colors.white70),
                  title: Text(l10n.trackDetails, style: const TextStyle(color: Colors.white)),
                  subtitle: Text(
                    mediaItem?.id ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  onTap: () {
                    Navigator.pop(ctx);
                    showDialog(
                      context: context,
                      builder: (dCtx) => AlertDialog(
                        backgroundColor: const Color(0xFF282828),
                        title: Text(
                          l10n.fileInformationTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        content: Text(
                          l10n.fileInfoSummary(
                            rawTitle,
                            artistText,
                            albumText,
                            _formatDuration(mediaItem?.duration),
                            mediaItem?.id ?? '',
                          ),
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dCtx),
                            child: Text(l10n.ok, style: TextStyle(color: accentColor)),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = widget.settingsService;

    Widget buildScreen() {
      final accentColor = settings?.accentColor ?? const Color(0xFF1DB954);
      final bgColor = settings?.backgroundColor ?? const Color(0xFF121212);
      final isWavy = settings?.isWavySeekBar ?? true;
      final cleanTitles = settings?.cleanTitlesEnabled ?? true;
      final seekStep = settings?.seekStepSeconds ?? 10;

      return StreamBuilder<MediaItem?>(
        stream: widget.audioHandler.mediaItem,
        builder: (context, itemSnapshot) {
          final mediaItem = itemSnapshot.data;
          final isFav = mediaItem != null && widget.storageService.isFavorite(mediaItem.id);
          final rawTitle = mediaItem == null
              ? l10n.noTrackPlaying
              : (mediaItem.title.isEmpty ? l10n.untitledTrack : mediaItem.title);
          final title = cleanTitles ? SongModel.cleanSongTitle(rawTitle) : rawTitle;
          final artistText = SongModel.isUnknownArtist(mediaItem?.artist)
              ? l10n.unknownArtist
              : mediaItem!.artist!;
          final album = (mediaItem?.album ?? '').isEmpty ? l10n.localLibrary : mediaItem!.album!;
          final ambientColor = ArtworkWidget.paletteFor(title, mediaItem?.artist ?? '').first;

          return AnimatedContainer(
            duration: const Duration(milliseconds: 450),
            curve: Curves.easeOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  ambientColor.withValues(alpha: 0.42),
                  bgColor,
                  bgColor,
                ],
                stops: const [0.0, 0.55, 1.0],
              ),
            ),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 36, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Column(
                  children: [
                    Text(
                      l10n.nowPlayingHeader,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      album,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                centerTitle: true,
                actions: [
                  if (widget.settingsService != null)
                    IconButton(
                      icon: const Icon(Icons.directions_car_rounded, color: Colors.white),
                      tooltip: l10n.carModeTooltip,
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => CarModeScreen(
                              audioHandler: widget.audioHandler,
                              storageService: widget.storageService,
                              settingsService: widget.settingsService!,
                            ),
                          ),
                        );
                      },
                    ),
                  IconButton(
                    icon: const Icon(Icons.more_vert_rounded, color: Colors.white),
                    onPressed: () => _showOptionsMenu(context, mediaItem),
                  ),
                ],
              ),
              body: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // --- ARTWORK WITH SWIPE GESTURES ---
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onHorizontalDragStart: (_) {
                          _dragDistance = 0;
                        },
                        onHorizontalDragUpdate: (details) {
                          _dragDistance += details.primaryDelta ?? 0;
                        },
                        onHorizontalDragEnd: (details) {
                          final v = details.primaryVelocity ?? 0;
                          if (_dragDistance < -45 || v < -200) {
                            widget.audioHandler.skipToNext();
                          } else if (_dragDistance > 45 || v > 200) {
                            widget.audioHandler.skipToPrevious();
                          }
                          _dragDistance = 0;
                        },
                        child: Hero(
                          tag: 'current_artwork',
                          child: AspectRatio(
                            aspectRatio: 1.0,
                            child: ArtworkWidget(
                              title: title,
                              artist: mediaItem?.artist ?? '',
                              size: double.infinity,
                              borderRadius: 20,
                              isLarge: true,
                            ),
                          ),
                        ),
                      ),

                      // --- TRACK INFO & FAVORITE ---
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  title,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  artistText,
                                  style: const TextStyle(
                                    color: Colors.grey,
                                    fontSize: 15,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                              color: isFav ? accentColor : Colors.white60,
                              size: 28,
                            ),
                            onPressed: () async {
                              if (mediaItem != null) {
                                await widget.storageService.toggleFavorite(mediaItem.id);
                                setState(() {});
                              }
                            },
                          ),
                        ],
                      ),

                      // --- SEEKBAR ---
                      StreamBuilder<PlaybackState>(
                        stream: widget.audioHandler.playbackState,
                        builder: (context, stateSnapshot) {
                          final isPlaying = stateSnapshot.data?.playing ?? false;

                          return StreamBuilder<Duration>(
                            stream: widget.audioHandler.player.positionStream,
                            builder: (context, posSnapshot) {
                              final position = posSnapshot.data ?? Duration.zero;
                              final duration = widget.audioHandler.player.duration ?? Duration.zero;

                              return Column(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                    child: isWavy
                                        ? WavySeekBar(
                                            position: position,
                                            duration: duration,
                                            isPlaying: isPlaying,
                                            accentColor: accentColor,
                                            onSeek: (pos) => widget.audioHandler.seek(pos),
                                          )
                                        : SliderTheme(
                                            data: SliderTheme.of(context).copyWith(
                                              activeTrackColor: accentColor,
                                              inactiveTrackColor: Colors.white24,
                                              thumbColor: Colors.white,
                                              overlayColor: accentColor.withAlpha(50),
                                              thumbShape: const RoundSliderThumbShape(
                                                enabledThumbRadius: 6,
                                              ),
                                              trackHeight: 4,
                                            ),
                                            child: Slider(
                                              value: duration.inMilliseconds > 0
                                                  ? position.inMilliseconds
                                                      .clamp(0, duration.inMilliseconds)
                                                      .toDouble()
                                                  : 0.0,
                                              max: duration.inMilliseconds > 0
                                                  ? duration.inMilliseconds.toDouble()
                                                  : 1.0,
                                              onChanged: (val) {
                                                widget.audioHandler
                                                    .seek(Duration(milliseconds: val.toInt()));
                                              },
                                            ),
                                          ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          _formatDuration(position),
                                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                                        ),
                                        Text(
                                          _formatDuration(duration),
                                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),

                      // --- PLAYBACK CONTROLS ---
                      StreamBuilder<PlaybackState>(
                        stream: widget.audioHandler.playbackState,
                        builder: (context, stateSnapshot) {
                          final playbackState = stateSnapshot.data;
                          final isPlaying = playbackState?.playing ?? false;
                          final repeatMode =
                              playbackState?.repeatMode ?? AudioServiceRepeatMode.none;
                          final isShuffle = widget.audioHandler.isShuffleActive;

                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              IconButton(
                                icon: Icon(
                                  Icons.shuffle_rounded,
                                  color: isShuffle ? accentColor : Colors.white38,
                                  size: 26,
                                ),
                                tooltip: l10n.shuffleNoRepeatTooltip,
                                onPressed: () => widget.audioHandler.toggleShuffleMode(),
                              ),
                              IconButton(
                                icon: _buildSeekStepIcon(seekStep, isForward: false),
                                tooltip: l10n.rewindSecondsTooltip(seekStep),
                                onPressed: () => widget.audioHandler.seekRelative(-seekStep),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.skip_previous_rounded,
                                  color: Colors.white,
                                  size: 40,
                                ),
                                onPressed: () => widget.audioHandler.skipToPrevious(),
                              ),
                              Container(
                                width: 68,
                                height: 68,
                                decoration: BoxDecoration(
                                  color: accentColor,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: accentColor.withAlpha(80),
                                      blurRadius: 16,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: IconButton(
                                  icon: Icon(
                                    isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                                    color: Colors.black,
                                    size: 36,
                                  ),
                                  onPressed: () {
                                    if (isPlaying) {
                                      widget.audioHandler.pause();
                                    } else {
                                      widget.audioHandler.play();
                                    }
                                  },
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.skip_next_rounded,
                                  color: Colors.white,
                                  size: 40,
                                ),
                                onPressed: () => widget.audioHandler.skipToNext(),
                              ),
                              IconButton(
                                icon: _buildSeekStepIcon(seekStep, isForward: true),
                                tooltip: l10n.forwardSecondsTooltip(seekStep),
                                onPressed: () => widget.audioHandler.seekRelative(seekStep),
                              ),
                              IconButton(
                                icon: Icon(
                                  repeatMode == AudioServiceRepeatMode.one
                                      ? Icons.repeat_one_rounded
                                      : Icons.repeat_rounded,
                                  color: repeatMode != AudioServiceRepeatMode.none
                                      ? accentColor
                                      : Colors.white38,
                                  size: 26,
                                ),
                                tooltip: l10n.repeatModeTooltip,
                                onPressed: () => widget.audioHandler.toggleLoopMode(),
                              ),
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    }

    if (settings != null) {
      return ListenableBuilder(
        listenable: settings,
        builder: (context, _) => buildScreen(),
      );
    }
    return buildScreen();
  }
}
