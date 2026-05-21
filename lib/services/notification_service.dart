import 'dart:async';

import 'package:flutter/services.dart';

class NotificationService {
  Timer? _alarmTimer;

  bool _isAlarmPlaying = false;

  bool get isPlaying => _isAlarmPlaying;

  void startAlarm() {
    if (_isAlarmPlaying) return;

    _isAlarmPlaying = true;

    _alarmTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) async {
        await SystemSound.play(
          SystemSoundType.alert,
        );
      },
    );
  }

  void stopAlarm() {
    if (!_isAlarmPlaying) return;

    _alarmTimer?.cancel();

    _isAlarmPlaying = false;
  }

  void dispose() {
    _alarmTimer?.cancel();
  }
}