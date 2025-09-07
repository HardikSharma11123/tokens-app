import 'package:bankapp/widgets/transaction_item.dart';
import 'package:flutter/material.dart';

class TransactionPage extends StatelessWidget {
  const TransactionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0B),
      appBar: AppBar(
        title: const Text('My Transaction'),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            buildTransactionItem(
              icon: Icons.shopping_cart,
              title: 'Amazon Purchase',
              subtitle: 'Today, 2:30 PM',
              amount: '-\$89.99',
              color: Colors.red,
            ),
            buildTransactionItem(
              icon: Icons.account_balance,
              title: 'Salary Deposit',
              subtitle: 'Yesterday, 9:00 AM',
              amount: '+\$3,200.00',
              color: Colors.green,
            ),
            buildTransactionItem(
              icon: Icons.local_gas_station,
              title: 'Gas Station',
              subtitle: 'Jun 8, 6:45 PM',
              amount: '-\$45.20',
              color: Colors.red,
            ),
          ],
        ),
      ),
    );
  }
}
