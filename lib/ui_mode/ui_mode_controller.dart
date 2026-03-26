import 'package:flutter/foundation.dart';

class UiModeController extends ChangeNotifier {
  static final UiModeController instance = UiModeController._();

  UiModeController._();

  bool _iosMode = false;

  bool get iosMode => _iosMode;

  set iosMode(bool value) {
    if (_iosMode != value) {
      _iosMode = value;
      notifyListeners();
    }
  }

  void toggle() {
    iosMode = !_iosMode;
  }
}
