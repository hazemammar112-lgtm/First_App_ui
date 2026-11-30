import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/Cart_Item.dart';
import 'package:frist_app_ui/widgets/Counter_logic.dart';
import 'package:frist_app_ui/widgets/OrderFailedDialog.dart';
import 'package:frist_app_ui/widgets/cart_model.dart';

class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "My CART",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight(500)),
              ),
            ],
          ),
          Divider(height: 33),
          SizedBox(height: 8),

          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                return CART_Item(item: Items[index]);
              },
              separatorBuilder: (context, index) {
                return Divider(height: 25, indent: 20, endIndent: 20,);
              },
              itemCount: Items.length,
            ),
          ),

          InkWell(
           onTap: (){

            showDialog(
  context: context,
  builder: (context) => const OrderFailedDialog(),
);
           },
            child: Container(
              margin: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Color(0xff53B175),
                borderRadius: BorderRadius.circular(10),
              ),
              height: 50,
              width: 340,
              child: Stack(
                children: [
                  const Center(
                    child: Text(
                      "Go To Checkout",
                      style: TextStyle(color: Colors.white, fontSize: 20),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Container(
                      margin: const EdgeInsets.only(right: 12),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xff489E67),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        "\$12.96",
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
