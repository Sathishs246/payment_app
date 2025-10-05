import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:payment_app/views/recharge_screen.dart';
import 'package:payment_app/views/scanner_onboarding.dart';
import 'package:payment_app/views/scanner_screen.dart';
import 'package:payment_app/views/train_screen.dart';
import 'package:payment_app/views/water_screen.dart';
import 'bank_screen.dart';
import 'broadband_screen.dart';
import 'card_screen.dart';
import 'dth_screen.dart';
import 'electricity_screen.dart';




class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> banners = [
      "assets/banner1.jpg",
      "assets/banner2.png",
    ];

    // ✅ Quick Actions Data with navigation target
    final List<Map<String, dynamic>> quickActions = [
      {"icon": Icons.phone_android, "label": "Recharge", "screen": const RechargeScreen()},
      {"icon": Icons.flash_on, "label": "Electricity", "screen": const ElectricityScreen()},
      {"icon": Icons.tv, "label": "DTH", "screen": const DthScreen()},
      {"icon": Icons.wifi, "label": "Broadband", "screen": const BroadbandScreen()},
      {"icon": Icons.account_balance, "label": "Bank", "screen": const BankScreen()},
      {"icon": Icons.credit_card, "label": "Card", "screen": const CardScreen()},
      {"icon": Icons.water_drop, "label": "Water", "screen": const WaterScreen()},
      {"icon": Icons.train, "label": "Train", "screen": const TrainScreen()},
    ];

    return Scaffold(
      backgroundColor: Colors.blue[100],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 🔵 Top Blue Section
            Container(
              decoration: const BoxDecoration(
                color: Color(0xFF1A73E8),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                children: [
                  Row(
                    children: [
                      const SizedBox(height: 100),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const TextField(
                            decoration: InputDecoration(
                              hintText: "Pay by name or Phone number",
                              border: InputBorder.none,
                              icon: Icon(Icons.search, color: Colors.grey),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      const CircleAvatar(
                        backgroundImage: AssetImage("assets/profile_pic.jpg"),
                        radius: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      // Scan button
                      SizedBox(
                        height: 90,
                        width: 100,
                        child: GestureDetector(
                          onTap: () async {
                            final result = await Navigator.push(context, MaterialPageRoute(builder: (_) => const ScannerOnboarding()));
                            if (result != null) {
                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Scanned: $result")));
                            }
                          },


                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.qr_code_scanner,
                                    size: 30, color: Colors.blue),
                                SizedBox(height: 6),
                                Text(
                                  "Scan",
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Build Houses (transparent style)
                      Expanded(
                        flex: 2,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10), // Frosted
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.4)),
                              ),
                              child: Row(
                                children: const [
                                  CircleAvatar(
                                    backgroundColor: Colors.white,
                                    child: Icon(Icons.home,
                                        size: 30, color: Colors.black),
                                  ),
                                  SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      "Build houses in Indi-Home",
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                  Icon(Icons.arrow_forward_ios,
                                      size: 16, color: Colors.white70),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // 🖼 Banner Carousel
            CarouselSlider(
              options: CarouselOptions(
                height: 160,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.85,
              ),
              items: banners.map((banner) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    banner,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                );
              }).toList(),
            ),

            // ⚡ Quick Actions Grid
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: quickActions.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => quickActions[index]["screen"],
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Colors.white,
                          child: Icon(
                            quickActions[index]["icon"],
                            size: 28,
                            color: Colors.blue,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          quickActions[index]["label"],
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
