import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/dependencies/injector.dart';
import 'package:primeiro_app_flutter/my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await injector();
  runApp(const MyApp());
}
