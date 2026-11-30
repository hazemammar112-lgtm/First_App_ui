import 'package:flutter/material.dart';

class FavouriteItem extends StatelessWidget {
  const FavouriteItem({
    super.key,
    required this.image,
    required this.name,
    required this.price, required this.weight,
  });

  final Widget image;
  final String name;
  final String weight;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:14),
          child: image
        ),
        SizedBox(width: 25),

        Column(
          children: [
            Text(
              name,

              style: TextStyle(fontSize: 22, fontWeight: FontWeight(700)),
            ),

            Text(
              weight,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight(300)),
            ),
          ],
        ),
        SizedBox(width: 50),

        Text(
          price,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight(600)),
        ),
        SizedBox(width: 5),
        Icon(Icons.chevron_right),
      ],
    );
  }
}
