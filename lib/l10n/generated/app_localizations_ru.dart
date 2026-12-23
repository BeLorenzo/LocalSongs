// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get unknownArtist => 'Неизвестный исполнитель';

  @override
  String get untitledTrack => 'Без названия';

  @override
  String get unknownAlbum => 'Неизвестный альбом';

  @override
  String get unknownSize => 'Неизвестный размер';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Отмена';

  @override
  String get close => 'Закрыть';

  @override
  String get create => 'Создать';

  @override
  String get delete => 'Удалить';

  @override
  String get clear => 'Очистить';

  @override
  String get play => 'Воспроизвести';

  @override
  String get shuffle => 'Перемешать';

  @override
  String songsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треков',
      many: '$count треков',
      few: '$count трека',
      one: '$count трек',
    );
    return '$_temp0';
  }

  @override
  String get sortSongsBy => 'Сортировать треки';

  @override
  String get sortNewestLabel => 'Сначала новые';

  @override
  String get sortOldestLabel => 'Сначала старые';

  @override
  String get sortTitleAscLabel => 'Название (A - Z)';

  @override
  String get sortTitleDescLabel => 'Название (Z - A)';

  @override
  String get sortArtistAscLabel => 'Исполнитель (A - Z)';

  @override
  String get sortNewestShort => 'Новые';

  @override
  String get sortOldestShort => 'Старые';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'Исполн.';

  @override
  String get rescanLibraryTooltip => 'Пересканировать библиотеку';

  @override
  String get settingsAndInfo => 'Настройки и инфо';

  @override
  String get searchHint => 'Поиск трека, исполнителя или альбома...';

  @override
  String get tabSongs => 'ТРЕКИ';

  @override
  String get tabPlaylists => 'ПЛЕЙЛИСТЫ';

  @override
  String get tabFolders => 'ПАПКИ';

  @override
  String get noFoldersConfigured => 'Папки не настроены';

  @override
  String get noFoldersHint => 'Выберите папки с музыкой на устройстве, чтобы начать.';

  @override
  String get addFolder => 'Добавить папку';

  @override
  String get noSongsFound => 'В выбранных папках треки не найдены.';

  @override
  String get createNewPlaylist => 'Создать плейлист';

  @override
  String get favoriteSongs => 'Избранные треки';

  @override
  String get deletePlaylistTitle => 'Удалить плейлист';

  @override
  String deletePlaylistConfirm(String name) {
    return 'Удалить «$name»?';
  }

  @override
  String get addFolderSubtitle => 'Выбрать другую папку с музыкой';

  @override
  String get noFoldersListHint => 'Папки ещё не добавлены. Нажмите «Добавить папку».';

  @override
  String get newPlaylistTitle => 'Новый плейлист';

  @override
  String get playlistNameHint => 'Название плейлиста';

  @override
  String get storagePermissionDenied => 'Доступ к хранилищу запрещён. Включите его в настройках.';

  @override
  String folderAdded(String path) {
    return 'Папка добавлена: $path';
  }

  @override
  String folderSelectError(String error) {
    return 'Ошибка при выборе: $error';
  }

  @override
  String get noSongsInPlaylist => 'В этом плейлисте нет треков.';

  @override
  String get nowPlayingHeader => 'СЕЙЧАС ИГРАЕТ';

  @override
  String get localLibrary => 'Локальная библиотека';

  @override
  String get carModeTooltip => 'Режим вождения';

  @override
  String get noTrackPlaying => 'Ничего не воспроизводится';

  @override
  String get carModeTitle => 'Режим вождения (Car Mode)';

  @override
  String get carModeShortSubtitle => 'Полноэкранный интерфейс с крупными кнопками';

  @override
  String get systemEqualizerTitle => 'Системный эквалайзер';

  @override
  String get systemEqualizerShortSubtitle => 'Открыть аудиоэффекты Android / Dolby';

  @override
  String get systemEqualizerUnavailable => 'Системный эквалайзер недоступен.';

  @override
  String get shareAudioFile => 'Поделиться аудиофайлом';

  @override
  String get shareAudioSubtitle => 'Отправить через WhatsApp, Telegram, Quick Share';

  @override
  String shareTrackMessage(String title) {
    return 'Послушай «$title»!';
  }

  @override
  String get sleepTimerTitle => 'Таймер сна';

  @override
  String sleepTimerActive(int minutes) {
    return 'Активен (остановка через ~$minutes мин)';
  }

  @override
  String get sleepTimerOff => 'Выключен';

  @override
  String get playbackQueueTitle => 'Очередь воспроизведения';

  @override
  String queueSongsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count треков в очереди',
      many: '$count треков в очереди',
      few: '$count трека в очереди',
      one: '$count трек в очереди',
    );
    return '$_temp0';
  }

  @override
  String get trackDetails => 'Детали трека';

  @override
  String get fileInformationTitle => 'Информация о файле';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'Название: $title\nИсполнитель: $artist\nАльбом: $album\nДлительность: $duration\n\nПуть на устройстве:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => 'Случайный порядок без повторов';

  @override
  String rewindSecondsTooltip(int seconds) {
    return 'Назад на $seconds сек';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return 'Вперёд на $seconds сек';
  }

  @override
  String get repeatModeTooltip => 'Режим повтора';

  @override
  String get carModeHeader => 'РЕЖИМ ВОЖДЕНИЯ';

  @override
  String get exitCarModeTooltip => 'Выйти из режима вождения';

  @override
  String get noTrack => 'Нет трека';

  @override
  String get selectSong => 'Выберите трек';

  @override
  String get carModeGestureHint => 'Тап = Пауза/Пуск • Свайп = Треки • Двойной тап = Избранное';

  @override
  String get carModeFeedbackStarted => 'ВОСПРОИЗВЕДЕНИЕ НАЧАТО';

  @override
  String get carModeFeedbackMusicStarted => 'МУЗЫКА ЗАПУЩЕНА';

  @override
  String get carModeFeedbackPaused => 'ПАУЗА';

  @override
  String get carModeFeedbackPlay => 'ВОСПРОИЗВЕДЕНИЕ';

  @override
  String get carModeFeedbackFavAdded => 'ДОБАВЛЕНО В ИЗБРАННОЕ';

  @override
  String get carModeFeedbackFavRemoved => 'УДАЛЕНО ИЗ ИЗБРАННОГО';

  @override
  String get carModeFeedbackNext => 'СЛЕДУЮЩИЙ ТРЕК';

  @override
  String get carModeFeedbackPrevious => 'ПРЕДЫДУЩИЙ ТРЕК';

  @override
  String get sectionLibraryStats => 'Статистика библиотеки';

  @override
  String get sectionAppearance => 'Внешний вид и тема';

  @override
  String get sectionAudioPlayback => 'Аудио и воспроизведение';

  @override
  String get sectionLibraryCleanup => 'Библиотека и очистка';

  @override
  String get sectionTools => 'Инструменты';

  @override
  String get sectionAboutUpdates => 'О приложении и обновления';

  @override
  String get statSongs => 'Треки';

  @override
  String get statAudioSpace => 'Объём';

  @override
  String get statPlaylists => 'Плейлисты';

  @override
  String get statFolders => 'Папки';

  @override
  String get languageTitle => 'Язык';

  @override
  String get languageSubtitle => 'Сменить язык интерфейса приложения';

  @override
  String get accentColorTitle => 'Акцентный цвет';

  @override
  String get amoledBlackTitle => 'Чистый чёрный AMOLED';

  @override
  String get amoledBlackSubtitle => 'Чисто чёрный фон (#000000), идеально для OLED-экранов';

  @override
  String get wavySeekBarTitle => 'Волнистая полоса прогресса';

  @override
  String get wavySeekBarSubtitle => 'Анимированная волна вместо прямой линии';

  @override
  String get systemEqualizerSubtitle => 'Открыть системную панель аудиоэффектов Android / Dolby Atmos';

  @override
  String get systemEqualizerNotFound => 'На устройстве не найден системный эквалайзер.';

  @override
  String get playbackSpeedTitle => 'Скорость воспроизведения';

  @override
  String get playbackSpeedNormal => '1.0x (Обычная)';

  @override
  String get seekStepTitle => 'Шаг перемотки';

  @override
  String secondsCount(int seconds) {
    return '$seconds сек';
  }

  @override
  String get shortAudioFilterTitle => 'Фильтр коротких аудио (Голосовые/Звуки)';

  @override
  String get shortAudioFilterSubtitle => 'Автоматически скрывать очень короткие файлы и рингтоны';

  @override
  String get filterNone => 'Без фильтра';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '> $seconds сек';
  }

  @override
  String get cleanTitlesTitle => 'Очистка названий (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => 'Удаляет теги вроде [Official Video], (Lyrics), yt1s.com';

  @override
  String get clearCacheTitle => 'Очистить временный кэш';

  @override
  String get clearCacheSubtitle => 'Удалить временные файлы и сбросить кэш';

  @override
  String get cacheCleared => 'Временный кэш успешно очищен!';

  @override
  String get carModeFullSubtitle => 'Полноэкранный интерфейс с крупными кнопками и жестами для авто';

  @override
  String get carModeAutoplayTitle => 'Автовоспроизведение в режиме вождения';

  @override
  String get carModeAutoplaySubtitle => 'Автоматически включать музыку при открытии режима вождения';

  @override
  String get autoCarModeAndroidAutoTitle => 'Открывать с Android Auto';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Автоматически включать режим вождения при подключении к Android Auto';

  @override
  String get checkForUpdates => 'Проверить обновления';

  @override
  String installedVersion(String version) {
    return 'Установлена версия: v$version';
  }

  @override
  String get githubSourceCode => 'Исходный код на GitHub';

  @override
  String get softwareLicense => 'Лицензия';

  @override
  String get licenseSubtitle => 'MIT License • Open Source и бесплатно';

  @override
  String get addToPlaylist => 'Добавить в плейлист';

  @override
  String get createAndAdd => 'Создать и добавить';

  @override
  String addedToPlaylist(String name) {
    return 'Добавлено в «$name»';
  }

  @override
  String get noPlaylistsCreated => 'Плейлисты ещё не созданы.';

  @override
  String shareSongOnApp(String title) {
    return 'Послушай «$title» в LocalSongs!';
  }

  @override
  String shareError(String error) {
    return 'Ошибка отправки: $error';
  }

  @override
  String get audioFileDetailsTitle => 'Детали аудиофайла';

  @override
  String get labelTitle => 'Название:';

  @override
  String get labelArtist => 'Исполнитель:';

  @override
  String get labelAlbum => 'Альбом:';

  @override
  String get labelFormat => 'Формат:';

  @override
  String get labelSize => 'Размер:';

  @override
  String get labelFilePath => 'Путь:';

  @override
  String get menuAddToPlaylist => 'Добавить в плейлист';

  @override
  String get menuShareFile => 'Поделиться файлом';

  @override
  String get menuFileDetails => 'Детали файла';

  @override
  String get removeFromQueueTooltip => 'Убрать из очереди';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get sleepTimerOneHour => '60 мин (1 час)';

  @override
  String get disableTimer => 'Отключить таймер';

  @override
  String get sleepTimerDisabled => 'Таймер сна отключён';

  @override
  String sleepTimerSet(String label) {
    return 'Таймер установлен на $label';
  }

  @override
  String get appUpToDate => 'Установлена последняя версия приложения.';

  @override
  String get defaultReleaseNotes => 'Общие улучшения производительности и стабильности.';

  @override
  String get newVersionAvailableBadge => 'ДОСТУПНА НОВАЯ ВЕРСИЯ';

  @override
  String currentInstalledVersion(String version) {
    return 'Текущая установленная версия: v$version';
  }

  @override
  String get whatsNewLabel => 'Что нового в обновлении:';

  @override
  String get downloadAndUpdate => 'Скачать и обновить';

  @override
  String get later => 'Позже';
}
