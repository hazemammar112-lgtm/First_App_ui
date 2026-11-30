import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/cart_model.dart';
import 'package:frist_app_ui/widgets/product_card.dart';

class ProductList extends StatelessWidget {
  const ProductList({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: Items.length,
        separatorBuilder: (context, index) => SizedBox(width: 15),
        itemBuilder: (context, index) {
          final item = Items[index];

          return ProductCard(
            image: Image.asset(item.image, height: 90),
            text: item.name,
            kg: item.weight,
            price: "\$${item.price}",
          );
        },
      ),
    );
  }
}
