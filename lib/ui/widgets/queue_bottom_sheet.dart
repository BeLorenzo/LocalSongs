import 'package:audio_service/audio_service.dart';
import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/song_model.dart';
import '../../services/audio_handler.dart';
import '../../services/settings_service.dart';
import 'animated_equalizer.dart';
import 'artwork_widget.dart';

class QueueBottomSheet extends StatelessWidget {
  final MusicAudioHandler audioHandler;
  final SettingsService? settingsService;

  const QueueBottomSheet({
    super.key,
    required this.audioHandler,
    this.settingsService,
  });

  static Future<void> show(
    BuildContext context, {
    required MusicAudioHandler audioHandler,
    SettingsService? settingsService,
  }) {
    final surfaceColor = settingsService?.surfaceColor ?? const Color(0xFF1E1E1E);

    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => QueueBottomSheet(
        audioHandler: audioHandler,
        settingsService: settingsService,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accentColor = settingsService?.accentColor ?? const Color(0xFF1DB954);

    return DraggableScrollableSheet(
      initialChildSize: 0.7,
      minChildSize: 0.4,
      maxChildSize: 0.95,
      expand: false,
      builder: (sheetContext, scrollController) {
        return StreamBuilder<List<MediaItem>>(
          stream: audioHandler.queue,
          builder: (context, queueSnapshot) {
            final queue = queueSnapshot.data ?? [];
            final currentId = audioHandler.mediaItem.value?.id;

            return StreamBuilder<PlaybackState>(
              stream: audioHandler.playbackState,
              builder: (context, stateSnapshot) {
                final isPlayingAudio = stateSnapshot.data?.playing ?? false;

                return Column(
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
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            l10n.playbackQueueTitle,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            l10n.songsCount(queue.length),
                            style: const TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.white24),
                    Expanded(
                      child: ReorderableListView.builder(
                        scrollController: scrollController,
                        buildDefaultDragHandles: false,
                        itemCount: queue.length,
                        onReorder: (oldIndex, newIndex) {
                          audioHandler.reorderQueue(oldIndex, newIndex);
                        },
                        itemBuilder: (context, i) {
                          final item = queue[i];
                          final isCurrent = item.id == currentId;
                          final rawTitle = item.title.isEmpty ? l10n.untitledTrack : item.title;
                          final cleanTitle = settingsService?.cleanTitlesEnabled ?? true
                              ? SongModel.cleanSongTitle(rawTitle)
                              : rawTitle;
                          final artistText = SongModel.isUnknownArtist(item.artist)
                              ? l10n.unknownArtist
                              : item.artist!;

                          return ListTile(
                            key: ValueKey('queue_item_${item.id}_$i'),
                            leading: ArtworkWidget(
                              title: cleanTitle,
                              artist: item.artist ?? '',
                              size: 40,
                              borderRadius: 6,
                            ),
                            title: Text(
                              cleanTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: isCurrent ? accentColor : Colors.white,
                                fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                            subtitle: Text(
                              artistText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.grey, fontSize: 12),
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (isCurrent)
                                  Padding(
                                    padding: const EdgeInsets.only(right: 8.0),
                                    child: AnimatedEqualizerBars(
                                      isPlaying: isPlayingAudio,
                                      color: accentColor,
                                      size: 16,
                                    ),
                                  ),
                                IconButton(
                                  icon: const Icon(
                                    Icons.close_rounded,
                                    color: Colors.white38,
                                    size: 20,
                                  ),
                                  tooltip: l10n.removeFromQueueTooltip,
                                  onPressed: () {
                                    audioHandler.removeFromQueue(i);
                                  },
                                ),
                                ReorderableDragStartListener(
                                  index: i,
                                  child: const Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 4.0),
                                    child: Icon(
                                      Icons.drag_handle_rounded,
                                      color: Colors.white38,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            onTap: () {
                              audioHandler.skipToQueueItem(i);
                            },
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
            );
          },
        );
      },
    );
  }
}
