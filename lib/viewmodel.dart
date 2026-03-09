import 'dart:async';

import 'package:flutter/material.dart';

enum Timerstate { initial, running, puased, compleated }

class Timerviewmodel extends ChangeNotifier {
  int _oringinalDuration = 0; // user selected value
  int _remaingSeconds = 0; // the remaing seconds
  Timer? _timer;
 

  bool _isRunning = false;

  Timerstate _state = Timerstate.initial;

  // getters

  int get remaingDuration => _remaingSeconds;
  bool get isRunning => _isRunning;
  Timerstate get state => _state;
    int get hours => _remaingSeconds ~/ 3600;
  int get minutes => (_remaingSeconds % 3600) ~/ 60;
  int get seconds => _remaingSeconds % 60;

  String get formatedHours=>_twoDigits(hours);
  String get formatedMinutes =>_twoDigits(minutes);
  String get formatedSeconds =>_twoDigits(seconds);

  void setTime(
      {required int hours, required int minutes, required int seconds}) {
    final totalSeconds = (hours * 3600) + (minutes * 60) + seconds;

    _oringinalDuration = totalSeconds;
    _remaingSeconds = totalSeconds;
    _state = Timerstate.initial;
    notifyListeners();
  }

  void startTimer() {
    if (_remaingSeconds == 0) return;
    if (_state == Timerstate.running) return;

    _isRunning = true;
    _state = Timerstate.running;

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remaingSeconds > 0) {
        _remaingSeconds--;
        notifyListeners();
      } else {
        _compleatTimer();
      }
    });
    notifyListeners();
  }

// pause timer
  void pauseTimer() {
    if (!_isRunning) return;
    _timer?.cancel();
    _isRunning = false;
    _state = Timerstate.puased;

    notifyListeners();
  }

// reset timer
  void resetTimer() {
    _timer?.cancel();
    _remaingSeconds = _oringinalDuration;
    _isRunning = false;
    _state = Timerstate.initial;

    notifyListeners();
  }

  void _compleatTimer() {
    _timer?.cancel();
    Timerstate.compleated;
    _isRunning = false;
    notifyListeners();
  }

  Map<String, String> get formattedTime {
    final hours = _remaingSeconds ~/ 3600;
    final minutes = (_remaingSeconds % 3600) ~/ 60;
    final seconds = _remaingSeconds % 60;

    // return "${_twoDigits(hours)}:${_twoDigits(minutes)}:${_twoDigits(seconds)}";
    return {
      "hours": "${_twoDigits(hours)}",
      "minutes": "${_twoDigits(minutes)}",
      "seconds": "${_twoDigits(seconds)}"
    };
  }

  String _twoDigits(int n) => n.toString().padLeft(2, '0');

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
