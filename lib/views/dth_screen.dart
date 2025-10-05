// lib/screens/dth_screen.dart
import 'package:flutter/material.dart';
import '../widgets/pay_now_button.dart';

class DthScreen extends StatelessWidget {
  const DthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController customerIdController = TextEditingController();
    final TextEditingController amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("DTH Recharge"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: customerIdController,
              decoration: const InputDecoration(
                labelText: "Customer ID",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Recharge Amount",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            PayNowButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("DTH Recharge Initiated!")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
