import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/login_page.dart';
import 'package:frist_app_ui/widgets/category_list.dart';
import 'package:frist_app_ui/widgets/product_list.dart';
import 'package:frist_app_ui/widgets/section_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  

  @override
  Widget build(BuildContext context) {
    final List<String> image = [
      "assets/banner.png",
      "assets/banner2.png",
     
      "assets/banner.png",
      "assets/banner2.png",
      "assets/banner.png",
      "assets/banner2.png",
     
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13),
            child: Column(
              children: [
                SizedBox(height: 40),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },

                  child: Image.asset("assets/Group.png", width: 30),
                ),
                SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.location_on, color: Color(0xff4C4F4D)),
                    Text(
                      "Dhaka, Banassre",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Color(0xff4C4F4D),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 15),
                TextFormField(
                  decoration: InputDecoration(
                    fillColor: Color(0xffF2F3F2),
                    filled: true,

                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    prefixIcon: Icon(Icons.search),
                    hintText: "Search Store",
                    hintStyle: TextStyle(
                      fontWeight: FontWeight(600),
                      color: Color(0xff7C7C7C),
                    ),
                  ),
                ),

                SizedBox(height: 20),


                CarouselSlider(
  options: CarouselOptions(height: 150,
     
    autoPlay: true,
    enlargeCenterPage: true,
    viewportFraction: 0.9,
    aspectRatio: 2.0,
    initialPage: 0,
  ),
  items: image.map((item1) {
    return Builder(
      builder: (BuildContext context) {
        return Container(
          width: MediaQuery.of(context).size.width,
          margin: EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
           image: DecorationImage(
              image: AssetImage(item1),
              fit: BoxFit.cover,
            ),
          ),
        );
      },
    );
  }).toList(),
),

                SizedBox(height: 10),

                SectionHeader(text: "Exclusive Offer"),
                SizedBox(height: 20),

                ProductList(
                ),
                SizedBox(height: 20),
                SectionHeader(text: "Best Selling"),
                SizedBox(height: 20),
                ProductList(
                ),
                SizedBox(height: 20),
                SectionHeader(text: "Groceries"),
                SizedBox(height: 20),
                CategoryList(),
                SizedBox(height: 20),
                ProductList( ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


