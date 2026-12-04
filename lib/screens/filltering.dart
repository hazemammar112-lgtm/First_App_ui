import 'package:flutter/material.dart';
import 'package:frist_app_ui/screens/exbloer.dart';
import 'package:frist_app_ui/widgets/filteritem.dart';

class FiltersScreen extends StatelessWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                children: [
                  Icon(Icons.close, size: 26),
                  Expanded(
                    child: Text(
                      "Filters",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
                    ),
                  ),
                  SizedBox(width: 26),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 20),
                decoration: const BoxDecoration(
                  color: Color(0xffF2F3F2),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionTitle(text: "Categories"),
                    const SizedBox(height: 20),
                    const FilterItem(title: "Eggs", checked: true),
                    const FilterItem(title: "Noodles & Pasta"),
                    const FilterItem(title: "Chips & Crisps"),
                    const FilterItem(title: "Fast Food"),
                    const SizedBox(height: 25),
                    const SectionTitle(text: "Brand"),
                    const SizedBox(height: 20),
                    const FilterItem(title: "Individual Collection"),
                    const FilterItem(title: "Cocola", checked: true),
                    const FilterItem(title: "Ifad"),
                    const FilterItem(title: "Kazi Farmas"),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ExploreScreen()),
                        );
                      },
                      child: Container(
                       
                        width: double.infinity,
                        height: 62,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xff53B175),
                          borderRadius: BorderRadius.circular(19),
                        ),
                        child: const Text(
                          "Apply Filter",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  const SectionTitle({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: Color(0xff181725),
      ),
    );
  }
}

