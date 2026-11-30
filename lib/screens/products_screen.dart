import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/cart_model.dart';
import 'package:frist_app_ui/widgets/product_card.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("😂 البونص ي هندسه"), centerTitle: true),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.all(16),
                itemCount: Items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 10,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  final item = Items[index];
                  return ProductCard(
                    text: item.name,
                    kg: item.weight,
                    price: "\$${item.price}",
                    image: Expanded(child: Image.asset(item.image, )),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
