// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get unknownArtist => 'Artista desconocido';

  @override
  String get untitledTrack => 'Pista sin título';

  @override
  String get unknownAlbum => 'Álbum desconocido';

  @override
  String get unknownSize => 'Tamaño desconocido';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get create => 'Crear';

  @override
  String get delete => 'Eliminar';

  @override
  String get clear => 'Limpiar';

  @override
  String get play => 'Reproducir';

  @override
  String get shuffle => 'Aleatorio';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canción',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Ordenar canciones por';

  @override
  String get sortNewestLabel => 'Más recientes';

  @override
  String get sortOldestLabel => 'Más antiguas';

  @override
  String get sortTitleAscLabel => 'Título (A - Z)';

  @override
  String get sortTitleDescLabel => 'Título (Z - A)';

  @override
  String get sortArtistAscLabel => 'Artista (A - Z)';

  @override
  String get sortNewestShort => 'Recientes';

  @override
  String get sortOldestShort => 'Antiguas';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Artista';

  @override
  String get rescanLibraryTooltip => 'Volver a escanear biblioteca';

  @override
  String get settingsAndInfo => 'Ajustes e Info';

  @override
  String get searchHint => 'Buscar canción, artista o álbum...';

  @override
  String get tabSongs => 'CANCIONES';

  @override
  String get tabPlaylists => 'PLAYLISTS';

  @override
  String get tabFolders => 'CARPETAS';

  @override
  String get noFoldersConfigured => 'No hay carpetas configuradas';

  @override
  String get noFoldersHint => 'Selecciona las carpetas de tu teléfono que contienen música para empezar.';

  @override
  String get addFolder => 'Añadir carpeta';

  @override
  String get noSongsFound => 'No se encontraron canciones en las carpetas seleccionadas.';

  @override
  String get createNewPlaylist => 'Crear nueva playlist';

  @override
  String get favoriteSongs => 'Canciones favoritas';

  @override
  String get deletePlaylistTitle => 'Eliminar playlist';

  @override
  String deletePlaylistConfirm(String name) {
    return '¿Quieres eliminar \"$name\"?';
  }

  @override
  String get addFolderSubtitle => 'Selecciona otra carpeta con música';

  @override
  String get noFoldersListHint => 'No se han añadido carpetas. Pulsa \"Añadir carpeta\" para empezar.';

  @override
  String get newPlaylistTitle => 'Nueva playlist';

  @override
  String get playlistNameHint => 'Nombre de la playlist';

  @override
  String get storagePermissionDenied => 'Permisos de almacenamiento denegados. Actívalos en los ajustes.';

  @override
  String folderAdded(String path) {
    return 'Carpeta añadida: $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Error al seleccionar: $error';
  }

  @override
  String get noSongsInPlaylist => 'No hay canciones en esta playlist.';

  @override
  String get nowPlayingHeader => 'REPRODUCIENDO';

  @override
  String get localLibrary => 'Biblioteca local';

  @override
  String get carModeTooltip => 'Modo coche';

  @override
  String get noTrackPlaying => 'Ninguna canción reproduciéndose';

  @override
  String get carModeTitle => 'Modo coche (Car Mode)';

  @override
  String get carModeShortSubtitle => 'Interfaz a pantalla completa con botones grandes';

  @override
  String get systemEqualizerTitle => 'Ecualizador del sistema';

  @override
  String get systemEqualizerShortSubtitle => 'Abrir efectos de audio nativos Android / Dolby';

  @override
  String get systemEqualizerUnavailable => 'El ecualizador del sistema no está disponible.';

  @override
  String get shareAudioFile => 'Compartir archivo de audio';

  @override
  String get shareAudioSubtitle => 'Enviar por WhatsApp, Telegram, Quick Share';

  @override
  String shareTrackMessage(String title) {
    return '¡Escucha \"$title\"!';
  }

  @override
  String get sleepTimerTitle => 'Temporizador';

  @override
  String sleepTimerActive(int minutes) {
    return 'Activo (se detendrá en ~$minutes min)';
  }

  @override
  String get sleepTimerOff => 'Desactivado';

  @override
  String get playbackQueueTitle => 'Cola de reproducción';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones en cola',
      one: '1 canción en cola',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Detalles de la pista';

  @override
  String get fileInformationTitle => 'Información del archivo';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Título: $title\nArtista: $artist\nÁlbum: $album\nDuración: $duration\n\nRuta en el dispositivo:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Aleatorio sin repeticiones';

  @override
  String rewindSecondsTooltip(int seconds) {
    return 'Retroceder $seconds s';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return 'Avanzar $seconds s';
  }

  @override
  String get repeatModeTooltip => 'Modo repetición';

  @override
  String get carModeHeader => 'MODO COCHE';

  @override
  String get exitCarModeTooltip => 'Salir del modo coche';

  @override
  String get noTrack => 'Sin canción';

  @override
  String get selectSong => 'Selecciona una canción';

  @override
  String get carModeGestureHint => 'Tocar = Play/Pausa • Deslizar = Pistas • Doble toque = Favorito';

  @override
  String get carModeFeedbackStarted => 'REPRODUCCIÓN INICIADA';

  @override
  String get carModeFeedbackMusicStarted => 'MÚSICA INICIADA';

  @override
  String get carModeFeedbackPaused => 'PAUSA';

  @override
  String get carModeFeedbackPlay => 'REPRODUCIR';

  @override
  String get carModeFeedbackFavAdded => 'AÑADIDO A FAVORITOS';

  @override
  String get carModeFeedbackFavRemoved => 'ELIMINADO DE FAVORITOS';

  @override
  String get carModeFeedbackNext => 'SIGUIENTE CANCIÓN';

  @override
  String get carModeFeedbackPrevious => 'CANCIÓN ANTERIOR';

  @override
  String get sectionLibraryStats => 'Estadísticas de la biblioteca';

  @override
  String get sectionAppearance => 'Apariencia y tema';

  @override
  String get sectionAudioPlayback => 'Audio y reproducción';

  @override
  String get sectionLibraryCleanup => 'Biblioteca y limpieza';

  @override
  String get sectionTools => 'Herramientas';

  @override
  String get sectionAboutUpdates => 'Información y actualizaciones';

  @override
  String get statSongs => 'Canciones';

  @override
  String get statAudioSpace => 'Espacio audio';

  @override
  String get statPlaylists => 'Playlists';

  @override
  String get statFolders => 'Carpetas';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageSubtitle => 'Cambia el idioma de la interfaz';

  @override
  String get accentColorTitle => 'Color de acento';

  @override
  String get amoledBlackTitle => 'Negro puro AMOLED';

  @override
  String get amoledBlackSubtitle => 'Fondo negro puro (#000000), ideal para pantallas OLED';

  @override
  String get wavySeekBarTitle => 'Barra de progreso ondulada';

  @override
  String get wavySeekBarSubtitle => 'Mostrar la barra animada con ondas en lugar de una línea recta';

  @override
  String get systemEqualizerSubtitle => 'Abrir el panel nativo de efectos de audio Android / Dolby Atmos';

  @override
  String get systemEqualizerNotFound => 'No se encontró un ecualizador nativo en este dispositivo.';

  @override
  String get playbackSpeedTitle => 'Velocidad de reproducción';

  @override
  String get playbackSpeedNormal => '1.0x (Normal)';

  @override
  String get seekStepTitle => 'Salto adelante/atrás';

  @override
  String secondsCount(int seconds) {
    return '$seconds segundos';
  }

  @override
  String get shortAudioFilterTitle => 'Filtro de audio corto (Notas/Notificaciones)';

  @override
  String get shortAudioFilterSubtitle => 'Ignora archivos muy cortos, notas de voz y tonos';

  @override
  String get filterNone => 'Sin filtro';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds segundos';
  }

  @override
  String get cleanTitlesTitle => 'Limpiar títulos (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => 'Elimina etiquetas como [Official Video], (Lyrics), yt1s.com';

  @override
  String get clearCacheTitle => 'Vaciar caché temporal';

  @override
  String get clearCacheSubtitle => 'Elimina archivos temporales y restablece la caché';

  @override
  String get cacheCleared => '¡Caché temporal vaciada con éxito!';

  @override
  String get carModeFullSubtitle => 'Interfaz a pantalla completa con botones grandes y gestos rápidos';

  @override
  String get carModeAutoplayTitle => 'Autoplay en modo coche';

  @override
  String get carModeAutoplaySubtitle => 'Inicia la música automáticamente al abrir el modo coche';

  @override
  String get autoCarModeAndroidAutoTitle => 'Abrir con Android Auto';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Activar el modo coche automáticamente con Android Auto';

  @override
  String get checkForUpdates => 'Buscar actualizaciones';

  @override
  String installedVersion(String version) {
    return 'Versión instalada: v$version';
  }

  @override
  String get githubSourceCode => 'Código fuente en GitHub';

  @override
  String get softwareLicense => 'Licencia de software';

  @override
  String get licenseSubtitle => 'Licencia MIT • Open Source y gratuita';

  @override
  String get addToPlaylist => 'Añadir a playlist';

  @override
  String get createAndAdd => 'Crear y añadir';

  @override
  String addedToPlaylist(String name) {
    return 'Añadido a \"$name\"';
  }

  @override
  String get noPlaylistsCreated => 'Aún no hay playlists creadas.';

  @override
  String shareSongOnApp(String title) {
    return '¡Escucha \"$title\" en LocalSongs!';
  }

  @override
  String shareError(String error) {
    return 'Error al compartir: $error';
  }

  @override
  String get audioFileDetailsTitle => 'Detalles del archivo de audio';

  @override
  String get labelTitle => 'Título:';

  @override
  String get labelArtist => 'Artista:';

  @override
  String get labelAlbum => 'Álbum:';

  @override
  String get labelFormat => 'Formato:';

  @override
  String get labelSize => 'Tamaño:';

  @override
  String get labelFilePath => 'Ruta del archivo:';

  @override
  String get menuAddToPlaylist => 'Añadir a playlist';

  @override
  String get menuShareFile => 'Compartir archivo';

  @override
  String get menuFileDetails => 'Detalles del archivo';

  @override
  String get removeFromQueueTooltip => 'Quitar de la cola';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes minutos';
  }

  @override
  String get sleepTimerOneHour => '60 minutos (1 hora)';

  @override
  String get disableTimer => 'Desactivar temporizador';

  @override
  String get sleepTimerDisabled => 'Temporizador desactivado';

  @override
  String sleepTimerSet(String label) {
    return 'Temporizador configurado a $label';
  }

  @override
  String get appUpToDate => 'La aplicación ya está actualizada.';

  @override
  String get defaultReleaseNotes => 'Mejoras generales de rendimiento y correcciones de estabilidad.';

  @override
  String get newVersionAvailableBadge => 'NUEVA VERSIÓN DISPONIBLE';

  @override
  String currentInstalledVersion(String version) {
    return 'Versión actual instalada: v$version';
  }

  @override
  String get whatsNewLabel => 'Novedades de la actualización:';

  @override
  String get downloadAndUpdate => 'Descargar y actualizar';

  @override
  String get later => 'Más tarde';
}
