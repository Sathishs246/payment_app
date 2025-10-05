// lib/screens/recharge_screen.dart
import 'package:flutter/material.dart';

import '../widgets/pay_now_button.dart';

class RechargeScreen extends StatefulWidget {
  const RechargeScreen({super.key});

  @override
  State<RechargeScreen> createState() => _RechargeScreenState();
}

class _RechargeScreenState extends State<RechargeScreen> {
  int? selectedPlan;
  String operatorName = "";
  final TextEditingController numberController = TextEditingController();

  final List<Map<String, dynamic>> plans = [
    {"title": "25 GB+ 200 Min", "sub": "For a limited time only!", "price": "\₹20", "validity": "30 Days", "coins": "25,700", "tag": "Only for you"},
    {"title": "30 GB", "sub": "", "price": "\₹30", "validity": "30 Days", "coins": "40,055", "tag": "Cashback 5%"},
    {"title": "50 GB+", "sub": "For a limited time only!", "price": "\₹40", "validity": "30 Days", "coins": "25,700", "tag": "Only for you"},
    {"title": "15 GB", "sub": "", "price": "\₹10", "validity": "20 Days", "coins": "10,500", "tag": ""},
    {"title": "10 GB", "sub": "", "price": "\₹50", "validity": "10 Days", "coins": "5,000", "tag": ""},
  ];


  // ✅ Detect operator based on prefix
  void detectOperator(String number) {
    if (number.length < 4) {
      setState(() => operatorName = "");
      return;
    }

    String prefix = number.substring(0, 4);

    if (["9810", "9820", "9830"].contains(prefix)) {
      operatorName = "Airtel";
    } else if (["7010", "7020", "7030"].contains(prefix)) {
      operatorName = "Jio";
    } else if (["9010", "9020", "9030"].contains(prefix)) {
      operatorName = "VI";
    } else if (["9410", "9420"].contains(prefix)) {
      operatorName = "BSNL";
    } else {
      operatorName = "Unknown Operator";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Mobile Recharge"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          // ✅ Mobile number field
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: numberController,
              keyboardType: TextInputType.number,
              maxLength: 10,
              decoration: InputDecoration(
                labelText: "Mobile Number",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
              onChanged: detectOperator,
            ),
          ),

          // ✅ Show operator name beautifully after 10 digits
          if (operatorName.isNotEmpty)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                border: Border.all(color: Colors.red),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.sim_card, color: Colors.red, size: 28),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      operatorName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // ✅ Show plans only if number is valid & operator detected
          if (operatorName.isNotEmpty)
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: plans.length,
                itemBuilder: (context, index) {
                  final plan = plans[index];
                  final isSelected = selectedPlan == index;

                  return GestureDetector(
                    onTap: () {
                      setState(() => selectedPlan = index);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: isSelected ? Colors.blue : Colors.grey.shade300,
                          width: isSelected ? 2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Title + Price + Tag
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(plan["title"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                    if (plan["sub"] != "")
                                      Text(plan["sub"], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(plan["price"], style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                                  if (plan["tag"] != "")
                                    Container(
                                      margin: const EdgeInsets.only(top: 4),
                                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: plan["tag"] == "Cashback 5%" ? Colors.red.withOpacity(0.1) : Colors.orange.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        plan["tag"],
                                        style: TextStyle(
                                          color: plan["tag"] == "Cashback 5%" ? Colors.red : Colors.orange,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // Validity + Coins
                          Row(
                            children: [
                              Icon(Icons.calendar_today, size: 14, color: Colors.grey.shade600),
                              const SizedBox(width: 4),
                              Text(plan["validity"], style: TextStyle(color: Colors.grey.shade700)),
                              const SizedBox(width: 16),
                              Icon(Icons.monetization_on, size: 14, color: Colors.amber.shade700),
                              const SizedBox(width: 4),
                              Text(plan["coins"], style: TextStyle(color: Colors.grey.shade700)),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),

      // ✅ Pay Now Button
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: PayNowButton(
            onPressed: () {

            },

        ),
      ),
    );
  }
}
