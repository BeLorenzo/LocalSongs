import 'dart:async';
import 'package:audio_service/audio_service.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/playlist_model.dart';
import '../../models/song_model.dart';
import '../../services/audio_handler.dart';
import '../../services/car_mode_service.dart';
import '../../services/settings_service.dart';
import '../../services/storage_service.dart';
import '../widgets/mini_player.dart';
import '../widgets/song_tile.dart';
import '../widgets/update_dialog.dart';
import 'car_mode_screen.dart';
import 'playlist_detail_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final MusicAudioHandler audioHandler;
  final StorageService storageService;
  final SettingsService settingsService;

  const HomeScreen({
    super.key,
    required this.audioHandler,
    required this.storageService,
    required this.settingsService,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<SongModel> _allSongs = [];
  bool _isLoading = false;
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  late SongSortOrder _currentSortOrder;
  StreamSubscription<bool>? _carModeSub;
  bool _isCarModeOpen = false;
  bool _carModeOpenedAuto = false;
  bool _didRestoreLastSession = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _currentSortOrder = widget.storageService.getSortOrder();
    _loadMusicLibrary();

    // Listen to Android Auto / system car mode enter & exit events
    _carModeSub = CarModeService.carModeEvents.listen(
      _handleSystemCarModeChanged,
      onError: (_) {},
    );

    // Automatic update check on launch
    WidgetsBinding.instance.addPostFrameCallback((_) {
      UpdateDialog.showIfAvailable(context);
    });
  }

  void _handleSystemCarModeChanged(bool inCarMode) {
    if (!mounted) return;
    if (inCarMode && widget.settingsService.autoCarModeOnAndroidAuto && !_isCarModeOpen) {
      _isCarModeOpen = true;
      _carModeOpenedAuto = true;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CarModeScreen(
            audioHandler: widget.audioHandler,
            storageService: widget.storageService,
            settingsService: widget.settingsService,
          ),
        ),
      ).then((_) {
        _isCarModeOpen = false;
        _carModeOpenedAuto = false;
      });
    } else if (!inCarMode && _isCarModeOpen && _carModeOpenedAuto) {
      if (Navigator.of(context).canPop()) {
        Navigator.of(context).pop();
      }
    }
  }

  @override
  void dispose() {
    _carModeSub?.cancel();
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadMusicLibrary() async {
    setState(() => _isLoading = true);
    await widget.storageService.requestStoragePermissions();
    final songs = await widget.storageService.scanConfiguredFolders(
      minDurationSeconds: widget.settingsService.minDurationSeconds,
    );
    if (!mounted) return;

    setState(() {
      _allSongs = songs;
      _isLoading = false;
    });

    if (!_didRestoreLastSession &&
        songs.isNotEmpty &&
        widget.audioHandler.mediaItem.value == null) {
      _didRestoreLastSession = true;
      final lastPath = widget.storageService.getLastSongPath();
      if (lastPath != null) {
        final sorted = StorageService.sortSongs(songs, _currentSortOrder);
        final idx = sorted.indexWhere((s) => s.path == lastPath);
        if (idx >= 0) {
          final posMs = widget.storageService.getLastPositionMs();
          await widget.audioHandler.prepareSongList(
            sorted,
            idx,
            initialPosition: Duration(milliseconds: posMs),
          );
        }
      }
    }
  }

  Future<void> _pickNewFolder() async {
    final l10n = AppLocalizations.of(context);
    final hasPerm = await widget.storageService.requestStoragePermissions();
    if (!hasPerm) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.storagePermissionDenied)),
        );
      }
      return;
    }

    try {
      final selectedDirectory = await FilePicker.getDirectoryPath();
      if (selectedDirectory != null) {
        await widget.storageService.addFolder(selectedDirectory);
        await _loadMusicLibrary();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(l10n.folderAdded(selectedDirectory))),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.folderSelectError('$e'))),
        );
      }
    }
  }

  void _playSong(List<SongModel> playlist, int index) {
    widget.audioHandler.playSongList(playlist, index);
  }

  void _shuffleAll(List<SongModel> songs) {
    if (songs.isEmpty) return;
    widget.audioHandler.playShuffled(songs);
  }

  void _showSortOrderBottomSheet(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accentColor = widget.settingsService.accentColor;

    showModalBottomSheet(
      context: context,
      backgroundColor: widget.settingsService.surfaceColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Icon(Icons.sort_rounded, color: accentColor, size: 22),
                      const SizedBox(width: 10),
                      Text(
                        l10n.sortSongsBy,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white12),
                ...SongSortOrder.values.map((order) {
                  final isSelected = order == _currentSortOrder;
                  return ListTile(
                    leading: Icon(
                      isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
                      color: isSelected ? accentColor : Colors.grey,
                      size: 20,
                    ),
                    title: Text(
                      order.localizedLabel(l10n),
                      style: TextStyle(
                        color: isSelected ? accentColor : Colors.white,
                        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        fontSize: 15,
                      ),
                    ),
                    onTap: () {
                      setState(() {
                        _currentSortOrder = order;
                      });
                      widget.storageService.setSortOrder(order);
                      Navigator.pop(ctx);
                    },
                  );
                }),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openPlaylistDetail(String title, List<SongModel> songs, {String? playlistId}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaylistDetailScreen(
          title: title,
          songs: songs,
          playlistId: playlistId,
          audioHandler: widget.audioHandler,
          storageService: widget.storageService,
          settingsService: widget.settingsService,
          onPlaylistUpdated: () {
            setState(() {});
          },
        ),
      ),
    );
  }

  Future<void> _createNewPlaylistDialog() async {
    final accentColor = widget.settingsService.accentColor;
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _CreatePlaylistDialog(accentColor: accentColor),
    );
    if (name != null && name.isNotEmpty) {
      final newPl = PlaylistModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        songPaths: [],
      );
      await widget.storageService.savePlaylist(newPl);
      if (mounted) setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accentColor = widget.settingsService.accentColor;
    final bgColor = widget.settingsService.backgroundColor;

    final filteredSongs = _allSongs.where((s) {
      final q = _searchQuery.toLowerCase();
      return s.title.toLowerCase().contains(q) ||
          s.artist.toLowerCase().contains(q) ||
          s.album.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        title: const Text(
          'LocalSongs',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.sync_rounded, color: Colors.white),
            tooltip: l10n.rescanLibraryTooltip,
            onPressed: _loadMusicLibrary,
          ),
          IconButton(
            icon: const Icon(Icons.settings_rounded, color: Colors.white),
            tooltip: l10n.settingsAndInfo,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => SettingsScreen(
                    audioHandler: widget.audioHandler,
                    storageService: widget.storageService,
                    settingsService: widget.settingsService,
                    songs: _allSongs,
                    onLibraryReloadNeeded: _loadMusicLibrary,
                  ),
                ),
              );
            },
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(108),
          child: Column(
            children: [
              // Search input
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 4.0),
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: widget.settingsService.cardColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    controller: _searchController,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: l10n.searchHint,
                      hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                      prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey, size: 20),
                      suffixIcon: _searchQuery.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded, color: Colors.grey, size: 18),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _searchQuery = '');
                              },
                            )
                          : null,
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onChanged: (val) => setState(() => _searchQuery = val),
                  ),
                ),
              ),
              TabBar(
                controller: _tabController,
                indicatorColor: accentColor,
                labelColor: accentColor,
                unselectedLabelColor: Colors.grey,
                indicatorWeight: 3,
                tabs: [
                  Tab(text: l10n.tabSongs),
                  Tab(text: l10n.tabPlaylists),
                  Tab(text: l10n.tabFolders),
                ],
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: _isLoading
                ? Center(
                    child: CircularProgressIndicator(color: accentColor),
                  )
                : TabBarView(
                    controller: _tabController,
                    children: [
                      // TAB 1: SONGS
                      _buildSongsTab(filteredSongs, l10n),

                      // TAB 2: PLAYLISTS
                      _buildPlaylistsTab(l10n),

                      // TAB 3: FOLDERS
                      _buildFoldersTab(l10n),
                    ],
                  ),
          ),
          // MINI PLAYER ANCHORED AT BOTTOM
          MiniPlayer(
            audioHandler: widget.audioHandler,
            storageService: widget.storageService,
            settingsService: widget.settingsService,
          ),
        ],
      ),
    );
  }

  // --- SONGS TAB ---
  Widget _buildSongsTab(List<SongModel> songs, AppLocalizations l10n) {
    final accentColor = widget.settingsService.accentColor;

    if (widget.storageService.getFolders().isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.folder_open_rounded, size: 70, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                l10n.noFoldersConfigured,
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                l10n.noFoldersHint,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.grey, fontSize: 14),
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                icon: const Icon(Icons.add_rounded),
                label: Text(l10n.addFolder, style: const TextStyle(fontWeight: FontWeight.bold)),
                onPressed: _pickNewFolder,
              ),
            ],
          ),
        ),
      );
    }

    if (songs.isEmpty) {
      return Center(
        child: Text(l10n.noSongsFound, style: const TextStyle(color: Colors.grey)),
      );
    }

    final sortedSongs = StorageService.sortSongs(songs, _currentSortOrder);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            children: [
              Text(
                l10n.songsCount(sortedSongs.length),
                style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.w600, fontSize: 13),
              ),
              const Spacer(),
              InkWell(
                onTap: () {
                  if (sortedSongs.isNotEmpty) {
                    _playSong(sortedSongs, 0);
                  }
                },
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.play_arrow_rounded, size: 18, color: Colors.black),
                      const SizedBox(width: 4),
                      Text(
                        l10n.play,
                        style: const TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => _shuffleAll(sortedSongs),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.settingsService.surfaceColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Icon(Icons.shuffle_rounded, size: 18, color: accentColor),
                ),
              ),
              const SizedBox(width: 8),
              InkWell(
                onTap: () => _showSortOrderBottomSheet(context),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: widget.settingsService.surfaceColor,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.sort_rounded, size: 16, color: Colors.white70),
                      const SizedBox(width: 4),
                      Text(
                        _currentSortOrder.localizedShortLabel(l10n),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: StreamBuilder<PlaybackState>(
            stream: widget.audioHandler.playbackState,
            builder: (context, playSnapshot) {
              final isPlayingAudio = playSnapshot.data?.playing ?? false;
              return StreamBuilder<MediaItem?>(
                stream: widget.audioHandler.mediaItem,
                builder: (context, mediaSnapshot) {
                  final currentMediaId = mediaSnapshot.data?.id;
                  return ListView.builder(
                    itemCount: sortedSongs.length,
                    itemBuilder: (context, index) {
                      final song = sortedSongs[index];
                      final isCurrent = currentMediaId == song.path;

                      return SongTile(
                        song: song,
                        isPlaying: isCurrent,
                        isPlayingAudio: isPlayingAudio,
                        storageService: widget.storageService,
                        cleanTitlesEnabled: widget.settingsService.cleanTitlesEnabled,
                        onTap: () => _playSong(sortedSongs, index),
                        onStateChanged: () => setState(() {}),
                      );
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  // --- PLAYLISTS TAB ---
  Widget _buildPlaylistsTab(AppLocalizations l10n) {
    final accentColor = widget.settingsService.accentColor;
    final surfaceColor = widget.settingsService.surfaceColor;
    final playlists = widget.storageService.getPlaylists();
    final favPaths = widget.storageService.getFavorites();
    final favSongs = _allSongs.where((s) => favPaths.contains(s.path)).toList();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          tileColor: surfaceColor,
          leading: Icon(Icons.add_circle_outline_rounded, color: accentColor, size: 36),
          title: Text(
            l10n.createNewPlaylist,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          onTap: _createNewPlaylistDialog,
        ),
        const SizedBox(height: 12),
        ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          tileColor: surfaceColor,
          leading: Icon(Icons.favorite_rounded, color: accentColor, size: 32),
          title: Text(
            l10n.favoriteSongs,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(l10n.songsCount(favSongs.length), style: const TextStyle(color: Colors.grey)),
          trailing: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.grey, size: 16),
          onTap: () => _openPlaylistDetail(l10n.favoriteSongs, favSongs),
        ),
        const SizedBox(height: 8),
        ...playlists.map((pl) {
          final playlistSongs = _allSongs.where((s) => pl.songPaths.contains(s.path)).toList();
          final count = playlistSongs.length;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: ListTile(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              tileColor: surfaceColor,
              leading: Icon(Icons.playlist_play_rounded, color: accentColor, size: 32),
              title: Text(pl.name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              subtitle: Text(l10n.songsCount(count), style: const TextStyle(color: Colors.grey)),
              trailing: PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded, color: Colors.grey),
                color: const Color(0xFF282828),
                onSelected: (val) {
                  if (val == 'delete') {
                    showDialog(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        backgroundColor: const Color(0xFF282828),
                        title: Text(l10n.deletePlaylistTitle, style: const TextStyle(color: Colors.white)),
                        content: Text(
                          l10n.deletePlaylistConfirm(pl.name),
                          style: const TextStyle(color: Colors.white70),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(ctx),
                            child: Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                            onPressed: () async {
                              await widget.storageService.deletePlaylist(pl.id);
                              if (ctx.mounted) Navigator.pop(ctx);
                              setState(() {});
                            },
                            child: Text(l10n.delete),
                          ),
                        ],
                      ),
                    );
                  }
                },
                itemBuilder: (ctx) => [
                  PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                        const SizedBox(width: 8),
                        Text(l10n.delete, style: const TextStyle(color: Colors.redAccent)),
                      ],
                    ),
                  ),
                ],
              ),
              onTap: () => _openPlaylistDetail(pl.name, playlistSongs, playlistId: pl.id),
            ),
          );
        }),
      ],
    );
  }

  // --- FOLDERS TAB ---
  Widget _buildFoldersTab(AppLocalizations l10n) {
    final accentColor = widget.settingsService.accentColor;
    final surfaceColor = widget.settingsService.surfaceColor;
    final folders = widget.storageService.getFolders();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        ListTile(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          tileColor: surfaceColor,
          leading: Icon(Icons.create_new_folder_outlined, color: accentColor, size: 32),
          title: Text(
            l10n.addFolder,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          subtitle: Text(l10n.addFolderSubtitle, style: const TextStyle(color: Colors.grey)),
          onTap: _pickNewFolder,
        ),
        const SizedBox(height: 16),
        if (folders.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                l10n.noFoldersListHint,
                style: const TextStyle(color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ),
          )
        else
          ...folders.map(
            (f) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: ListTile(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                tileColor: surfaceColor,
                leading: Icon(Icons.folder_rounded, color: accentColor),
                title: Text(f, style: const TextStyle(color: Colors.white, fontSize: 13)),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                  onPressed: () async {
                    await widget.storageService.removeFolder(f);
                    await _loadMusicLibrary();
                  },
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _CreatePlaylistDialog extends StatefulWidget {
  final Color accentColor;

  const _CreatePlaylistDialog({required this.accentColor});

  @override
  State<_CreatePlaylistDialog> createState() => _CreatePlaylistDialogState();
}

class _CreatePlaylistDialogState extends State<_CreatePlaylistDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: const Color(0xFF282828),
      title: Text(l10n.newPlaylistTitle, style: const TextStyle(color: Colors.white)),
      content: TextField(
        controller: _controller,
        autofocus: true,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: l10n.playlistNameHint,
          hintStyle: const TextStyle(color: Colors.grey),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: widget.accentColor),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(l10n.cancel, style: const TextStyle(color: Colors.grey)),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: widget.accentColor,
            foregroundColor: Colors.black,
          ),
          onPressed: () {
            final name = _controller.text.trim();
            if (name.isNotEmpty) {
              Navigator.pop(context, name);
            }
          },
          child: Text(l10n.create),
        ),
      ],
    );
  }
}
