import 'package:flutter/material.dart';

class Category_Item extends StatelessWidget {
  const Category_Item({super.key, required this.text, required this.iconData});
  final String text;
  final IconData iconData;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 7),
      child: Row(
        children: [
          Icon(iconData),
          SizedBox(width: 12),
          Text(
            text,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
          ),
          Spacer(),
          Icon(Icons.chevron_right),
          SizedBox(height: 10),
          

        ],
      ),
    );
  }
}
