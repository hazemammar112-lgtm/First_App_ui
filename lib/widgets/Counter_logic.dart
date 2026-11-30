import 'package:flutter/material.dart';

class Counter_logic extends StatelessWidget {
  const Counter_logic({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: const Icon(Icons.remove, color: Color(0xffB3B3B3)),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "1",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight(700),
            ),
          ),
        ),
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: const Icon(Icons.add, color: Colors.green),
        ),
      ],
    );
  }
}
