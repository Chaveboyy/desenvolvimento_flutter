import 'package:material_ui/material_ui.dart';
import 'package:primeiro_app_flutter/widgets/core/stateful_widget.dart';

class MeuStatelessWidget extends StatefulWidget {
  const MeuStatelessWidget({super.key});

  @override
  State<MeuStatelessWidget> createState() => _MeuStatelessWidgetState();
}



class _MeuStatelessWidgetState extends State<MeuStatelessWidget> {
  
  int count = 0;
  
  @override

  Widget build(BuildContext context) {

    return Column(

      mainAxisAlignment:MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,

      children:[
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
       
           Text(
            'Count: $count', 
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)
            ),     

            Icon(Icons.favorite, color: Colors.red),
          ],
        ),

        SizedBox(height: 10),
      
        ElevatedButton(onPressed: () {
          count++;
          setState(() {
            
          });
        }, 
        child: Text('Clique aqui')),
        MeuStateFulWidget(callback: () {
          count++;
          setState(() {
            
          });
        }),
        
      ],
    );
  }
}