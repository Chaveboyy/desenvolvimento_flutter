import 'package:material_ui/material_ui.dart';

class MeuStateFulWidget extends StatefulWidget {
  final void Function() callback;
  const MeuStateFulWidget({super.key, required this.callback});

  @override
  State<MeuStateFulWidget> createState() => MeuStateFulWidgetState();
}

class MeuStateFulWidgetState extends State<MeuStateFulWidget> {
  @override
  Widget build(BuildContext context) {
      return Column(
        children: [
        ElevatedButton(
          onPressed: () {
            widget.callback();
          },
        child: Text(
          'Botão de baixo',
          ),
          )
      ],
    );
  }
}

