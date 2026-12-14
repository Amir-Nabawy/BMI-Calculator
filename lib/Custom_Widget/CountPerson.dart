

import 'package:flutter/material.dart';



class CountPerson extends StatelessWidget {
  const CountPerson({super.key, required this.icon, required this.text, required this.color});
  final IconData icon;
  final String text;
  final Color color ;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 173.2, color: Colors.white),
          Text(text, style: TextStyle(fontSize: 20, color: Color(0xff8B8C9E))),
          SizedBox(height: 20),
        ],
      ),
    );
  }
}
// 0xff24263B