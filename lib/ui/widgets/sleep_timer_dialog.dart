import 'package:flutter/material.dart';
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

  Widget _buildTimerOption(BuildContext context, String label, Duration duration) {
    return ListTile(
      title: Text(label, style: const TextStyle(color: Colors.white)),
      trailing: const Icon(Icons.chevron_right_rounded, color: Colors.grey),
      onTap: () {
        audioHandler.setSleepTimer(duration);
        Navigator.pop(context);
        messenger.showSnackBar(
          SnackBar(content: Text('Timer impostato su $label')),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFF282828),
      title: const Text('Timer di Spegnimento', style: TextStyle(color: Colors.white)),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTimerOption(context, '15 minuti', const Duration(minutes: 15)),
          _buildTimerOption(context, '30 minuti', const Duration(minutes: 30)),
          _buildTimerOption(context, '45 minuti', const Duration(minutes: 45)),
          _buildTimerOption(context, '60 minuti (1 ora)', const Duration(minutes: 60)),
          if (audioHandler.sleepTimerEndTime != null) ...[
            const Divider(color: Colors.white24),
            ListTile(
              title: const Text('Disattiva timer', style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                audioHandler.setSleepTimer(null);
                Navigator.pop(context);
                messenger.showSnackBar(
                  const SnackBar(content: Text('Timer di spegnimento disattivato')),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}
