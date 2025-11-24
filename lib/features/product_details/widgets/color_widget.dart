import 'package:flutter/material.dart';

class ColorWidget extends StatelessWidget{
  final Color color;
  final int index;
  final int selectedIndex;
  const ColorWidget({super.key, required this.color, required this.index, required this.selectedIndex});

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 22,
      backgroundColor: color,
      child: Icon(Icons.check,color: index == selectedIndex ? Colors.white : Colors.transparent,),
    );
  }
}
