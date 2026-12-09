import 'package:flutter/widgets.dart';
import 'package:primeiro_app_flutter/states/messages_states.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {
  final SharedPreferences sharedPreferences;

  bool darkTheme = false;

  ThemeController({required this.sharedPreferences});

  ValueNotifier<MessagesStates> mensagemNotifier = ValueNotifier(
    IddleMessage(),
  );

  void toggleTheme(bool value) async {
    try {
      darkTheme = !darkTheme;
      await sharedPreferences.setBool('theme', darkTheme);
      mensagemNotifier.value = SucessMessage(
        message: 'Tema mudado para ${darkTheme ? 'escuro' : 'claro'}.',
      );
      notifyListeners();
    } on Exception catch (error) {
      mensagemNotifier.value = ErrorMessage(
        message: error.toString()
      );
    }
  }

  Future<void> getTheme() async {
    final theme = sharedPreferences.getBool('theme');

    if (theme != null) {
      darkTheme = theme;
      notifyListeners();
    }
  }
}
