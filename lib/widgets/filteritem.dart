import 'package:flutter/material.dart';

class FilterItem extends StatelessWidget {
  final String title;
  final bool checked;
  const FilterItem({super.key, required this.title, this.checked = false});

  @override
  Widget build(BuildContext context) {
    const green = Color(0xff53B175);
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: checked ? green : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: checked ? green : const Color(0xffB1B1B1),
                width: 1.5,
              ),
            ),
            child: checked
                ? const Icon(Icons.check, size: 18, color: Colors.white)
                : null,
          ),
          const SizedBox(width: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              color: checked ? green : const Color(0xff181725),
            ),
          ),
        ],
      ),
    );
  }
}