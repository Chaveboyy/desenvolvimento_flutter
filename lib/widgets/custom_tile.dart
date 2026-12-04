import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class CustomTile extends StatelessWidget {
  final Color color;
  final Widget leading;
  final Widget title;
  final Widget subTitle;
  final Widget trailing;
  const CustomTile({
    super.key,
    required this.color,
    required this.leading,
    required this.title,
    required this.subTitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: 8, width: 16,);
    return InkWell(
      onTap: () {
        print('Clicando no card: ');
      },
      child: Container(
        padding: EdgeInsets.all(12),
        margin: EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: color, 
          borderRadius: BorderRadius.circular(10),
        ),
      
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
          leading,
          gap,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              title,
              gap,
              subTitle,
            ],
          ),
            ],
          ),  
          trailing,
        ],
      ),
      ),
    );
  }
}
