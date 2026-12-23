// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get unknownArtist => 'Artiste inconnu';

  @override
  String get untitledTrack => 'Piste sans titre';

  @override
  String get unknownAlbum => 'Album inconnu';

  @override
  String get unknownSize => 'Taille inconnue';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Annuler';

  @override
  String get close => 'Fermer';

  @override
  String get create => 'Créer';

  @override
  String get delete => 'Supprimer';

  @override
  String get clear => 'Vider';

  @override
  String get play => 'Lire';

  @override
  String get shuffle => 'Aléatoire';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres',
      one: '1 titre',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Trier les titres par';

  @override
  String get sortNewestLabel => 'Plus récents';

  @override
  String get sortOldestLabel => 'Plus anciens';

  @override
  String get sortTitleAscLabel => 'Titre (A - Z)';

  @override
  String get sortTitleDescLabel => 'Titre (Z - A)';

  @override
  String get sortArtistAscLabel => 'Artiste (A - Z)';

  @override
  String get sortNewestShort => 'Récents';

  @override
  String get sortOldestShort => 'Anciens';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Artiste';

  @override
  String get rescanLibraryTooltip => 'Rescanner la bibliothèque';

  @override
  String get settingsAndInfo => 'Paramètres & Info';

  @override
  String get searchHint => 'Rechercher titre, artiste ou album...';

  @override
  String get tabSongs => 'TITRES';

  @override
  String get tabPlaylists => 'PLAYLISTS';

  @override
  String get tabFolders => 'DOSSIERS';

  @override
  String get noFoldersConfigured => 'Aucun dossier configuré';

  @override
  String get noFoldersHint => 'Sélectionnez les dossiers contenant votre musique sur l\'appareil pour commencer.';

  @override
  String get addFolder => 'Ajouter un dossier';

  @override
  String get noSongsFound => 'Aucun titre trouvé dans les dossiers sélectionnés.';

  @override
  String get createNewPlaylist => 'Créer une nouvelle playlist';

  @override
  String get favoriteSongs => 'Titres favoris';

  @override
  String get deletePlaylistTitle => 'Supprimer la playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Voulez-vous supprimer \"$name\" ?';
  }

  @override
  String get addFolderSubtitle => 'Sélectionner un autre dossier musical';

  @override
  String get noFoldersListHint => 'Aucun dossier ajouté. Touchez \"Ajouter un dossier\" pour commencer.';

  @override
  String get newPlaylistTitle => 'Nouvelle playlist';

  @override
  String get playlistNameHint => 'Nom de la playlist';

  @override
  String get storagePermissionDenied => 'Autorisations de stockage refusées. Activez-les dans les paramètres.';

  @override
  String folderAdded(String path) {
    return 'Dossier ajouté : $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Erreur lors de la sélection : $error';
  }

  @override
  String get noSongsInPlaylist => 'Aucun titre dans cette playlist.';

  @override
  String get nowPlayingHeader => 'LECTURE EN COURS';

  @override
  String get localLibrary => 'Bibliothèque locale';

  @override
  String get carModeTooltip => 'Mode voiture';

  @override
  String get noTrackPlaying => 'Aucun titre en lecture';

  @override
  String get carModeTitle => 'Mode voiture (Car Mode)';

  @override
  String get carModeShortSubtitle => 'Interface plein écran avec boutons géants';

  @override
  String get systemEqualizerTitle => 'Égaliseur système';

  @override
  String get systemEqualizerShortSubtitle => 'Ouvrir les effets audio Android / Dolby';

  @override
  String get systemEqualizerUnavailable => 'L\'égaliseur système n\'est pas disponible.';

  @override
  String get shareAudioFile => 'Partager le fichier audio';

  @override
  String get shareAudioSubtitle => 'Envoyer via WhatsApp, Telegram, Quick Share';

  @override
  String shareTrackMessage(String title) {
    return 'Écoute \"$title\" !';
  }

  @override
  String get sleepTimerTitle => 'Minuteur de veille';

  @override
  String sleepTimerActive(int minutes) {
    return 'Actif (arrêt dans ~$minutes min)';
  }

  @override
  String get sleepTimerOff => 'Désactivé';

  @override
  String get playbackQueueTitle => 'File d\'attente';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count titres en attente',
      one: '1 titre en attente',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Détails du titre';

  @override
  String get fileInformationTitle => 'Informations du fichier';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Titre : $title\nArtiste : $artist\nAlbum : $album\nDurée : $duration\n\nChemin sur l\'appareil :\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Lecture aléatoire sans répétition';

  @override
  String rewindSecondsTooltip(int seconds) {
    return 'Reculer de $seconds s';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return 'Avancer de $seconds s';
  }

  @override
  String get repeatModeTooltip => 'Mode répétition';

  @override
  String get carModeHeader => 'MODE VOITURE';

  @override
  String get exitCarModeTooltip => 'Quitter le mode voiture';

  @override
  String get noTrack => 'Aucun titre';

  @override
  String get selectSong => 'Sélectionnez un titre';

  @override
  String get carModeGestureHint => 'Toucher = Lecture/Pause • Glisser = Pistes • Double tap = Favori';

  @override
  String get carModeFeedbackStarted => 'LECTURE LANCÉE';

  @override
  String get carModeFeedbackMusicStarted => 'MUSIQUE LANCÉE';

  @override
  String get carModeFeedbackPaused => 'PAUSE';

  @override
  String get carModeFeedbackPlay => 'LECTURE';

  @override
  String get carModeFeedbackFavAdded => 'AJOUTÉ AUX FAVORIS';

  @override
  String get carModeFeedbackFavRemoved => 'RETIRÉ DES FAVORIS';

  @override
  String get carModeFeedbackNext => 'TITRE SUIVANT';

  @override
  String get carModeFeedbackPrevious => 'TITRE PRÉCÉDENT';

  @override
  String get sectionLibraryStats => 'Statistiques de la bibliothèque';

  @override
  String get sectionAppearance => 'Apparence & Thème';

  @override
  String get sectionAudioPlayback => 'Audio & Lecture';

  @override
  String get sectionLibraryCleanup => 'Bibliothèque & Nettoyage';

  @override
  String get sectionTools => 'Outils';

  @override
  String get sectionAboutUpdates => 'À propos & Mises à jour';

  @override
  String get statSongs => 'Titres';

  @override
  String get statAudioSpace => 'Espace audio';

  @override
  String get statPlaylists => 'Playlists';

  @override
  String get statFolders => 'Dossiers';

  @override
  String get languageTitle => 'Langue';

  @override
  String get languageSubtitle => 'Changer la langue de l\'interface';

  @override
  String get accentColorTitle => 'Couleur d\'accentuation';

  @override
  String get amoledBlackTitle => 'Noir pur AMOLED';

  @override
  String get amoledBlackSubtitle => 'Fond noir pur (#000000) idéal pour les écrans OLED';

  @override
  String get wavySeekBarTitle => 'Barre de progression ondulée';

  @override
  String get wavySeekBarSubtitle => 'Afficher l\'onde animée au lieu d\'une ligne droite';

  @override
  String get systemEqualizerSubtitle => 'Ouvrir le panneau d\'effets audio Android / Dolby Atmos';

  @override
  String get systemEqualizerNotFound => 'Aucun égaliseur natif trouvé sur cet appareil.';

  @override
  String get playbackSpeedTitle => 'Vitesse de lecture';

  @override
  String get playbackSpeedNormal => '1.0x (Normale)';

  @override
  String get seekStepTitle => 'Saut avant/arrière';

  @override
  String secondsCount(int seconds) {
    return '$seconds secondes';
  }

  @override
  String get shortAudioFilterTitle => 'Filtre audio court (Vocaux/Notifications)';

  @override
  String get shortAudioFilterSubtitle => 'Ignorer les fichiers très courts, mémos vocaux et sonneries';

  @override
  String get filterNone => 'Aucun filtre';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds secondes';
  }

  @override
  String get cleanTitlesTitle => 'Nettoyer les titres (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => 'Supprime les tags comme [Official Video], (Lyrics), yt1s.com';

  @override
  String get clearCacheTitle => 'Vider le cache temporaire';

  @override
  String get clearCacheSubtitle => 'Supprimer les fichiers temporaires et réinitialiser le cache';

  @override
  String get cacheCleared => 'Cache temporaire vidé avec succès !';

  @override
  String get carModeFullSubtitle => 'Interface plein écran avec grands boutons et gestes rapides';

  @override
  String get carModeAutoplayTitle => 'Lecture auto en mode voiture';

  @override
  String get carModeAutoplaySubtitle => 'Démarrer la musique automatiquement à l\'ouverture du mode voiture';

  @override
  String get autoCarModeAndroidAutoTitle => 'Ouvrir avec Android Auto';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Activer le mode voiture automatiquement avec Android Auto';

  @override
  String get checkForUpdates => 'Rechercher des mises à jour';

  @override
  String installedVersion(String version) {
    return 'Version installée : v$version';
  }

  @override
  String get githubSourceCode => 'Code source GitHub';

  @override
  String get softwareLicense => 'Licence logicielle';

  @override
  String get licenseSubtitle => 'Licence MIT • Open Source & Gratuit';

  @override
  String get addToPlaylist => 'Ajouter à une playlist';

  @override
  String get createAndAdd => 'Créer et ajouter';

  @override
  String addedToPlaylist(String name) {
    return 'Ajouté à \"$name\"';
  }

  @override
  String get noPlaylistsCreated => 'Aucune playlist créée.';

  @override
  String shareSongOnApp(String title) {
    return 'Écoute \"$title\" sur LocalSongs !';
  }

  @override
  String shareError(String error) {
    return 'Erreur de partage : $error';
  }

  @override
  String get audioFileDetailsTitle => 'Détails du fichier audio';

  @override
  String get labelTitle => 'Titre :';

  @override
  String get labelArtist => 'Artiste :';

  @override
  String get labelAlbum => 'Album :';

  @override
  String get labelFormat => 'Format :';

  @override
  String get labelSize => 'Taille :';

  @override
  String get labelFilePath => 'Chemin du fichier :';

  @override
  String get menuAddToPlaylist => 'Ajouter à une playlist';

  @override
  String get menuShareFile => 'Partager le fichier';

  @override
  String get menuFileDetails => 'Détails du fichier';

  @override
  String get removeFromQueueTooltip => 'Retirer de la file d\'attente';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minutes';
  }

  @override
  String get sleepTimerOneHour => '60 minutes (1 heure)';

  @override
  String get disableTimer => 'Désactiver le minuteur';

  @override
  String get sleepTimerDisabled => 'Minuteur de veille désactivé';

  @override
  String sleepTimerSet(String label) {
    return 'Minuteur réglé sur $label';
  }

  @override
  String get appUpToDate => 'L\'application est déjà à jour.';

  @override
  String get defaultReleaseNotes => 'Améliorations générales des performances et corrections de bugs.';

  @override
  String get newVersionAvailableBadge => 'NOUVELLE VERSION DISPONIBLE';

  @override
  String currentInstalledVersion(String version) {
    return 'Version actuellement installée : v$version';
  }

  @override
  String get whatsNewLabel => 'Nouveautés de la mise à jour :';

  @override
  String get downloadAndUpdate => 'Télécharger et mettre à jour';

  @override
  String get later => 'Plus tard';
}
