import 'package:flutter/material.dart';
import '../../l10n/generated/app_localizations.dart';
import '../../services/audio_handler.dart';

class SleepTimerDialog extends StatelessWidget {
  final MusicAudioHandler audioHandler;
  final ScaffoldMessengerState messenger;

  const SleepTimerDialog({
    super.key,
    required this.audioHandler,
    required this.messenger,
  });

  static Future<void> show(
    BuildContext context, {
    required MusicAudioHandler audioHandler,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    return showDialog<void>(
      context: context,
      builder: (_) => SleepTimerDialog(
        audioHandler: audioHandler,
        messenger: messenger,
      ),
    );
  }

  Widget _buildTimerOption(
    BuildContext context,
    AppLocalizations l10n,
    String label,
    Duration duration,
  ) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      onTap: () {
        audioHandler.setSleepTimer(duration);
        Navigator.pop(context);
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.sleepTimerSet(label))),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return AlertDialog(
      backgroundColor: const Color(0xFF282828),
      title: Text(l10n.sleepTimerTitle, style: const TextStyle(color: Colors.white)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTimerOption(context, l10n, l10n.sleepTimerMinutes(15), const Duration(minutes: 15)),
          _buildTimerOption(context, l10n, l10n.sleepTimerMinutes(30), const Duration(minutes: 30)),
          _buildTimerOption(context, l10n, l10n.sleepTimerMinutes(45), const Duration(minutes: 45)),
          _buildTimerOption(context, l10n, l10n.sleepTimerOneHour, const Duration(minutes: 60)),
          if (audioHandler.sleepTimerEndTime != null) ...[
            const Divider(color: Colors.white24),
            ListTile(
              title: Text(l10n.disableTimer, style: const TextStyle(color: Colors.redAccent)),
              onTap: () {
                audioHandler.setSleepTimer(null);
                Navigator.pop(context);
                messenger.showSnackBar(
                  SnackBar(content: Text(l10n.sleepTimerDisabled)),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
