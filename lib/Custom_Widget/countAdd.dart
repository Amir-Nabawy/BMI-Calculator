// ignore_for_file: file_names

import 'package:flutter/material.dart';

class CountAdd extends StatelessWidget {
  const CountAdd({
    super.key,
    required this.text,
    required this.counter,
    required this.onRemove,
    required this.onAdd,
  });
  final String text;
  final int counter;
  final Function() onAdd;
  final Function() onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 170,
      height: 200,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Color(0xff333244),
      ),
      child: Column(
        children: [
          Text(text, style: TextStyle(color: Color(0xff8B8C9E), fontSize: 20)),
          Text(
            counter.toString(),
            style: TextStyle(
              fontSize: 40,
              fontWeight: .w600,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 20),
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color.fromARGB(255, 167, 160, 160),
                ),
                child: InkWell(
                  onTap: onRemove,

                  child: Icon(Icons.remove, size: 25, color: Colors.white),
                ),
              ),
              SizedBox(width: 55),
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color.fromARGB(255, 167, 160, 160),
                ),
                child: InkWell(
                  onTap: onAdd,
                  child: Icon(Icons.add, size: 25, color: Colors.white),
                ),
              ),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}
