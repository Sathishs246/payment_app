// lib/screens/train_screen.dart
import 'package:flutter/material.dart';
import '../widgets/pay_now_button.dart';

class TrainScreen extends StatelessWidget {
  const TrainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController pnrController = TextEditingController();
    final TextEditingController amountController = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Train Ticket Booking"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: pnrController,
              decoration: const InputDecoration(
                labelText: "PNR Number",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Ticket Amount",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            PayNowButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Train Booking Initiated!")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
