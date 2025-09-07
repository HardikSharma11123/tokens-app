import 'package:bankapp/pages/bank_card_form.dart';
import 'package:bankapp/widgets/credit_card_display.dart';
import 'package:flutter/material.dart';

class CardPage extends StatelessWidget {
  const CardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0B),
      appBar: AppBar(
        title: const Text('My Cards'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Primary card
            const CreditCardDisplay(
              cardNumber: '4532123456789012',
              cardHolderName: 'John Doe',
              expiryDate: '12/28',
              cardType: 'VISA',
              cardColor: Color(0xFF1E3A8A),
            ),

            const SizedBox(height: 20),

            // Secondary card with different styling
            const CreditCardDisplay(
              cardNumber: '5555444433332222',
              cardHolderName: 'Jane Smith',
              expiryDate: '09/27',
              cardType: 'MASTERCARD',
              cardColor: Color(0xFF7C3AED),
            ),

            const SizedBox(height: 20),

            // Card with full number shown
            const CreditCardDisplay(
              cardNumber: '378282246310005',
              cardHolderName: 'Alex Johnson',
              expiryDate: '05/26',
              cardType: 'AMEX',
              cardColor: Color(0xFF059669),
              showFullNumber: true,
            ),

            const SizedBox(height: 30),

            // Action buttons
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BankCardFormPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Add Card'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.settings),
                    label: const Text('Manage'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFF1E3A8A),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
