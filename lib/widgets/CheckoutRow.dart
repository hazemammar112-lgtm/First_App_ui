import 'package:flutter/material.dart';

class CheckoutRow extends StatelessWidget {
  const CheckoutRow({
    super.key,
    required this.title,
    this.value,
    this.valueWidget,
  });

  final String title;
  final String? value;
  final Widget? valueWidget;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 15),
          child: Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xff7C7C7C),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (value != null)
                Text(
                  value!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              if (valueWidget != null) valueWidget!,
              const SizedBox(width: 10),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
