import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('ru')
  ];

  /// No description provided for @unknownArtist.
  ///
  /// In en, this message translates to:
  /// **'Unknown Artist'**
  String get unknownArtist;

  /// No description provided for @untitledTrack.
  ///
  /// In en, this message translates to:
  /// **'Untitled Track'**
  String get untitledTrack;

  /// No description provided for @unknownAlbum.
  ///
  /// In en, this message translates to:
  /// **'Unknown Album'**
  String get unknownAlbum;

  /// No description provided for @unknownSize.
  ///
  /// In en, this message translates to:
  /// **'Unknown size'**
  String get unknownSize;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @play.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get play;

  /// No description provided for @shuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get shuffle;

  /// No description provided for @songsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song} other{{count} songs}}'**
  String songsCount(int count);

  /// No description provided for @sortSongsBy.
  ///
  /// In en, this message translates to:
  /// **'Sort songs by'**
  String get sortSongsBy;

  /// No description provided for @sortNewestLabel.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewestLabel;

  /// No description provided for @sortOldestLabel.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldestLabel;

  /// No description provided for @sortTitleAscLabel.
  ///
  /// In en, this message translates to:
  /// **'Title (A - Z)'**
  String get sortTitleAscLabel;

  /// No description provided for @sortTitleDescLabel.
  ///
  /// In en, this message translates to:
  /// **'Title (Z - A)'**
  String get sortTitleDescLabel;

  /// No description provided for @sortArtistAscLabel.
  ///
  /// In en, this message translates to:
  /// **'Artist (A - Z)'**
  String get sortArtistAscLabel;

  /// No description provided for @sortNewestShort.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get sortNewestShort;

  /// No description provided for @sortOldestShort.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get sortOldestShort;

  /// No description provided for @sortTitleAscShort.
  ///
  /// In en, this message translates to:
  /// **'A - Z'**
  String get sortTitleAscShort;

  /// No description provided for @sortTitleDescShort.
  ///
  /// In en, this message translates to:
  /// **'Z - A'**
  String get sortTitleDescShort;

  /// No description provided for @sortArtistAscShort.
  ///
  /// In en, this message translates to:
  /// **'Artist'**
  String get sortArtistAscShort;

  /// No description provided for @rescanLibraryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Rescan library'**
  String get rescanLibraryTooltip;

  /// No description provided for @settingsAndInfo.
  ///
  /// In en, this message translates to:
  /// **'Settings & Info'**
  String get settingsAndInfo;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search song, artist or album...'**
  String get searchHint;

  /// No description provided for @tabSongs.
  ///
  /// In en, this message translates to:
  /// **'SONGS'**
  String get tabSongs;

  /// No description provided for @tabPlaylists.
  ///
  /// In en, this message translates to:
  /// **'PLAYLISTS'**
  String get tabPlaylists;

  /// No description provided for @tabFolders.
  ///
  /// In en, this message translates to:
  /// **'FOLDERS'**
  String get tabFolders;

  /// No description provided for @noFoldersConfigured.
  ///
  /// In en, this message translates to:
  /// **'No folders configured'**
  String get noFoldersConfigured;

  /// No description provided for @noFoldersHint.
  ///
  /// In en, this message translates to:
  /// **'Select the folders on your phone containing your music to get started.'**
  String get noFoldersHint;

  /// No description provided for @addFolder.
  ///
  /// In en, this message translates to:
  /// **'Add Folder'**
  String get addFolder;

  /// No description provided for @noSongsFound.
  ///
  /// In en, this message translates to:
  /// **'No songs found in the selected folders.'**
  String get noSongsFound;

  /// No description provided for @createNewPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Create New Playlist'**
  String get createNewPlaylist;

  /// No description provided for @favoriteSongs.
  ///
  /// In en, this message translates to:
  /// **'Favorite Songs'**
  String get favoriteSongs;

  /// No description provided for @deletePlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylistTitle;

  /// No description provided for @deletePlaylistConfirm.
  ///
  /// In en, this message translates to:
  /// **'Do you want to delete \"{name}\"?'**
  String deletePlaylistConfirm(String name);

  /// No description provided for @addFolderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select another folder containing music'**
  String get addFolderSubtitle;

  /// No description provided for @noFoldersListHint.
  ///
  /// In en, this message translates to:
  /// **'No folders added yet. Tap \"Add Folder\" to get started.'**
  String get noFoldersListHint;

  /// No description provided for @newPlaylistTitle.
  ///
  /// In en, this message translates to:
  /// **'New Playlist'**
  String get newPlaylistTitle;

  /// No description provided for @playlistNameHint.
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get playlistNameHint;

  /// No description provided for @storagePermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Storage permissions denied. Enable them in system settings.'**
  String get storagePermissionDenied;

  /// No description provided for @folderAdded.
  ///
  /// In en, this message translates to:
  /// **'Folder added: {path}'**
  String folderAdded(String path);

  /// No description provided for @folderSelectError.
  ///
  /// In en, this message translates to:
  /// **'Error while selecting folder: {error}'**
  String folderSelectError(String error);

  /// No description provided for @noSongsInPlaylist.
  ///
  /// In en, this message translates to:
  /// **'No songs in this playlist.'**
  String get noSongsInPlaylist;

  /// No description provided for @nowPlayingHeader.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlayingHeader;

  /// No description provided for @localLibrary.
  ///
  /// In en, this message translates to:
  /// **'Local Library'**
  String get localLibrary;

  /// No description provided for @carModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Car Mode'**
  String get carModeTooltip;

  /// No description provided for @noTrackPlaying.
  ///
  /// In en, this message translates to:
  /// **'No track playing'**
  String get noTrackPlaying;

  /// No description provided for @carModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Car Mode'**
  String get carModeTitle;

  /// No description provided for @carModeShortSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full-screen interface with oversized buttons'**
  String get carModeShortSubtitle;

  /// No description provided for @systemEqualizerTitle.
  ///
  /// In en, this message translates to:
  /// **'System Equalizer'**
  String get systemEqualizerTitle;

  /// No description provided for @systemEqualizerShortSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open native Android audio effects / Dolby'**
  String get systemEqualizerShortSubtitle;

  /// No description provided for @systemEqualizerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'System equalizer is not available.'**
  String get systemEqualizerUnavailable;

  /// No description provided for @shareAudioFile.
  ///
  /// In en, this message translates to:
  /// **'Share audio file'**
  String get shareAudioFile;

  /// No description provided for @shareAudioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send track via WhatsApp, Telegram, Quick Share'**
  String get shareAudioSubtitle;

  /// No description provided for @shareTrackMessage.
  ///
  /// In en, this message translates to:
  /// **'Listen to \"{title}\"!'**
  String shareTrackMessage(String title);

  /// No description provided for @sleepTimerTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sleepTimerTitle;

  /// No description provided for @sleepTimerActive.
  ///
  /// In en, this message translates to:
  /// **'Active (stops in ~{minutes} min)'**
  String sleepTimerActive(int minutes);

  /// No description provided for @sleepTimerOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get sleepTimerOff;

  /// No description provided for @playbackQueueTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback Queue'**
  String get playbackQueueTitle;

  /// No description provided for @queueSongsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 song in queue} other{{count} songs in queue}}'**
  String queueSongsCount(int count);

  /// No description provided for @trackDetails.
  ///
  /// In en, this message translates to:
  /// **'Track details'**
  String get trackDetails;

  /// No description provided for @fileInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'File Information'**
  String get fileInformationTitle;

  /// No description provided for @fileInfoSummary.
  ///
  /// In en, this message translates to:
  /// **'Title: {title}\nArtist: {artist}\nAlbum: {album}\nDuration: {duration}\n\nDevice path:\n{path}'**
  String fileInfoSummary(String title, String artist, String album, String duration, String path);

  /// No description provided for @shuffleNoRepeatTooltip.
  ///
  /// In en, this message translates to:
  /// **'Shuffle without repeats'**
  String get shuffleNoRepeatTooltip;

  /// No description provided for @rewindSecondsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Back {seconds} sec'**
  String rewindSecondsTooltip(int seconds);

  /// No description provided for @forwardSecondsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds} sec'**
  String forwardSecondsTooltip(int seconds);

  /// No description provided for @repeatModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Repeat mode'**
  String get repeatModeTooltip;

  /// No description provided for @carModeHeader.
  ///
  /// In en, this message translates to:
  /// **'CAR MODE'**
  String get carModeHeader;

  /// No description provided for @exitCarModeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Exit Car Mode'**
  String get exitCarModeTooltip;

  /// No description provided for @noTrack.
  ///
  /// In en, this message translates to:
  /// **'No track'**
  String get noTrack;

  /// No description provided for @selectSong.
  ///
  /// In en, this message translates to:
  /// **'Select a song'**
  String get selectSong;

  /// No description provided for @carModeGestureHint.
  ///
  /// In en, this message translates to:
  /// **'Tap = Play/Pause • Swipe = Tracks • Double-tap = Favorite'**
  String get carModeGestureHint;

  /// No description provided for @carModeFeedbackStarted.
  ///
  /// In en, this message translates to:
  /// **'PLAYBACK STARTED'**
  String get carModeFeedbackStarted;

  /// No description provided for @carModeFeedbackMusicStarted.
  ///
  /// In en, this message translates to:
  /// **'MUSIC STARTED'**
  String get carModeFeedbackMusicStarted;

  /// No description provided for @carModeFeedbackPaused.
  ///
  /// In en, this message translates to:
  /// **'PAUSED'**
  String get carModeFeedbackPaused;

  /// No description provided for @carModeFeedbackPlay.
  ///
  /// In en, this message translates to:
  /// **'PLAY'**
  String get carModeFeedbackPlay;

  /// No description provided for @carModeFeedbackFavAdded.
  ///
  /// In en, this message translates to:
  /// **'ADDED TO FAVORITES'**
  String get carModeFeedbackFavAdded;

  /// No description provided for @carModeFeedbackFavRemoved.
  ///
  /// In en, this message translates to:
  /// **'REMOVED FROM FAVORITES'**
  String get carModeFeedbackFavRemoved;

  /// No description provided for @carModeFeedbackNext.
  ///
  /// In en, this message translates to:
  /// **'NEXT TRACK'**
  String get carModeFeedbackNext;

  /// No description provided for @carModeFeedbackPrevious.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS TRACK'**
  String get carModeFeedbackPrevious;

  /// No description provided for @sectionLibraryStats.
  ///
  /// In en, this message translates to:
  /// **'Library Statistics'**
  String get sectionLibraryStats;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Theme'**
  String get sectionAppearance;

  /// No description provided for @sectionAudioPlayback.
  ///
  /// In en, this message translates to:
  /// **'Audio & Playback'**
  String get sectionAudioPlayback;

  /// No description provided for @sectionLibraryCleanup.
  ///
  /// In en, this message translates to:
  /// **'Library & Cleanup'**
  String get sectionLibraryCleanup;

  /// No description provided for @sectionTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get sectionTools;

  /// No description provided for @sectionAboutUpdates.
  ///
  /// In en, this message translates to:
  /// **'About & Updates'**
  String get sectionAboutUpdates;

  /// No description provided for @statSongs.
  ///
  /// In en, this message translates to:
  /// **'Songs'**
  String get statSongs;

  /// No description provided for @statAudioSpace.
  ///
  /// In en, this message translates to:
  /// **'Audio Space'**
  String get statAudioSpace;

  /// No description provided for @statPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get statPlaylists;

  /// No description provided for @statFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get statFolders;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change the app interface language'**
  String get languageSubtitle;

  /// No description provided for @accentColorTitle.
  ///
  /// In en, this message translates to:
  /// **'Accent Color'**
  String get accentColorTitle;

  /// No description provided for @amoledBlackTitle.
  ///
  /// In en, this message translates to:
  /// **'Pure AMOLED Black'**
  String get amoledBlackTitle;

  /// No description provided for @amoledBlackSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pure black (#000000) background ideal for OLED screens'**
  String get amoledBlackSubtitle;

  /// No description provided for @wavySeekBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Wavy Seek Bar'**
  String get wavySeekBarTitle;

  /// No description provided for @wavySeekBarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the animated wave progress bar instead of a flat line'**
  String get wavySeekBarSubtitle;

  /// No description provided for @systemEqualizerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open the native Android / Dolby Atmos audio effects panel'**
  String get systemEqualizerSubtitle;

  /// No description provided for @systemEqualizerNotFound.
  ///
  /// In en, this message translates to:
  /// **'No native equalizer found on this device.'**
  String get systemEqualizerNotFound;

  /// No description provided for @playbackSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback speed'**
  String get playbackSpeedTitle;

  /// No description provided for @playbackSpeedNormal.
  ///
  /// In en, this message translates to:
  /// **'1.0x (Normal)'**
  String get playbackSpeedNormal;

  /// No description provided for @seekStepTitle.
  ///
  /// In en, this message translates to:
  /// **'Skip forward/backward'**
  String get seekStepTitle;

  /// No description provided for @secondsCount.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds'**
  String secondsCount(int seconds);

  /// No description provided for @shortAudioFilterTitle.
  ///
  /// In en, this message translates to:
  /// **'Short audio filter (Voice notes/Notifications)'**
  String get shortAudioFilterTitle;

  /// No description provided for @shortAudioFilterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically skip very short files, voice memos and ringtones'**
  String get shortAudioFilterSubtitle;

  /// No description provided for @filterNone.
  ///
  /// In en, this message translates to:
  /// **'No filter'**
  String get filterNone;

  /// No description provided for @filterGreaterThanSeconds.
  ///
  /// In en, this message translates to:
  /// **'> {seconds} seconds'**
  String filterGreaterThanSeconds(int seconds);

  /// No description provided for @cleanTitlesTitle.
  ///
  /// In en, this message translates to:
  /// **'Clean track titles'**
  String get cleanTitlesTitle;

  /// No description provided for @cleanTitlesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Removes tags like [Official Video], (Lyrics), yt1s.com from titles'**
  String get cleanTitlesSubtitle;

  /// No description provided for @clearCacheTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear temporary cache'**
  String get clearCacheTitle;

  /// No description provided for @clearCacheSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete temporary files and reset cache'**
  String get clearCacheSubtitle;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Temporary cache cleared successfully!'**
  String get cacheCleared;

  /// No description provided for @carModeFullSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full-screen interface with oversized buttons and quick gestures'**
  String get carModeFullSubtitle;

  /// No description provided for @carModeAutoplayTitle.
  ///
  /// In en, this message translates to:
  /// **'Autoplay in Car Mode'**
  String get carModeAutoplayTitle;

  /// No description provided for @carModeAutoplaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically start playback when opening Car Mode'**
  String get carModeAutoplaySubtitle;

  /// No description provided for @autoCarModeAndroidAutoTitle.
  ///
  /// In en, this message translates to:
  /// **'Open with Android Auto'**
  String get autoCarModeAndroidAutoTitle;

  /// No description provided for @autoCarModeAndroidAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically switch to Car Mode when the phone enters system car mode'**
  String get autoCarModeAndroidAutoSubtitle;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for updates'**
  String get checkForUpdates;

  /// No description provided for @installedVersion.
  ///
  /// In en, this message translates to:
  /// **'Installed version: v{version}'**
  String installedVersion(String version);

  /// No description provided for @githubSourceCode.
  ///
  /// In en, this message translates to:
  /// **'GitHub Source Code'**
  String get githubSourceCode;

  /// No description provided for @softwareLicense.
  ///
  /// In en, this message translates to:
  /// **'Software License'**
  String get softwareLicense;

  /// No description provided for @licenseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'MIT License • Open Source & Free'**
  String get licenseSubtitle;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get addToPlaylist;

  /// No description provided for @createAndAdd.
  ///
  /// In en, this message translates to:
  /// **'Create and add'**
  String get createAndAdd;

  /// No description provided for @addedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added to \"{name}\"'**
  String addedToPlaylist(String name);

  /// No description provided for @noPlaylistsCreated.
  ///
  /// In en, this message translates to:
  /// **'No playlists created yet.'**
  String get noPlaylistsCreated;

  /// No description provided for @shareSongOnApp.
  ///
  /// In en, this message translates to:
  /// **'Listen to \"{title}\" on LocalSongs!'**
  String shareSongOnApp(String title);

  /// No description provided for @shareError.
  ///
  /// In en, this message translates to:
  /// **'Share error: {error}'**
  String shareError(String error);

  /// No description provided for @audioFileDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio File Details'**
  String get audioFileDetailsTitle;

  /// No description provided for @labelTitle.
  ///
  /// In en, this message translates to:
  /// **'Title:'**
  String get labelTitle;

  /// No description provided for @labelArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist:'**
  String get labelArtist;

  /// No description provided for @labelAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album:'**
  String get labelAlbum;

  /// No description provided for @labelFormat.
  ///
  /// In en, this message translates to:
  /// **'Format:'**
  String get labelFormat;

  /// No description provided for @labelSize.
  ///
  /// In en, this message translates to:
  /// **'Size:'**
  String get labelSize;

  /// No description provided for @labelFilePath.
  ///
  /// In en, this message translates to:
  /// **'File path:'**
  String get labelFilePath;

  /// No description provided for @menuAddToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to playlist'**
  String get menuAddToPlaylist;

  /// No description provided for @menuShareFile.
  ///
  /// In en, this message translates to:
  /// **'Share file'**
  String get menuShareFile;

  /// No description provided for @menuFileDetails.
  ///
  /// In en, this message translates to:
  /// **'File details'**
  String get menuFileDetails;

  /// No description provided for @removeFromQueueTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove from queue'**
  String get removeFromQueueTooltip;

  /// No description provided for @sleepTimerMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} minutes'**
  String sleepTimerMinutes(int minutes);

  /// No description provided for @sleepTimerOneHour.
  ///
  /// In en, this message translates to:
  /// **'60 minutes (1 hour)'**
  String get sleepTimerOneHour;

  /// No description provided for @disableTimer.
  ///
  /// In en, this message translates to:
  /// **'Turn off timer'**
  String get disableTimer;

  /// No description provided for @sleepTimerDisabled.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer turned off'**
  String get sleepTimerDisabled;

  /// No description provided for @sleepTimerSet.
  ///
  /// In en, this message translates to:
  /// **'Timer set to {label}'**
  String sleepTimerSet(String label);

  /// No description provided for @appUpToDate.
  ///
  /// In en, this message translates to:
  /// **'The app is already up to date.'**
  String get appUpToDate;

  /// No description provided for @defaultReleaseNotes.
  ///
  /// In en, this message translates to:
  /// **'General performance improvements and stability fixes.'**
  String get defaultReleaseNotes;

  /// No description provided for @newVersionAvailableBadge.
  ///
  /// In en, this message translates to:
  /// **'NEW VERSION AVAILABLE'**
  String get newVersionAvailableBadge;

  /// No description provided for @currentInstalledVersion.
  ///
  /// In en, this message translates to:
  /// **'Currently installed version: v{version}'**
  String currentInstalledVersion(String version);

  /// No description provided for @whatsNewLabel.
  ///
  /// In en, this message translates to:
  /// **'What\'s new in this update:'**
  String get whatsNewLabel;

  /// No description provided for @downloadAndUpdate.
  ///
  /// In en, this message translates to:
  /// **'Download and Update'**
  String get downloadAndUpdate;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en', 'es', 'fr', 'it', 'ja', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fr': return AppLocalizationsFr();
    case 'it': return AppLocalizationsIt();
    case 'ja': return AppLocalizationsJa();
    case 'ru': return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
