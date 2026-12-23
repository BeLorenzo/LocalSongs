import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

class CarModeService {
  static const MethodChannel _methodChannel =
      MethodChannel('dev.belorenzo.localsongs/car_mode');
  static const EventChannel _eventChannel =
      EventChannel('dev.belorenzo.localsongs/car_mode_events');

  static Future<void> setKeepScreenOn(bool enabled) async {
    try {
      await _methodChannel.invokeMethod<bool>(
        'setKeepScreenOn',
        {'enabled': enabled},
      );
    } catch (e) {
      debugPrint('Errore setKeepScreenOn: $e');
    }
  }

  static Future<bool> isInSystemCarMode() async {
    try {
      final result = await _methodChannel.invokeMethod<bool>('isInCarMode');
      return result ?? false;
    } catch (e) {
      debugPrint('Errore isInSystemCarMode: $e');
      return false;
    }
  }

  static Stream<bool> get carModeEvents {
    return _eventChannel
        .receiveBroadcastStream()
        .map((event) => event == true);
  }
}
