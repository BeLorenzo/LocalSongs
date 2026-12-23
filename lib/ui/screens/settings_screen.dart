import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../models/song_model.dart';
import '../../services/audio_handler.dart';
import '../../services/settings_service.dart';
import '../../services/storage_service.dart';
import '../widgets/update_dialog.dart';
import 'car_mode_screen.dart';

class SettingsScreen extends StatefulWidget {
  final MusicAudioHandler audioHandler;
  final StorageService storageService;
  final SettingsService settingsService;
  final List<SongModel> songs;
  final VoidCallback onLibraryReloadNeeded;

  const SettingsScreen({
    super.key,
    required this.audioHandler,
    required this.storageService,
    required this.settingsService,
    required this.songs,
    required this.onLibraryReloadNeeded,
  });

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _appVersion = '...';
  bool _isCleaningCache = false;

  @override
  void initState() {
    super.initState();
    _loadAppInfo();
  }

  Future<void> _loadAppInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      if (!mounted) return;
      setState(() {
        _appVersion = '${info.version}+${info.buildNumber}';
      });
    } catch (_) {}
  }

  Widget _buildSectionHeader(String title, IconData icon) {
    final accentColor = widget.settingsService.accentColor;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Row(
        children: [
          Icon(icon, color: accentColor, size: 20),
          const SizedBox(width: 8),
          Text(
            title.toUpperCase(),
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: widget.settingsService,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final settings = widget.settingsService;
        final accentColor = settings.accentColor;
        final stats = widget.storageService.getLibraryStats(widget.songs);

        return Scaffold(
          backgroundColor: settings.backgroundColor,
          appBar: AppBar(
            backgroundColor: settings.backgroundColor,
            title: Text(
              l10n.settingsAndInfo,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
            ),
          ),
          body: ListView(
            children: [
              // --- LIBRARY STATISTICS ---
              _buildSectionHeader(l10n.sectionLibraryStats, Icons.analytics_outlined),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildStatItem('${stats.totalSongs}', l10n.statSongs, Icons.music_note_rounded),
                      _buildStatItem(stats.formattedSize, l10n.statAudioSpace, Icons.storage_rounded),
                      _buildStatItem('${stats.totalPlaylists}', l10n.statPlaylists, Icons.playlist_play_rounded),
                      _buildStatItem('${stats.totalFolders}', l10n.statFolders, Icons.folder_rounded),
                    ],
                  ),
                ),
              ),

              // --- APPEARANCE & THEME ---
              _buildSectionHeader(l10n.sectionAppearance, Icons.palette_outlined),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        leading: Icon(Icons.language_rounded, color: accentColor),
                        title: Text(l10n.languageTitle, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.languageSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: DropdownButton<String>(
                          value: settings.languageCode,
                          dropdownColor: settings.cardColor,
                          underline: const SizedBox(),
                          items: SettingsService.supportedLanguages.map((lang) {
                            return DropdownMenuItem<String>(
                              value: lang.code,
                              child: Text(
                                lang.nativeName,
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                          onChanged: (code) {
                            if (code != null) {
                              settings.setLanguageCode(code);
                            }
                          },
                        ),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                        child: Text(
                          l10n.accentColorTitle,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(
                        height: 52,
                        child: ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          scrollDirection: Axis.horizontal,
                          itemCount: SettingsService.availableAccentColors.length,
                          separatorBuilder: (_, __) => const SizedBox(width: 12),
                          itemBuilder: (ctx, idx) {
                            final opt = SettingsService.availableAccentColors[idx];
                            final isSelected =
                                settings.accentColor.toARGB32() == opt.color.toARGB32();
                            return GestureDetector(
                              onTap: () => settings.setAccentColor(opt.color),
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  color: opt.color,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: isSelected ? Colors.white : Colors.transparent,
                                    width: 3,
                                  ),
                                  boxShadow: isSelected
                                      ? [
                                          BoxShadow(
                                            color: opt.color.withAlpha(150),
                                            blurRadius: 10,
                                            spreadRadius: 1,
                                          ),
                                        ]
                                      : null,
                                ),
                                child: isSelected
                                    ? const Icon(Icons.check_rounded, color: Colors.black, size: 22)
                                    : null,
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 8),
                      SwitchListTile(
                        title: Text(l10n.amoledBlackTitle, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.amoledBlackSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        value: settings.isAmoledBlack,
                        activeColor: accentColor,
                        onChanged: (val) => settings.setAmoledBlack(val),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      SwitchListTile(
                        title: Text(l10n.wavySeekBarTitle, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.wavySeekBarSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        value: settings.isWavySeekBar,
                        activeColor: accentColor,
                        onChanged: (val) => settings.setWavySeekBar(val),
                      ),
                    ],
                  ),
                ),
              ),

              // --- AUDIO & PLAYBACK ---
              _buildSectionHeader(l10n.sectionAudioPlayback, Icons.tune_rounded),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.equalizer_rounded, color: accentColor),
                        title: Text(
                          l10n.systemEqualizerTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          l10n.systemEqualizerSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
                        onTap: () async {
                          final messenger = ScaffoldMessenger.of(context);
                          final ok = await widget.audioHandler.openSystemEqualizer();
                          if (!ok && mounted) {
                            messenger.showSnackBar(
                              SnackBar(content: Text(l10n.systemEqualizerNotFound)),
                            );
                          }
                        },
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      ListTile(
                        leading: Icon(Icons.speed_rounded, color: accentColor),
                        title: Text(
                          l10n.playbackSpeedTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: DropdownButton<double>(
                          value: settings.playbackSpeed,
                          dropdownColor: settings.cardColor,
                          underline: const SizedBox(),
                          items: [
                            const DropdownMenuItem(
                              value: 0.75,
                              child: Text('0.75x', style: TextStyle(color: Colors.white)),
                            ),
                            DropdownMenuItem(
                              value: 1.0,
                              child: Text(
                                l10n.playbackSpeedNormal,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const DropdownMenuItem(
                              value: 1.25,
                              child: Text('1.25x', style: TextStyle(color: Colors.white)),
                            ),
                            const DropdownMenuItem(
                              value: 1.5,
                              child: Text('1.5x', style: TextStyle(color: Colors.white)),
                            ),
                            const DropdownMenuItem(
                              value: 2.0,
                              child: Text('2.0x', style: TextStyle(color: Colors.white)),
                            ),
                          ],
                          onChanged: (val) {
                            if (val != null) {
                              settings.setPlaybackSpeed(val);
                              widget.audioHandler.setPlaybackSpeed(val);
                            }
                          },
                        ),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      ListTile(
                        leading: Icon(Icons.fast_forward_rounded, color: accentColor),
                        title: Text(l10n.seekStepTitle, style: const TextStyle(color: Colors.white)),
                        trailing: DropdownButton<int>(
                          value: settings.seekStepSeconds,
                          dropdownColor: settings.cardColor,
                          underline: const SizedBox(),
                          items: [5, 10, 15, 30].map((sec) {
                            return DropdownMenuItem(
                              value: sec,
                              child: Text(
                                l10n.secondsCount(sec),
                                style: const TextStyle(color: Colors.white),
                              ),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              settings.setSeekStepSeconds(val);
                              widget.audioHandler.setSeekStepSeconds(val);
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- LIBRARY & CLEANUP ---
              _buildSectionHeader(l10n.sectionLibraryCleanup, Icons.auto_delete_outlined),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.filter_alt_outlined, color: accentColor),
                        title: Text(
                          l10n.shortAudioFilterTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          l10n.shortAudioFilterSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: DropdownButton<int>(
                          value: settings.minDurationSeconds,
                          dropdownColor: settings.cardColor,
                          underline: const SizedBox(),
                          items: [
                            DropdownMenuItem(
                              value: 0,
                              child: Text(l10n.filterNone, style: const TextStyle(color: Colors.white)),
                            ),
                            ...[15, 30, 60].map((sec) {
                              return DropdownMenuItem(
                                value: sec,
                                child: Text(
                                  l10n.filterGreaterThanSeconds(sec),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              );
                            }),
                          ],
                          onChanged: (val) async {
                            if (val != null) {
                              await settings.setMinDurationSeconds(val);
                              widget.onLibraryReloadNeeded();
                            }
                          },
                        ),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      SwitchListTile(
                        secondary: Icon(Icons.cleaning_services_rounded, color: accentColor),
                        title: Text(
                          l10n.cleanTitlesTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          l10n.cleanTitlesSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        value: settings.cleanTitlesEnabled,
                        activeColor: accentColor,
                        onChanged: (val) => settings.setCleanTitlesEnabled(val),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      ListTile(
                        leading: Icon(Icons.cached_rounded, color: accentColor),
                        title: Text(l10n.clearCacheTitle, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.clearCacheSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: _isCleaningCache
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(strokeWidth: 2),
                              )
                            : TextButton(
                                child: Text(l10n.clear),
                                onPressed: () async {
                                  final messenger = ScaffoldMessenger.of(context);
                                  setState(() => _isCleaningCache = true);
                                  await widget.storageService.clearTemporaryCache();
                                  if (mounted) {
                                    setState(() => _isCleaningCache = false);
                                    messenger.showSnackBar(
                                      SnackBar(content: Text(l10n.cacheCleared)),
                                    );
                                  }
                                },
                              ),
                      ),
                    ],
                  ),
                ),
              ),

              // --- TOOLS ---
              _buildSectionHeader(l10n.sectionTools, Icons.handyman_outlined),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.directions_car_rounded, color: accentColor),
                        title: Text(l10n.carModeTitle, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.carModeFullSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: const Icon(
                          Icons.arrow_forward_ios_rounded,
                          color: Colors.grey,
                          size: 16,
                        ),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => CarModeScreen(
                                audioHandler: widget.audioHandler,
                                storageService: widget.storageService,
                                settingsService: widget.settingsService,
                              ),
                            ),
                          );
                        },
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      SwitchListTile(
                        secondary: Icon(Icons.play_circle_outline_rounded, color: accentColor),
                        title: Text(
                          l10n.carModeAutoplayTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          l10n.carModeAutoplaySubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        value: settings.carModeAutoplay,
                        activeColor: accentColor,
                        onChanged: (val) => settings.setCarModeAutoplay(val),
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      SwitchListTile(
                        secondary: Icon(Icons.usb_rounded, color: accentColor),
                        title: Text(
                          l10n.autoCarModeAndroidAutoTitle,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          l10n.autoCarModeAndroidAutoSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        value: settings.autoCarModeOnAndroidAuto,
                        activeColor: accentColor,
                        onChanged: (val) => settings.setAutoCarModeOnAndroidAuto(val),
                      ),
                    ],
                  ),
                ),
              ),

              // --- ABOUT & UPDATES ---
              _buildSectionHeader(l10n.sectionAboutUpdates, Icons.info_outline_rounded),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Container(
                  decoration: BoxDecoration(
                    color: settings.surfaceColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(Icons.system_update_rounded, color: accentColor),
                        title: Text(l10n.checkForUpdates, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.installedVersion(_appVersion),
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.refresh_rounded, color: Colors.grey),
                        onTap: () {
                          UpdateDialog.showIfAvailable(
                            context,
                            force: true,
                            showToastIfUpToDate: true,
                          );
                        },
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      ListTile(
                        leading: Icon(Icons.code_rounded, color: accentColor),
                        title: Text(
                          l10n.githubSourceCode,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: const Text(
                          'github.com/BeLorenzo/LocalSongs',
                          style: TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        trailing: const Icon(Icons.open_in_new_rounded, color: Colors.grey, size: 18),
                        onTap: () {
                          launchUrl(
                            Uri.parse('https://github.com/BeLorenzo/LocalSongs'),
                            mode: LaunchMode.externalApplication,
                          );
                        },
                      ),
                      const Divider(color: Colors.white12, height: 1),
                      ListTile(
                        leading: Icon(Icons.verified_user_outlined, color: accentColor),
                        title: Text(l10n.softwareLicense, style: const TextStyle(color: Colors.white)),
                        subtitle: Text(
                          l10n.licenseSubtitle,
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStatItem(String value, String label, IconData icon) {
    return Column(
      children: [
        Icon(icon, color: Colors.white70, size: 20),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(color: Colors.grey, fontSize: 11),
        ),
      ],
    );
  }
}
