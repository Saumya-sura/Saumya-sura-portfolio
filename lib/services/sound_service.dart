import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'sound_web_bridge_stub.dart'
    if (dart.library.js_interop) 'sound_web_bridge_web.dart' as web_bridge;

class SoundService extends ChangeNotifier {
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  bool _isMuted = false;
  bool get isMuted => _isMuted;

  void toggleMute() {
    _isMuted = !_isMuted;
    if (kIsWeb) {
      try {
        web_bridge.setPortfolioMuted(_isMuted);
      } catch (_) {}
    }
    notifyListeners();
  }

  void playClick() {
    if (_isMuted) return;
    HapticFeedback.selectionClick();
    _triggerSound('click');
  }

  void playPop() {
    if (_isMuted) return;
    HapticFeedback.lightImpact();
    _triggerSound('pop');
  }

  void playChime() {
    if (_isMuted) return;
    HapticFeedback.mediumImpact();
    _triggerSound('chime');
  }

  void playKey() {
    if (_isMuted) return;
    HapticFeedback.selectionClick();
    _triggerSound('key');
  }

  void playSuccess() {
    if (_isMuted) return;
    HapticFeedback.mediumImpact();
    _triggerSound('success');
  }

  void _triggerSound(String type) {
    if (kIsWeb) {
      try {
        web_bridge.playPortfolioSound(type);
      } catch (_) {}
    }
  }
}
