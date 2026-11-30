import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/CheckoutRow.dart';

class Bottomsheet extends StatelessWidget {
  const Bottomsheet ({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Checkout",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
              ),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Divider(),
          const CheckoutRow(title: "Delivery", value: "Select Method"),
          const CheckoutRow(
            title: "Payment",
            valueWidget: Icon(Icons.credit_card, color: Colors.red),
          ),
          const CheckoutRow(title: "Promo Code", value: "Pick discount"),
          const CheckoutRow(title: "Total Cost", value: "\$13.97"),
          const SizedBox(height: 10),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text.rich(
              TextSpan(
                text: "By placing an order you agree to our ",
                style: TextStyle(fontSize: 14, color: Color(0xff7C7C7C)),
                children: [
                  TextSpan(
                    text: "Terms",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  TextSpan(text: " And "),
                  TextSpan(
                    text: "Conditions",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 25),
          GestureDetector(
            onTap: () {},
            child: Container(
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xff53B175),
                borderRadius: BorderRadius.circular(19),
              ),
              child: const Center(
                child: Text(
                  "Place Order",
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

