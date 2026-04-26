import 'package:flutter/material.dart';
import '../../../core/widgets/custom_button.dart';
import '../../../app/routes.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selectedMethod = 'upi';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment Method'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Select Payment Method',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildPaymentOption('upi', 'UPI (Google Pay, PhonePe)', Icons.account_balance_wallet_outlined),
            const SizedBox(height: 12),
            _buildPaymentOption('card', 'Credit / Debit Card', Icons.credit_card_outlined),
            const SizedBox(height: 12),
            _buildPaymentOption('netbanking', 'Net Banking', Icons.account_balance_outlined),
            const SizedBox(height: 12),
            _buildPaymentOption('cod', 'Cash on Delivery', Icons.money_outlined),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Total to Pay', style: TextStyle(fontWeight: FontWeight.bold)),
                  Text('₹4,998', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: Colors.blue)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'PAY NOW',
              onPressed: () {
                Navigator.pushReplacementNamed(context, AppRouter.paymentSuccess);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String id, String title, IconData icon) {
    final isSelected = selectedMethod == id;
    return InkWell(
      onTap: () => setState(() => selectedMethod = id),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: isSelected ? Colors.blue : Colors.grey.shade300, width: isSelected ? 2 : 1),
          borderRadius: BorderRadius.circular(12),
          color: isSelected ? Colors.blue.withOpacity(0.05) : Colors.transparent,
        ),
        child: Row(
          children: [
            Icon(icon, color: isSelected ? Colors.blue : Colors.grey),
            const SizedBox(width: 16),
            Text(title, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
            const Spacer(),
            if (isSelected) const Icon(Icons.check_circle, color: Colors.blue),
          ],
        ),
      ),
    );
  }
}
