import 'package:flutter/material.dart';
import 'package:frist_app_ui/widgets/Counter_logic.dart';
// import 'package:frist_app_ui/widgets/Counter_logic.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(20, 15, 20, 20),
                      decoration: const BoxDecoration(
                        color: Color(0xffF2F3F2),
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(25),
                          bottomRight: Radius.circular(25),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Icon(Icons.arrow_back_ios_new, size: 20),
                              Icon(Icons.ios_share),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Image.asset("assets/apple.png", height: 190),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              _Dot(active: true),
                              _Dot(),
                              _Dot(),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 25),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: const [
                              Text(
                                "Naturel Red Apple",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff181725),
                                ),
                              ),
                              Icon(Icons.favorite_border, color: Color(0xff7C7C7C)),
                            ],
                          ),
                          const SizedBox(height: 5),
                          const Text(
                            "1kg, Price",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Color(0xff7C7C7C),
                            ),
                          ),
                          const SizedBox(height: 25),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Counter_logic(),
                              const Text(
                                "\$4.99",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xff181725),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          const Divider(color: Color(0xffE2E2E2)),
                          const _DetailRow(
                            title: "Product Detail",
                            trailing: SizedBox(),
                            icon: Icons.keyboard_arrow_down,
                          ),
                          const Text(
                            "Apples Are Nutritious. Apples May Be Good For Weight Loss. "
                            "Apples May Be Good For Your Heart. As Part Of A Healtful "
                            "And Varied Diet.",
                            style: TextStyle(
                              fontSize: 13,
                              color: Color(0xff7C7C7C),
                              height: 1.6,
                            ),
                          ),
                          const SizedBox(height: 10),
                          const Divider(color: Color(0xffE2E2E2)),
                          _DetailRow(
                            title: "Nutritions",
                            trailing: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xffEBEBEB),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: const Text(
                                "100gr",
                                style: TextStyle(fontSize: 10, color: Color(0xff7C7C7C)),
                              ),
                            ),
                          ),
                          const Divider(color: Color(0xffE2E2E2)),
                          _DetailRow(
                            title: "Review",
                            trailing: Row(
                              children: List.generate(
                                5,
                                (i) => const Icon(Icons.star, size: 18, color: Color(0xffF3603F)),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 15),
              child: Container(
                width: double.infinity,
                height: 62,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: const Color(0xff53B175),
                  borderRadius: BorderRadius.circular(19),
                ),
                child: const Text(
                  "Add To Basket",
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
    );
  }
}

class _Dot extends StatelessWidget {
  final bool active;
  const _Dot({this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: active ? 16 : 6,
      height: 4,
      margin: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: active ? const Color(0xff53B175) : const Color(0xffB1B1B1),
        borderRadius: BorderRadius.circular(5),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String title;
  final Widget trailing;
  final IconData icon;
  const _DetailRow({
    required this.title,
    required this.trailing,
    this.icon = Icons.arrow_forward_ios,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          const Spacer(),
          trailing,
          const SizedBox(width: 10),
          Icon(icon, size: icon == Icons.arrow_forward_ios ? 16 : 24),
        ],
      ),
    );
  }
}