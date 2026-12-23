// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get unknownArtist => 'Unknown Artist';

  @override
  String get untitledTrack => 'Untitled Track';

  @override
  String get unknownAlbum => 'Unknown Album';

  @override
  String get unknownSize => 'Unknown size';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get create => 'Create';

  @override
  String get delete => 'Delete';

  @override
  String get clear => 'Clear';

  @override
  String get play => 'Play';

  @override
  String get shuffle => 'Shuffle';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Sort songs by';

  @override
  String get sortNewestLabel => 'Newest first';

  @override
  String get sortOldestLabel => 'Oldest first';

  @override
  String get sortTitleAscLabel => 'Title (A - Z)';

  @override
  String get sortTitleDescLabel => 'Title (Z - A)';

  @override
  String get sortArtistAscLabel => 'Artist (A - Z)';

  @override
  String get sortNewestShort => 'Newest';

  @override
  String get sortOldestShort => 'Oldest';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Artist';

  @override
  String get rescanLibraryTooltip => 'Rescan library';

  @override
  String get settingsAndInfo => 'Settings & Info';

  @override
  String get searchHint => 'Search song, artist or album...';

  @override
  String get tabSongs => 'SONGS';

  @override
  String get tabPlaylists => 'PLAYLISTS';

  @override
  String get tabFolders => 'FOLDERS';

  @override
  String get noFoldersConfigured => 'No folders configured';

  @override
  String get noFoldersHint => 'Select the folders on your phone containing your music to get started.';

  @override
  String get addFolder => 'Add Folder';

  @override
  String get noSongsFound => 'No songs found in the selected folders.';

  @override
  String get createNewPlaylist => 'Create New Playlist';

  @override
  String get favoriteSongs => 'Favorite Songs';

  @override
  String get deletePlaylistTitle => 'Delete Playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Do you want to delete \"$name\"?';
  }

  @override
  String get addFolderSubtitle => 'Select another folder containing music';

  @override
  String get noFoldersListHint => 'No folders added yet. Tap \"Add Folder\" to get started.';

  @override
  String get newPlaylistTitle => 'New Playlist';

  @override
  String get playlistNameHint => 'Playlist name';

  @override
  String get storagePermissionDenied => 'Storage permissions denied. Enable them in system settings.';

  @override
  String folderAdded(String path) {
    return 'Folder added: $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Error while selecting folder: $error';
  }

  @override
  String get noSongsInPlaylist => 'No songs in this playlist.';

  @override
  String get nowPlayingHeader => 'NOW PLAYING';

  @override
  String get localLibrary => 'Local Library';

  @override
  String get carModeTooltip => 'Car Mode';

  @override
  String get noTrackPlaying => 'No track playing';

  @override
  String get carModeTitle => 'Car Mode';

  @override
  String get carModeShortSubtitle => 'Full-screen interface with oversized buttons';

  @override
  String get systemEqualizerTitle => 'System Equalizer';

  @override
  String get systemEqualizerShortSubtitle => 'Open native Android audio effects / Dolby';

  @override
  String get systemEqualizerUnavailable => 'System equalizer is not available.';

  @override
  String get shareAudioFile => 'Share audio file';

  @override
  String get shareAudioSubtitle => 'Send track via WhatsApp, Telegram, Quick Share';

  @override
  String shareTrackMessage(String title) {
    return 'Listen to \"$title\"!';
  }

  @override
  String get sleepTimerTitle => 'Sleep Timer';

  @override
  String sleepTimerActive(int minutes) {
    return 'Active (stops in ~$minutes min)';
  }

  @override
  String get sleepTimerOff => 'Off';

  @override
  String get playbackQueueTitle => 'Playback Queue';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs in queue',
      one: '1 song in queue',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Track details';

  @override
  String get fileInformationTitle => 'File Information';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Title: $title\nArtist: $artist\nAlbum: $album\nDuration: $duration\n\nDevice path:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Shuffle without repeats';

  @override
  String rewindSecondsTooltip(int seconds) {
    return 'Back $seconds sec';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return 'Forward $seconds sec';
  }

  @override
  String get repeatModeTooltip => 'Repeat mode';

  @override
  String get carModeHeader => 'CAR MODE';

  @override
  String get exitCarModeTooltip => 'Exit Car Mode';

  @override
  String get noTrack => 'No track';

  @override
  String get selectSong => 'Select a song';

  @override
  String get carModeGestureHint => 'Tap = Play/Pause • Swipe = Tracks • Double-tap = Favorite';

  @override
  String get carModeFeedbackStarted => 'PLAYBACK STARTED';

  @override
  String get carModeFeedbackMusicStarted => 'MUSIC STARTED';

  @override
  String get carModeFeedbackPaused => 'PAUSED';

  @override
  String get carModeFeedbackPlay => 'PLAY';

  @override
  String get carModeFeedbackFavAdded => 'ADDED TO FAVORITES';

  @override
  String get carModeFeedbackFavRemoved => 'REMOVED FROM FAVORITES';

  @override
  String get carModeFeedbackNext => 'NEXT TRACK';

  @override
  String get carModeFeedbackPrevious => 'PREVIOUS TRACK';

  @override
  String get sectionLibraryStats => 'Library Statistics';

  @override
  String get sectionAppearance => 'Appearance & Theme';

  @override
  String get sectionAudioPlayback => 'Audio & Playback';

  @override
  String get sectionLibraryCleanup => 'Library & Cleanup';

  @override
  String get sectionTools => 'Tools';

  @override
  String get sectionAboutUpdates => 'About & Updates';

  @override
  String get statSongs => 'Songs';

  @override
  String get statAudioSpace => 'Audio Space';

  @override
  String get statPlaylists => 'Playlists';

  @override
  String get statFolders => 'Folders';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Change the app interface language';

  @override
  String get accentColorTitle => 'Accent Color';

  @override
  String get amoledBlackTitle => 'Pure AMOLED Black';

  @override
  String get amoledBlackSubtitle => 'Pure black (#000000) background ideal for OLED screens';

  @override
  String get wavySeekBarTitle => 'Wavy Seek Bar';

  @override
  String get wavySeekBarSubtitle => 'Show the animated wave progress bar instead of a flat line';

  @override
  String get systemEqualizerSubtitle => 'Open the native Android / Dolby Atmos audio effects panel';

  @override
  String get systemEqualizerNotFound => 'No native equalizer found on this device.';

  @override
  String get playbackSpeedTitle => 'Playback speed';

  @override
  String get playbackSpeedNormal => '1.0x (Normal)';

  @override
  String get seekStepTitle => 'Skip forward/backward';

  @override
  String secondsCount(int seconds) {
    return '$seconds seconds';
  }

  @override
  String get shortAudioFilterTitle => 'Short audio filter (Voice notes/Notifications)';

  @override
  String get shortAudioFilterSubtitle => 'Automatically skip very short files, voice memos and ringtones';

  @override
  String get filterNone => 'No filter';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds seconds';
  }

  @override
  String get cleanTitlesTitle => 'Clean track titles';

  @override
  String get cleanTitlesSubtitle => 'Removes tags like [Official Video], (Lyrics), yt1s.com from titles';

  @override
  String get clearCacheTitle => 'Clear temporary cache';

  @override
  String get clearCacheSubtitle => 'Delete temporary files and reset cache';

  @override
  String get cacheCleared => 'Temporary cache cleared successfully!';

  @override
  String get carModeFullSubtitle => 'Full-screen interface with oversized buttons and quick gestures';

  @override
  String get carModeAutoplayTitle => 'Autoplay in Car Mode';

  @override
  String get carModeAutoplaySubtitle => 'Automatically start playback when opening Car Mode';

  @override
  String get autoCarModeAndroidAutoTitle => 'Open with Android Auto';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Automatically switch to Car Mode when the phone enters system car mode';

  @override
  String get checkForUpdates => 'Check for updates';

  @override
  String installedVersion(String version) {
    return 'Installed version: v$version';
  }

  @override
  String get githubSourceCode => 'GitHub Source Code';

  @override
  String get softwareLicense => 'Software License';

  @override
  String get licenseSubtitle => 'MIT License • Open Source & Free';

  @override
  String get addToPlaylist => 'Add to playlist';

  @override
  String get createAndAdd => 'Create and add';

  @override
  String addedToPlaylist(String name) {
    return 'Added to \"$name\"';
  }

  @override
  String get noPlaylistsCreated => 'No playlists created yet.';

  @override
  String shareSongOnApp(String title) {
    return 'Listen to \"$title\" on LocalSongs!';
  }

  @override
  String shareError(String error) {
    return 'Share error: $error';
  }

  @override
  String get audioFileDetailsTitle => 'Audio File Details';

  @override
  String get labelTitle => 'Title:';

  @override
  String get labelArtist => 'Artist:';

  @override
  String get labelAlbum => 'Album:';

  @override
  String get labelFormat => 'Format:';

  @override
  String get labelSize => 'Size:';

  @override
  String get labelFilePath => 'File path:';

  @override
  String get menuAddToPlaylist => 'Add to playlist';

  @override
  String get menuShareFile => 'Share file';

  @override
  String get menuFileDetails => 'File details';

  @override
  String get removeFromQueueTooltip => 'Remove from queue';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get sleepTimerOneHour => '60 minutes (1 hour)';

  @override
  String get disableTimer => 'Turn off timer';

  @override
  String get sleepTimerDisabled => 'Sleep timer turned off';

  @override
  String sleepTimerSet(String label) {
    return 'Timer set to $label';
  }

  @override
  String get appUpToDate => 'The app is already up to date.';

  @override
  String get defaultReleaseNotes => 'General performance improvements and stability fixes.';

  @override
  String get newVersionAvailableBadge => 'NEW VERSION AVAILABLE';

  @override
  String currentInstalledVersion(String version) {
    return 'Currently installed version: v$version';
  }

  @override
  String get whatsNewLabel => 'What\'s new in this update:';

  @override
  String get downloadAndUpdate => 'Download and Update';

  @override
  String get later => 'Later';
}
