import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/Catecory_item.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
        child: Column(
          children: [
            SizedBox(height: 10),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 30),
                  child: ClipOval(
                    child: Image.asset(
                      "assets/Ammr.png.jpeg",
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                SizedBox(width: 30),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              "Ammar hazem",
                              maxLines: 1,
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight(400),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                          SizedBox(width: 10),
                          Icon(Icons.edit, size: 20, color: Colors.green),
                        ],
                      ),
                      const Text(
                        "ammar@gmail.com",
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 20),
            Divider(),

            Category_Item(iconData: Icons.shopping_bag_outlined, text: "Order"),
            Divider(),
            Category_Item(iconData: Icons.badge_outlined, text: "My Details"),
            Divider(),
            Category_Item(
              iconData: Icons.location_on_outlined,
              text: "Delivery Address",
            ),
            Divider(),
            Category_Item(
              iconData: Icons.credit_card_outlined,
              text: "Payment Methods",
            ),
            Divider(),
            Category_Item(
              iconData: Icons.local_offer_outlined,
              text: "Promo Code",
            ),
            Divider(),
            Category_Item(
              iconData: Icons.notifications_none,
              text: "Notifications",
            ),
            Divider(),
            Category_Item(iconData: Icons.help_outline, text: "Help"),
            Divider(),

            Category_Item(iconData: Icons.info_outline, text: "About"),
            Divider(),
            SizedBox(height: 30),

            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              height: 60,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  const Icon(Icons.logout, color: Colors.green),
                  const Expanded(
                    child: Center(
                      child: Text(
                        "Log Out",
                        style: TextStyle(
                          color: Colors.green,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    )));
    
  }
}
