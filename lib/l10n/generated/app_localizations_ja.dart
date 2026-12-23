// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get unknownArtist => '不明なアーティスト';

  @override
  String get untitledTrack => '無題のトラック';

  @override
  String get unknownAlbum => '不明なアルバム';

  @override
  String get unknownSize => 'サイズ不明';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'キャンセル';

  @override
  String get close => '閉じる';

  @override
  String get create => '作成';

  @override
  String get delete => '削除';

  @override
  String get clear => '消去';

  @override
  String get play => '再生';

  @override
  String get shuffle => 'シャッフル';

  @override
  String songsCount(int count) {
    return '$count 曲';
  }

  @override
  String get sortSongsBy => '並び替え';

  @override
  String get sortNewestLabel => '新しい順';

  @override
  String get sortOldestLabel => '古い順';

  @override
  String get sortTitleAscLabel => 'タイトル (A - Z)';

  @override
  String get sortTitleDescLabel => 'タイトル (Z - A)';

  @override
  String get sortArtistAscLabel => 'アーティスト (A - Z)';

  @override
  String get sortNewestShort => '新着';

  @override
  String get sortOldestShort => '古い順';

  @override
  String get sortTitleAscShort => 'A - Z';

  @override
  String get sortTitleDescShort => 'Z - A';

  @override
  String get sortArtistAscShort => 'アーティスト';

  @override
  String get rescanLibraryTooltip => 'ライブラリを再スキャン';

  @override
  String get settingsAndInfo => '設定と情報';

  @override
  String get searchHint => '曲名・アーティスト・アルバムを検索...';

  @override
  String get tabSongs => '曲';

  @override
  String get tabPlaylists => 'プレイリスト';

  @override
  String get tabFolders => 'フォルダ';

  @override
  String get noFoldersConfigured => 'フォルダが未設定です';

  @override
  String get noFoldersHint => '開始するには、音楽ファイルが入っているフォルダを選択してください。';

  @override
  String get addFolder => 'フォルダを追加';

  @override
  String get noSongsFound => '選択したフォルダに曲が見つかりませんでした。';

  @override
  String get createNewPlaylist => '新しいプレイリストを作成';

  @override
  String get favoriteSongs => 'お気に入りの曲';

  @override
  String get deletePlaylistTitle => 'プレイリストを削除';

  @override
  String deletePlaylistConfirm(String name) {
    return '「$name」を削除しますか？';
  }

  @override
  String get addFolderSubtitle => '音楽が入った別のフォルダを選択';

  @override
  String get noFoldersListHint => 'フォルダがまだありません。「フォルダを追加」をタップしてください。';

  @override
  String get newPlaylistTitle => '新しいプレイリスト';

  @override
  String get playlistNameHint => 'プレイリスト名';

  @override
  String get storagePermissionDenied => 'ストレージ権限が拒否されました。設定で有効にしてください。';

  @override
  String folderAdded(String path) {
    return 'フォルダを追加しました: $path';
  }

  @override
  String folderSelectError(String error) {
    return '選択中にエラーが発生しました: $error';
  }

  @override
  String get noSongsInPlaylist => 'このプレイリストには曲がありません。';

  @override
  String get nowPlayingHeader => '再生中';

  @override
  String get localLibrary => 'ローカルライブラリ';

  @override
  String get carModeTooltip => 'ドライブモード';

  @override
  String get noTrackPlaying => '再生中の曲はありません';

  @override
  String get carModeTitle => 'ドライブモード (Car Mode)';

  @override
  String get carModeShortSubtitle => '大きなボタンの全画面インターフェース';

  @override
  String get systemEqualizerTitle => 'システムイコライザー';

  @override
  String get systemEqualizerShortSubtitle => 'Android / Dolby のオーディオエフェクトを開く';

  @override
  String get systemEqualizerUnavailable => 'システムイコライザーは利用できません。';

  @override
  String get shareAudioFile => '音声ファイルを共有';

  @override
  String get shareAudioSubtitle => 'WhatsApp、Telegram、Quick Share などで送信';

  @override
  String shareTrackMessage(String title) {
    return '「$title」を聴いてみて！';
  }

  @override
  String get sleepTimerTitle => 'スリープタイマー';

  @override
  String sleepTimerActive(int minutes) {
    return '有効（あと約 $minutes 分で停止）';
  }

  @override
  String get sleepTimerOff => 'オフ';

  @override
  String get playbackQueueTitle => '再生キュー';

  @override
  String queueSongsCount(int count) {
    return 'キュー内 $count 曲';
  }

  @override
  String get trackDetails => '曲の詳細';

  @override
  String get fileInformationTitle => 'ファイル情報';

  @override
  String fileInfoSummary(String title, String artist, String album, String duration, String path) {
    return 'タイトル: $title\nアーティスト: $artist\nアルバム: $album\n再生時間: $duration\n\nパス:\n$path';
  }

  @override
  String get shuffleNoRepeatTooltip => '重複なしシャッフル';

  @override
  String rewindSecondsTooltip(int seconds) {
    return '$seconds 秒戻る';
  }

  @override
  String forwardSecondsTooltip(int seconds) {
    return '$seconds 秒進む';
  }

  @override
  String get repeatModeTooltip => 'リピートモード';

  @override
  String get carModeHeader => 'ドライブモード';

  @override
  String get exitCarModeTooltip => 'ドライブモードを終了';

  @override
  String get noTrack => '曲なし';

  @override
  String get selectSong => '曲を選択してください';

  @override
  String get carModeGestureHint => 'タップ = 再生/一時停止 • スワイプ = 曲切替 • ダブルタップ = お気に入り';

  @override
  String get carModeFeedbackStarted => '再生を開始しました';

  @override
  String get carModeFeedbackMusicStarted => '音楽を開始しました';

  @override
  String get carModeFeedbackPaused => '一時停止';

  @override
  String get carModeFeedbackPlay => '再生';

  @override
  String get carModeFeedbackFavAdded => 'お気に入りに追加';

  @override
  String get carModeFeedbackFavRemoved => 'お気に入りから削除';

  @override
  String get carModeFeedbackNext => '次の曲';

  @override
  String get carModeFeedbackPrevious => '前の曲';

  @override
  String get sectionLibraryStats => 'ライブラリ統計';

  @override
  String get sectionAppearance => '外観・テーマ';

  @override
  String get sectionAudioPlayback => 'オーディオ・再生';

  @override
  String get sectionLibraryCleanup => 'ライブラリ・クリーンアップ';

  @override
  String get sectionTools => 'ツール';

  @override
  String get sectionAboutUpdates => '情報・アップデート';

  @override
  String get statSongs => '曲数';

  @override
  String get statAudioSpace => '容量';

  @override
  String get statPlaylists => 'リスト';

  @override
  String get statFolders => 'フォルダ';

  @override
  String get languageTitle => '言語';

  @override
  String get languageSubtitle => 'アプリの表示言語を変更';

  @override
  String get accentColorTitle => 'アクセントカラー';

  @override
  String get amoledBlackTitle => '完全な黒 (AMOLED)';

  @override
  String get amoledBlackSubtitle => 'OLED画面に最適な純黒 (#000000) の背景';

  @override
  String get wavySeekBarTitle => '波形シークバー';

  @override
  String get wavySeekBarSubtitle => '直線のかわりに動く波形のシークバーを表示';

  @override
  String get systemEqualizerSubtitle => 'Android / Dolby Atmos のオーディオエフェクト画面を開く';

  @override
  String get systemEqualizerNotFound => 'この端末には標準イコライザーが見つかりませんでした。';

  @override
  String get playbackSpeedTitle => '再生速度';

  @override
  String get playbackSpeedNormal => '1.0x (標準)';

  @override
  String get seekStepTitle => '早送り / 巻き戻し秒数';

  @override
  String secondsCount(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get shortAudioFilterTitle => '短い音声を除外（ボイスメモ/通知音）';

  @override
  String get shortAudioFilterSubtitle => '極端に短いファイルや着信音を自動的に除外';

  @override
  String get filterNone => 'フィルターなし';

  @override
  String filterGreaterThanSeconds(int seconds) {
    return '$seconds 秒より長い';
  }

  @override
  String get cleanTitlesTitle => 'タイトル自動整形 (Clean Titles)';

  @override
  String get cleanTitlesSubtitle => '[Official Video] や (Lyrics)、yt1s.com などのタグを除去';

  @override
  String get clearCacheTitle => '一時キャッシュを削除';

  @override
  String get clearCacheSubtitle => '一時ファイルを削除してキャッシュをリセット';

  @override
  String get cacheCleared => '一時キャッシュを削除しました！';

  @override
  String get carModeFullSubtitle => '大きなボタンとジェスチャー操作に対応した車載向け全画面UI';

  @override
  String get carModeAutoplayTitle => 'ドライブモード時に自動再生';

  @override
  String get carModeAutoplaySubtitle => 'ドライブモードを開いたときに自動で音楽を再生';

  @override
  String get autoCarModeAndroidAutoTitle => 'Android Auto 連携';

  @override
  String get autoCarModeAndroidAutoSubtitle => 'Android Auto 接続時に自動でドライブモードを開く';

  @override
  String get checkForUpdates => 'アップデートを確認';

  @override
  String installedVersion(String version) {
    return 'インストール済み: v$version';
  }

  @override
  String get githubSourceCode => 'GitHub ソースコード';

  @override
  String get softwareLicense => 'ソフトウェアライセンス';

  @override
  String get licenseSubtitle => 'MIT License • オープンソース・無料';

  @override
  String get addToPlaylist => 'プレイリストに追加';

  @override
  String get createAndAdd => '作成して追加';

  @override
  String addedToPlaylist(String name) {
    return '「$name」に追加しました';
  }

  @override
  String get noPlaylistsCreated => 'プレイリストがまだありません。';

  @override
  String shareSongOnApp(String title) {
    return 'LocalSongs で「$title」を聴いてみて！';
  }

  @override
  String shareError(String error) {
    return '共有エラー: $error';
  }

  @override
  String get audioFileDetailsTitle => '音声ファイルの詳細';

  @override
  String get labelTitle => 'タイトル:';

  @override
  String get labelArtist => 'アーティスト:';

  @override
  String get labelAlbum => 'アルバム:';

  @override
  String get labelFormat => '形式:';

  @override
  String get labelSize => 'サイズ:';

  @override
  String get labelFilePath => 'パス:';

  @override
  String get menuAddToPlaylist => 'プレイリストに追加';

  @override
  String get menuShareFile => 'ファイルを共有';

  @override
  String get menuFileDetails => 'ファイル詳細';

  @override
  String get removeFromQueueTooltip => 'キューから削除';

  @override
  String sleepTimerMinutes(int minutes) {
    return '$minutes 分';
  }

  @override
  String get sleepTimerOneHour => '60 分（1時間）';

  @override
  String get disableTimer => 'タイマーを解除';

  @override
  String get sleepTimerDisabled => 'スリープタイマーを解除しました';

  @override
  String sleepTimerSet(String label) {
    return 'タイマーを $label に設定しました';
  }

  @override
  String get appUpToDate => 'アプリは最新バージョンです。';

  @override
  String get defaultReleaseNotes => 'パフォーマンス全般の改善と安定性の向上。';

  @override
  String get newVersionAvailableBadge => '新しいバージョンがあります';

  @override
  String currentInstalledVersion(String version) {
    return '現在のバージョン: v$version';
  }

  @override
  String get whatsNewLabel => '更新内容:';

  @override
  String get downloadAndUpdate => 'ダウンロードして更新';

  @override
  String get later => 'あとで';
}
