// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get unknownArtist => 'Unbekannter Künstler';

  @override
  String get untitledTrack => 'Unbenannter Titel';

  @override
  String get unknownAlbum => 'Unbekanntes Album';

  @override
  String get unknownSize => 'Unbekannte Größe';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get close => 'Schließen';

  @override
  String get create => 'Erstellen';

  @override
  String get delete => 'Löschen';

  @override
  String get clear => 'Leeren';

  @override
  String get play => 'Abspielen';

  @override
  String get shuffle => 'Zufall';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Titel',
      one: '1 Titel',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Titel sortieren nach';

  @override
  String get sortNewestLabel => 'Neueste zuerst';

  @override
  String get sortOldestLabel => 'Älteste zuerst';

  @override
  String get sortTitleAscLabel => 'Titel (A - Z)';

  @override
  String get sortTitleDescLabel => 'Titel (Z - A)';

  @override
  String get sortArtistAscLabel => 'Künstler (A - Z)';

  @override
  String get sortNewestShort => 'Neu';

  @override
  String get sortOldestShort => 'Alt';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Künstler';

  @override
  String get rescanLibraryTooltip => 'Mediathek neu scannen';

  @override
  String get settingsAndInfo => 'Einstellungen & Info';

  @override
  String get searchHint => 'Titel, Künstler oder Album suchen...';

  @override
  String get tabSongs => 'TITEL';

  @override
  String get tabPlaylists => 'PLAYLISTEN';

  @override
  String get tabFolders => 'ORDNER';

  @override
  String get noFoldersConfigured => 'Keine Ordner konfiguriert';

  @override
  String get noFoldersHint => 'Wähle die Ordner mit deiner Musik auf dem Gerät aus, um zu starten.';

  @override
  String get addFolder => 'Ordner hinzufügen';

  @override
  String get noSongsFound => 'Keine Titel in den ausgewählten Ordnern gefunden.';

  @override
  String get createNewPlaylist => 'Neue Playlist erstellen';

  @override
  String get favoriteSongs => 'Favoriten';

  @override
  String get deletePlaylistTitle => 'Playlist löschen';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Möchtest du \"$name\" wirklich löschen?';
  }

  @override
  String get addFolderSubtitle => 'Weiteren Musikordner auswählen';

  @override
  String get noFoldersListHint => 'Noch keine Ordner hinzugefügt. Tippe auf \"Ordner hinzufügen\".';

  @override
  String get newPlaylistTitle => 'Neue Playlist';

  @override
  String get playlistNameHint => 'Name der Playlist';

  @override
  String get storagePermissionDenied => 'Speicherberechtigung verweigert. Aktiviere sie in den Einstellungen.';

  @override
  String folderAdded(String path) {
    return 'Ordner hinzugefügt: $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Fehler bei der Auswahl: $error';
  }

  @override
  String get noSongsInPlaylist => 'Keine Titel in dieser Playlist.';

  @override
  String get nowPlayingHeader => 'LÄUFT GERADE';

  @override
  String get localLibrary => 'Lokale Mediathek';

  @override
  String get carModeTooltip => 'Automodus';

  @override
  String get noTrackPlaying => 'Kein Titel wird abgespielt';

  @override
  String get carModeTitle => 'Automodus (Car Mode)';

  @override
  String get carModeShortSubtitle => 'Vollbildmodus mit extra großen Tasten';

  @override
  String get systemEqualizerTitle => 'System-Equalizer';

  @override
  String get systemEqualizerShortSubtitle => 'Native Android-Audioeffekte / Dolby öffnen';

  @override
  String get systemEqualizerUnavailable => 'System-Equalizer ist nicht verfügbar.';

  @override
  String get shareAudioFile => 'Audiodatei teilen';

  @override
  String get shareAudioSubtitle => 'Titel über WhatsApp, Telegram, Quick Share senden';

  @override
  String shareTrackMessage(String title) {
    return 'Hör dir \"$title\" an!';
  }

  @override
  String get sleepTimerTitle => 'Sleep-Timer';

  @override
  String sleepTimerActive(int minutes) {
    return 'Aktiv (stoppt in ~$minutes Min.)';
  }

  @override
  String get sleepTimerOff => 'Aus';

  @override
  String get playbackQueueTitle => 'Wiedergabewarteschlange';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Titel in der Warteschlange',
      one: '1 Titel in der Warteschlange',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Titeldetails';

  @override
  String get fileInformationTitle => 'Dateiinformationen';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Titel: $title\nKünstler: $artist\nAlbum: $album\nDauer: $duration\n\nPfad auf Gerät:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Zufallswiedergabe ohne Wiederholungen';

  @override
  String rewindSecondsTooltip(int seconds) {
    return '$seconds Sek. zurück';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return '$seconds Sek. vor';
  }

  @override
  String get repeatModeTooltip => 'Wiederholmodus';

  @override
  String get carModeHeader => 'AUTOMODUS';

  @override
  String get exitCarModeTooltip => 'Automodus beenden';

  @override
  String get noTrack => 'Kein Titel';

  @override
  String get selectSong => 'Titel auswählen';

  @override
  String get carModeGestureHint => 'Tippen = Play/Pause • Wischen = Titel • Doppeltippen = Favorit';

  @override
  String get carModeFeedbackStarted => 'WIEDERGABE GESTARTET';

  @override
  String get carModeFeedbackMusicStarted => 'MUSIK GESTARTET';

  @override
  String get carModeFeedbackPaused => 'PAUSIERT';

  @override
  String get carModeFeedbackPlay => 'ABSPIELEN';

  @override
  String get carModeFeedbackFavAdded => 'ZU FAVORITEN HINZUGEFÜGT';

  @override
  String get carModeFeedbackFavRemoved => 'AUS FAVORITEN ENTFERNT';

  @override
  String get carModeFeedbackNext => 'NÄCHSTER TITEL';

  @override
  String get carModeFeedbackPrevious => 'VORHERIGER TITEL';

  @override
  String get sectionLibraryStats => 'Mediathek-Statistiken';

  @override
  String get sectionAppearance => 'Design & Darstellung';

  @override
  String get sectionAudioPlayback => 'Audio & Wiedergabe';

  @override
  String get sectionLibraryCleanup => 'Mediathek & Bereinigung';

  @override
  String get sectionTools => 'Werkzeuge';

  @override
  String get sectionAboutUpdates => 'Info & Updates';

  @override
  String get statSongs => 'Titel';

  @override
  String get statAudioSpace => 'Speicherplatz';

  @override
  String get statPlaylists => 'Playlisten';

  @override
  String get statFolders => 'Ordner';

  @override
  String get languageTitle => 'Sprache';

  @override
  String get languageSubtitle => 'Sprache der App-Oberfläche ändern';

  @override
  String get accentColorTitle => 'Akzentfarbe';

  @override
  String get amoledBlackTitle => 'Reines AMOLED-Schwarz';

  @override
  String get amoledBlackSubtitle => 'Komplett schwarzer Hintergrund (#000000), ideal für OLED-Displays';

  @override
  String get wavySeekBarTitle => 'Wellenförmige Fortschrittsanzeige';

  @override
  String get wavySeekBarSubtitle => 'Animierte Welle statt gerader Linie anzeigen';

  @override
  String get systemEqualizerSubtitle => 'Natives Android- / Dolby-Atmos-Effektfeld öffnen';

  @override
  String get systemEqualizerNotFound => 'Kein nativer Equalizer auf diesem Gerät gefunden.';

  @override
  String get playbackSpeedTitle => 'Wiedergabegeschwindigkeit';

  @override
  String get playbackSpeedNormal => '1.0x (Normal)';

  @override
  String get seekStepTitle => 'Vor-/Zurückspringen';

  @override
  String secondsCount(int seconds) {
    return '$seconds Sekunden';
  }

  @override
  String get shortAudioFilterTitle => 'Kurz-Audio-Filter (Sprachnachrichten/Töne)';

  @override
  String get shortAudioFilterSubtitle => 'Sehr kurze Dateien, Sprachmemos und Klingeltöne überspringen';

  @override
  String get filterNone => 'Kein Filter';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds Sekunden';
  }

  @override
  String get cleanTitlesTitle => 'Titel bereinigen (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => 'Entfernt Tags wie [Official Video], (Lyrics), yt1s.com aus Titeln';

  @override
  String get clearCacheTitle => 'Temporären Cache leeren';

  @override
  String get clearCacheSubtitle => 'Temporäre Dateien löschen und Cache zurücksetzen';

  @override
  String get cacheCleared => 'Temporärer Cache erfolgreich geleert!';

  @override
  String get carModeFullSubtitle => 'Vollbildmodus mit großen Tasten und schnellen Gesten fürs Auto';

  @override
  String get carModeAutoplayTitle => 'Autoplay im Automodus';

  @override
  String get carModeAutoplaySubtitle => 'Musik beim Öffnen des Automodus automatisch starten';

  @override
  String get autoCarModeAndroidAutoTitle => 'Mit Android Auto öffnen';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Automodus automatisch starten, wenn Android Auto aktiv ist';

  @override
  String get checkForUpdates => 'Nach Updates suchen';

  @override
  String installedVersion(String version) {
    return 'Installierte Version: v$version';
  }

  @override
  String get githubSourceCode => 'GitHub-Quellcode';

  @override
  String get softwareLicense => 'Softwarelizenz';

  @override
  String get licenseSubtitle => 'MIT-Lizenz • Open Source & Kostenlos';

  @override
  String get addToPlaylist => 'Zur Playlist hinzufügen';

  @override
  String get createAndAdd => 'Erstellen & hinzufügen';

  @override
  String addedToPlaylist(String name) {
    return 'Zu \"$name\" hinzugefügt';
  }

  @override
  String get noPlaylistsCreated => 'Noch keine Playlisten erstellt.';

  @override
  String shareSongOnApp(String title) {
    return 'Hör dir \"$title\" auf LocalSongs an!';
  }

  @override
  String shareError(String error) {
    return 'Fehler beim Teilen: $error';
  }

  @override
  String get audioFileDetailsTitle => 'Audiodatei-Details';

  @override
  String get labelTitle => 'Titel:';

  @override
  String get labelArtist => 'Künstler:';

  @override
  String get labelAlbum => 'Album:';

  @override
  String get labelFormat => 'Format:';

  @override
  String get labelSize => 'Größe:';

  @override
  String get labelFilePath => 'Dateipfad:';

  @override
  String get menuAddToPlaylist => 'Zur Playlist hinzufügen';

  @override
  String get menuShareFile => 'Datei teilen';

  @override
  String get menuFileDetails => 'Dateidetails';

  @override
  String get removeFromQueueTooltip => 'Aus Warteschlange entfernen';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes Minuten';
  }

  @override
  String get sleepTimerOneHour => '60 Minuten (1 Stunde)';

  @override
  String get disableTimer => 'Timer deaktivieren';

  @override
  String get sleepTimerDisabled => 'Sleep-Timer deaktiviert';

  @override
  String sleepTimerSet(String label) {
    return 'Timer auf $label eingestellt';
  }

  @override
  String get appUpToDate => 'Die App ist bereits auf dem neuesten Stand.';

  @override
  String get defaultReleaseNotes => 'Allgemeine Leistungsverbesserungen und Stabilitätskorrekturen.';

  @override
  String get newVersionAvailableBadge => 'NEUE VERSION VERFÜGBAR';

  @override
  String currentInstalledVersion(String version) {
    return 'Aktuell installierte Version: v$version';
  }

  @override
  String get whatsNewLabel => 'Neuerungen in diesem Update:';

  @override
  String get downloadAndUpdate => 'Herunterladen & Aktualisieren';

  @override
  String get later => 'Später';
}
