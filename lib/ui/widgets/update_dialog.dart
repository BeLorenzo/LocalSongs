import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../services/update_service.dart';

class UpdateDialog extends StatelessWidget {
  final UpdateInfo updateInfo;

  const UpdateDialog({super.key, required this.updateInfo});

  static Future<void> showIfAvailable(
    BuildContext context, {
    bool force = false,
    bool showToastIfUpToDate = false,
  }) async {
    final update = await UpdateService.checkForUpdate(force: force);
    if (!context.mounted) return;

    if (update != null && update.hasUpdate) {
      showDialog(
        context: context,
        barrierDismissible: true,
        builder: (_) => UpdateDialog(updateInfo: update),
      );
    } else if (showToastIfUpToDate) {
      final l10n = AppLocalizations.of(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.appUpToDate),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // Parsing e pulizia note di rilascio da GitHub
    final rawNotes = updateInfo.releaseNotes.trim();
    List<String> noteLines = [];

    if (rawNotes.isNotEmpty) {
      final lines = rawNotes.split('\n');
      for (var l in lines) {
        l = l.trim();
        if (l.isEmpty ||
            l.toLowerCase().contains('full changelog') ||
            l.toLowerCase().contains("what's changed")) {
          continue;
        }

        // Rimuovi link markdown [text](url) -> text
        l = l.replaceAllMapped(RegExp(r'\[([^\]]+)\]\([^\)]+\)'), (m) => m.group(1) ?? '');
        // Rimuovi prefissi di release o commit convenzionali
        l = l.replaceFirst(RegExp(r'^Release\s+v?[\d.]+\s*:\s*', caseSensitive: false), '').trim();
        l = l.replaceFirst(RegExp(r'^[-*•#\d.]+\s*'), '').trim();
        l = l.replaceFirst(RegExp(r'\s+by\s+@\w+.*$', caseSensitive: false), '').trim();
        l = l.replaceFirst(
            RegExp(r'^(feat|fix|docs|style|refactor|perf|test|chore)(\(.*?\))?:\s*',
                caseSensitive: false),
            '').trim();

        // Se la riga è un elenco separato da virgole (es: "Impostazioni, Equalizzatore, Car Mode")
        if (l.contains(',') && l.length > 30) {
          final subparts = l.split(',');
          for (var p in subparts) {
            p = p.trim().replaceFirst(RegExp(r'^e\s+', caseSensitive: false), '');
            if (p.length > 2) {
              final formatted = p[0].toUpperCase() + p.substring(1);
              noteLines.add(formatted);
            }
          }
        } else if (l.length > 3) {
          final formatted = l[0].toUpperCase() + l.substring(1);
          noteLines.add(formatted);
        }
      }
    }

    if (noteLines.isEmpty) {
      noteLines = [l10n.defaultReleaseNotes];
    }

    final theme = Theme.of(context);
    final accentColor = theme.colorScheme.primary;
    final accentDark = Color.lerp(accentColor, Colors.black, 0.28)!;
    final surfaceColor = theme.colorScheme.surface;
    final innerBgColor = theme.scaffoldBackgroundColor;

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: Container(
        constraints: const BoxConstraints(maxWidth: 380),
        decoration: BoxDecoration(
          color: surfaceColor,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: accentColor.withValues(alpha: 0.35),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.6),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: accentColor.withValues(alpha: 0.12),
              blurRadius: 30,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Icona in evidenza
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [accentColor, accentDark],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: accentColor.withValues(alpha: 0.35),
                      blurRadius: 16,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.music_note_rounded,
                  color: Colors.black,
                  size: 32,
                ),
              ),
              const SizedBox(height: 18),

              // Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: accentColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: accentColor.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  l10n.newVersionAvailableBadge,
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // Titolo versione
              Text(
                'LocalSongs v${updateInfo.latestVersion}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.currentInstalledVersion(updateInfo.currentVersion),
                style: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 16),

              // Riquadro Novità / Note di rilascio
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  l10n.whatsNewLabel,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Container(
                constraints: const BoxConstraints(maxHeight: 140),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: innerBgColor,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: Scrollbar(
                  thumbVisibility: true,
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: noteLines.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 6),
                    itemBuilder: (context, index) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 4, right: 8),
                            child: Icon(
                              Icons.circle,
                              size: 5,
                              color: accentColor,
                            ),
                          ),
                          Expanded(
                            child: Text(
                              noteLines[index],
                              style: const TextStyle(
                                color: Color(0xFFE0E0E0),
                                fontSize: 12,
                                height: 1.3,
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Bottone Scarica e Aggiorna
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentColor,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  icon: const Icon(Icons.download_rounded, size: 20),
                  label: Text(
                    l10n.downloadAndUpdate,
                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                    final downloadUrl =
                        updateInfo.apkDownloadUrl ?? updateInfo.releaseUrl;
                    UpdateService.openDownload(downloadUrl);
                  },
                ),
              ),
              const SizedBox(height: 8),

              // Bottone Più tardi
              TextButton(
                onPressed: () => Navigator.pop(context),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.grey.shade400,
                ),
                child: Text(l10n.later, style: const TextStyle(fontSize: 13)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
