// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get unknownArtist => 'Artista sconosciuto';

  @override
  String get untitledTrack => 'Traccia senza titolo';

  @override
  String get unknownAlbum => 'Album sconosciuto';

  @override
  String get unknownSize => 'Dimensione sconosciuta';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annulla';

  @override
  String get close => 'Chiudi';

  @override
  String get create => 'Crea';

  @override
  String get delete => 'Elimina';

  @override
  String get clear => 'Svuota';

  @override
  String get play => 'Riproduci';

  @override
  String get shuffle => 'Casuale';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brani',
      one: '1 brano',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Ordina brani per';

  @override
  String get sortNewestLabel => 'Più recenti (Novità)';

  @override
  String get sortOldestLabel => 'Meno recenti';

  @override
  String get sortTitleAscLabel => 'Titolo (A - Z)';

  @override
  String get sortTitleDescLabel => 'Titolo (Z - A)';

  @override
  String get sortArtistAscLabel => 'Artista (A - Z)';

  @override
  String get sortNewestShort => 'Novità';

  @override
  String get sortOldestShort => 'Vecchi';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Artista';

  @override
  String get rescanLibraryTooltip => 'Riscansiona libreria';

  @override
  String get settingsAndInfo => 'Impostazioni & Info';

  @override
  String get searchHint => 'Cerca brano, artista o album...';

  @override
  String get tabSongs => 'BRANI';

  @override
  String get tabPlaylists => 'PLAYLIST';

  @override
  String get tabFolders => 'CARTELLE';

  @override
  String get noFoldersConfigured => 'Nessuna cartella configurata';

  @override
  String get noFoldersHint => 'Seleziona le cartelle del telefono contenenti la tua musica per iniziare.';

  @override
  String get addFolder => 'Aggiungi Cartella';

  @override
  String get noSongsFound => 'Nessun brano trovato nelle cartelle selezionate.';

  @override
  String get createNewPlaylist => 'Crea Nuova Playlist';

  @override
  String get favoriteSongs => 'Brani Preferiti';

  @override
  String get deletePlaylistTitle => 'Elimina Playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Vuoi eliminare \"$name\"?';
  }

  @override
  String get addFolderSubtitle => 'Seleziona un\'altra cartella contenente musica';

  @override
  String get noFoldersListHint => 'Nessuna cartella aggiunta. Tocca \"Aggiungi Cartella\" per iniziare.';

  @override
  String get newPlaylistTitle => 'Nuova Playlist';

  @override
  String get playlistNameHint => 'Nome della playlist';

  @override
  String get storagePermissionDenied => 'Permessi di archiviazione negati. Abilitali nelle impostazioni.';

  @override
  String folderAdded(String path) {
    return 'Cartella aggiunta: $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Errore durante la selezione: $error';
  }

  @override
  String get noSongsInPlaylist => 'Nessun brano in questa playlist.';

  @override
  String get nowPlayingHeader => 'IN RIPRODUZIONE';

  @override
  String get localLibrary => 'Libreria Locale';

  @override
  String get carModeTooltip => 'Modalità Guida';

  @override
  String get noTrackPlaying => 'Nessun brano in riproduzione';

  @override
  String get carModeTitle => 'Modalità Guida (Car Mode)';

  @override
  String get carModeShortSubtitle => 'Interfaccia a tutto schermo con tasti giganti';

  @override
  String get systemEqualizerTitle => 'Equalizzatore di Sistema';

  @override
  String get systemEqualizerShortSubtitle => 'Apri effetti audio nativi Android / Dolby';

  @override
  String get systemEqualizerUnavailable => 'Equalizzatore di sistema non disponibile.';

  @override
  String get shareAudioFile => 'Condividi file audio';

  @override
  String get shareAudioSubtitle => 'Invia brano tramite WhatsApp, Telegram, Quick Share';

  @override
  String shareTrackMessage(String title) {
    return 'Ascolta \"$title\"!';
  }

  @override
  String get sleepTimerTitle => 'Timer di spegnimento';

  @override
  String sleepTimerActive(int minutes) {
    return 'Attivo (spegnimento tra ~$minutes min)';
  }

  @override
  String get sleepTimerOff => 'Disattivato';

  @override
  String get playbackQueueTitle => 'Coda di riproduzione';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brani in coda',
      one: '1 brano in coda',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Dettagli traccia';

  @override
  String get fileInformationTitle => 'Informazioni file';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Titolo: $title\nArtista: $artist\nAlbum: $album\nDurata: $duration\n\nPercorso su dispositivo:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Riproduzione casuale senza ripetizioni';

  @override
  String rewindSecondsTooltip(int seconds) {
    return 'Indietro di $seconds sec';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return 'Avanti di $seconds sec';
  }

  @override
  String get repeatModeTooltip => 'Modalità ripetizione';

  @override
  String get carModeHeader => 'MODALITÀ GUIDA';

  @override
  String get exitCarModeTooltip => 'Esci dalla modalità guida';

  @override
  String get noTrack => 'Nessun brano';

  @override
  String get selectSong => 'Seleziona una canzone';

  @override
  String get carModeGestureHint => 'Tocca = Play/Pausa • Swipe = Brani • Doppio tocco = Preferito';

  @override
  String get carModeFeedbackStarted => 'RIPRODUZIONE AVVIATA';

  @override
  String get carModeFeedbackMusicStarted => 'MUSICA AVVIATA';

  @override
  String get carModeFeedbackPaused => 'PAUSA';

  @override
  String get carModeFeedbackPlay => 'RIPRODUCI';

  @override
  String get carModeFeedbackFavAdded => 'AGGIUNTO AI PREFERITI';

  @override
  String get carModeFeedbackFavRemoved => 'RIMOSSO DAI PREFERITI';

  @override
  String get carModeFeedbackNext => 'BRANO SUCCESSIVO';

  @override
  String get carModeFeedbackPrevious => 'BRANO PRECEDENTE';

  @override
  String get sectionLibraryStats => 'Statistiche Libreria';

  @override
  String get sectionAppearance => 'Personalizzazione Grafica';

  @override
  String get sectionAudioPlayback => 'Audio & Riproduzione';

  @override
  String get sectionLibraryCleanup => 'Libreria & Pulizia';

  @override
  String get sectionTools => 'Strumenti';

  @override
  String get sectionAboutUpdates => 'Informazioni & Aggiornamenti';

  @override
  String get statSongs => 'Brani';

  @override
  String get statAudioSpace => 'Spazio Audio';

  @override
  String get statPlaylists => 'Playlist';

  @override
  String get statFolders => 'Cartelle';

  @override
  String get languageTitle => 'Lingua';

  @override
  String get languageSubtitle => 'Cambia la lingua dell\'interfaccia dell\'app';

  @override
  String get accentColorTitle => 'Colore Principale (Accent)';

  @override
  String get amoledBlackTitle => 'Nero Assoluto AMOLED';

  @override
  String get amoledBlackSubtitle => 'Sfondo completamente nero (#000000) ideale per schermi OLED';

  @override
  String get wavySeekBarTitle => 'Seekbar a Onda Fluida';

  @override
  String get wavySeekBarSubtitle => 'Mostra la barra di riproduzione dinamica a onde anziché la linea dritta';

  @override
  String get systemEqualizerSubtitle => 'Apri il pannello effetti audio nativo di Android / Dolby Atmos';

  @override
  String get systemEqualizerNotFound => 'Nessun equalizzatore nativo trovato su questo dispositivo.';

  @override
  String get playbackSpeedTitle => 'Velocità di riproduzione';

  @override
  String get playbackSpeedNormal => '1.0x (Normale)';

  @override
  String get seekStepTitle => 'Salto avanti/indietro';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondi';
  }

  @override
  String get shortAudioFilterTitle => 'Filtro audio brevi (WhatsApp/Notifiche)';

  @override
  String get shortAudioFilterSubtitle => 'Ignora automaticamente file brevissimi, memo vocali e suonerie';

  @override
  String get filterNone => 'Nessun filtro';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds secondi';
  }

  @override
  String get cleanTitlesTitle => 'Pulisci titoli brani (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => 'Rimuove tag come [Official Video], (Lyrics), yt1s.com dai titoli';

  @override
  String get clearCacheTitle => 'Svuota cache temporanea';

  @override
  String get clearCacheSubtitle => 'Elimina file temporanei e reimposta cache';

  @override
  String get cacheCleared => 'Cache temporanea svuotata con successo!';

  @override
  String get carModeFullSubtitle => 'Interfaccia a tutto schermo con tasti giganti e gesture rapide per l\'auto';

  @override
  String get carModeAutoplayTitle => 'Autoplay in Modalità Guida';

  @override
  String get carModeAutoplaySubtitle => 'Avvia automaticamente la musica quando apri la Modalità Guida';

  @override
  String get autoCarModeAndroidAutoTitle => 'Apri con Android Auto';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Attiva automaticamente la Modalità Guida quando il telefono entra in Car Mode';

  @override
  String get checkForUpdates => 'Controlla aggiornamenti';

  @override
  String installedVersion(String version) {
    return 'Versione installata: v$version';
  }

  @override
  String get githubSourceCode => 'Codice Sorgente GitHub';

  @override
  String get softwareLicense => 'Licenza Software';

  @override
  String get licenseSubtitle => 'MIT License • Open Source & Gratuita';

  @override
  String get addToPlaylist => 'Aggiungi a playlist';

  @override
  String get createAndAdd => 'Crea e aggiungi';

  @override
  String addedToPlaylist(String name) {
    return 'Aggiunto a \"$name\"';
  }

  @override
  String get noPlaylistsCreated => 'Nessuna playlist creata.';

  @override
  String shareSongOnApp(String title) {
    return 'Ascolta \"$title\" su LocalSongs!';
  }

  @override
  String shareError(String error) {
    return 'Errore condivisione: $error';
  }

  @override
  String get audioFileDetailsTitle => 'Dettagli File Audio';

  @override
  String get labelTitle => 'Titolo:';

  @override
  String get labelArtist => 'Artista:';

  @override
  String get labelAlbum => 'Album:';

  @override
  String get labelFormat => 'Formato:';

  @override
  String get labelSize => 'Dimensione:';

  @override
  String get labelFilePath => 'Percorso file:';

  @override
  String get menuAddToPlaylist => 'Aggiungi a playlist';

  @override
  String get menuShareFile => 'Condividi file';

  @override
  String get menuFileDetails => 'Dettagli file';

  @override
  String get removeFromQueueTooltip => 'Rimuovi dalla coda';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minuti';
  }

  @override
  String get sleepTimerOneHour => '60 minuti (1 ora)';

  @override
  String get disableTimer => 'Disattiva timer';

  @override
  String get sleepTimerDisabled => 'Timer di spegnimento disattivato';

  @override
  String sleepTimerSet(String label) {
    return 'Timer impostato su $label';
  }

  @override
  String get appUpToDate => 'L\'applicazione è già aggiornata all\'ultima versione.';

  @override
  String get defaultReleaseNotes => 'Miglioramenti generali delle prestazioni e correzioni di stabilità.';

  @override
  String get newVersionAvailableBadge => 'NUOVA VERSIONE DISPONIBILE';

  @override
  String currentInstalledVersion(String version) {
    return 'Versione corrente installata: v$version';
  }

  @override
  String get whatsNewLabel => 'Novità dell\'aggiornamento:';

  @override
  String get downloadAndUpdate => 'Scarica e Aggiorna';

  @override
  String get later => 'Più tardi';
}
