import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/widgets/custom_person_tile.dart';
import 'package:primeiro_app_flutter/widgets/custom_tile.dart';
import 'package:primeiro_app_flutter/widgets/lista_pessoas.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        useMaterial3: false,
        colorScheme: .fromSeed(seedColor: const Color.fromARGB(255, 255, 0, 0)),
      ),
      home: Scaffold(
        appBar: AppBar(
          title: Text('App do Keian'),
        ),
    body: CustomTile(
    color: Colors.blue,
    leading: Icon(Icons.person),
    title: Text('Kauan'),
    subTitle: Text('Desenvolvedor Flutter'),
    trailing: Icon(Icons.arrow_forward_ios),
          ),
      )
    );
  }
}




