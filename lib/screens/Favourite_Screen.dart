import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/CheckoutRow.dart';
import 'package:frist_app_ui/widgets/Favourite_card.dart';
import 'package:frist_app_ui/widgets/cart_model.dart';
import 'package:frist_app_ui/widgets/showBottomsheet.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Faveirote",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight(500)),
              ),
            ],
          ),
          Divider(height: 30),
          SizedBox(height: 5),
          Expanded(
            child: ListView.separated(
              itemBuilder: (context, index) {
                final item1 = favouriteItems[index];
                return FavouriteItem(
                  image: Image.asset(item1.image, width: 70, height: 90),
                  name: item1.name,
                  price: "\$${item1.price}",
                  weight: item1.weight,
                );
              },
              separatorBuilder: (context, index) {
                return Divider(height: 30);
              },

              itemCount: favouriteItems.length,
            ),
          ),

          InkWell(
            onTap: () {
              showBottomSheet(
                 backgroundColor:  Colors.white,
                context: context,
                builder: (context) => Bottomsheet(),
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
              child: Center(
                child: Text(
                  "Add All To Cart",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}



