import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/filltering.dart';
import 'package:frist_app_ui/widgets/GroceryCategoryCard.dart';
// import 'package:frist_app_ui/widgets/grocery_category_card.dart';

class GroceryCategory {
  final String image;
  final String title;
  final Color color;

  const GroceryCategory({
    required this.image,
    required this.title,
    required this.color,
  });
}

const List<GroceryCategory> groceryCategories = [
  GroceryCategory(
    image: "assets/fruits_vegetables.png",
    title: "Fresh Fruits\n& Vegetable",
    color: Color(0xff53B175),
  ),
  GroceryCategory(
    image: "assets/cooking_oil.png",
    title: "Cooking Oil\n& Ghee",
    color: Color(0xffF8A44C),
  ),
  GroceryCategory(
    image: "assets/meat_fish.png",
    title: "Meat & Fish",
    color: Color(0xffF7A593),
  ),
  GroceryCategory(
    image: "assets/bakery_snacks..png",
    title: "Bakery & Snacks",
    color: Color(0xffD3B0E0),
  ),
  GroceryCategory(
    image: "assets/dairy_eggs.png",
    title: "Dairy & Eggs",
    color: Color(0xffFDE598),
  ),
  GroceryCategory(
    image: "assets/beverages.png",
    title: "Beverages",
    color: Color(0xffB7DFF5),
  ),
  GroceryCategory(
    image: "assets/fruits_vegetables.png",
    title: "Fresh Fruits\n& Vegetable",
    color: Color(0xff53B175),
  ),
  GroceryCategory(
    image: "assets/cooking_oil.png",
    title: "Cooking Oil\n& Ghee",
    color: Color(0xffF8A44C),
  ),
  GroceryCategory(
    image: "assets/meat_fish.png",
    title: "Meat & Fish",
    color: Color(0xffF7A593),
  ),
  GroceryCategory(
    image: "assets/bakery_snacks..png",
    title: "Bakery & Snacks",
    color: Color(0xffD3B0E0),
  ),
  GroceryCategory(
    image: "assets/dairy_eggs.png",
    title: "Dairy & Eggs",
    color: Color(0xffFDE598),
  ),
  GroceryCategory(
    image: "assets/beverages.png",
    title: "Beverages",
    color: Color(0xffB7DFF5),
  ),
  GroceryCategory(
    image: "assets/fruits_vegetables.png",
    title: "Fresh Fruits\n& Vegetable",
    color: Color(0xff53B175),
  ),
  GroceryCategory(
    image: "assets/cooking_oil.png",
    title: "Cooking Oil\n& Ghee",
    color: Color(0xffF8A44C),
  ),
  GroceryCategory(
    image: "assets/meat_fish.png",
    title: "Meat & Fish",
    color: Color(0xffF7A593),
  ),
  GroceryCategory(
    image: "assets/bakery_snacks..png",
    title: "Bakery & Snacks",
    color: Color(0xffD3B0E0),
  ),
  GroceryCategory(
    image: "assets/dairy_eggs.png",
    title: "Dairy & Eggs",
    color: Color(0xffFDE598),
  ),
  GroceryCategory(
    image: "assets/beverages.png",
    title: "Beverages",
    color: Color(0xffB7DFF5),
  ),
];

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Text(
                "Find Products",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 20),

              TextFormField(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FiltersScreen(),
                    ),
                  );
                },
                decoration: InputDecoration(
                  fillColor: const Color(0xffF2F3F2),
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide.none,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  prefixIcon: const Icon(Icons.search),
                  hintText: "Search Store",
                  hintStyle: const TextStyle(
                    fontWeight: FontWeight.w600,
                    color: Color(0xff7C7C7C),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  itemCount: groceryCategories.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 0.9,
                  ),
                  itemBuilder: (context, index) {
                    final item = groceryCategories[index];
                    return GroceryCategoryCard(
                      image: item.image,
                      title: item.title,
                      color: item.color,
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
