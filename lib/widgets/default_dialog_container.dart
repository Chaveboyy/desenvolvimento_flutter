import 'package:material_ui/material_ui.dart';

class DefaultDialogContainer extends StatelessWidget {
  final Widget child;
  const DefaultDialogContainer({
    super.key,
    required this.child,
    });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(8),
      margin: EdgeInsets.all(1),
      decoration: BoxDecoration(
        color: Colors.grey,
        borderRadius: BorderRadius.circular(10)),
        child: child,
      
    );
  }
}
