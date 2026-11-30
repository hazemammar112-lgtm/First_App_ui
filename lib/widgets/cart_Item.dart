import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/Counter_logic.dart';
import 'package:frist_app_ui/widgets/cart_model.dart';

class CART_Item extends StatelessWidget {
  const CART_Item({super.key, required this.item});
  final CartModel item;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(.0),
      child: Row(
        children: [
          Image.asset(item.image, width: 100, height: 90),
          SizedBox(width: 30),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                item.name,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight(400)),
              ),
              Text(
                item.weight,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight(400)),
              ),
              SizedBox(height: 15),
              Counter_logic(),
            ],
          ),

          Spacer(),
          Column(
            children: [
              Icon(Icons.close),
              SizedBox(height: 40),
              Text(
                "\$${item.price}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight(600)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
