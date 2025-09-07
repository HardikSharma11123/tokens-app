import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class BankCardFormPage extends StatefulWidget {
  @override
  _BankCardFormPageState createState() => _BankCardFormPageState();
}

class _BankCardFormPageState extends State<BankCardFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Credit Card Controllers
  final _creditCardNumberController = TextEditingController();
  final _creditCardHolderController = TextEditingController();
  final _creditExpiryController = TextEditingController();
  final _creditCvvController = TextEditingController();

  // Debit Card Controllers
  final _debitCardNumberController = TextEditingController();
  final _debitCardHolderController = TextEditingController();
  final _debitExpiryController = TextEditingController();
  final _debitCvvController = TextEditingController();

  String _selectedCardType = 'credit';

  @override
  void dispose() {
    // Dispose all controllers
    _creditCardNumberController.dispose();
    _creditCardHolderController.dispose();
    _creditExpiryController.dispose();
    _creditCvvController.dispose();
    _debitCardNumberController.dispose();
    _debitCardHolderController.dispose();
    _debitExpiryController.dispose();
    _debitCvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0A0B),
      appBar: AppBar(
        title: Text('Bank Card Details'),
        backgroundColor: Colors.blue[600],
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Card Type Selection
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      spreadRadius: 1,
                      blurRadius: 5,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Card Type',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[800],
                      ),
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text('Credit Card'),
                            value: 'credit',
                            groupValue: _selectedCardType,
                            onChanged: (value) {
                              setState(() {
                                _selectedCardType = value!;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                        Expanded(
                          child: RadioListTile<String>(
                            title: Text('Debit Card'),
                            value: 'debit',
                            groupValue: _selectedCardType,
                            onChanged: (value) {
                              setState(() {
                                _selectedCardType = value!;
                              });
                            },
                            contentPadding: EdgeInsets.zero,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              // Credit Card Section
              if (_selectedCardType == 'credit')
                _buildCardSection(
                  title: 'Credit Card Details',
                  cardNumberController: _creditCardNumberController,
                  cardHolderController: _creditCardHolderController,
                  expiryController: _creditExpiryController,
                  cvvController: _creditCvvController,
                  color: Colors.blue,
                ),

              // Debit Card Section
              if (_selectedCardType == 'debit')
                _buildCardSection(
                  title: 'Debit Card Details',
                  cardNumberController: _debitCardNumberController,
                  cardHolderController: _debitCardHolderController,
                  expiryController: _debitExpiryController,
                  cvvController: _debitCvvController,
                  color: Colors.deepPurple,
                ),

              SizedBox(height: 30),

              // Submit Button
              Container(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        _selectedCardType == 'credit'
                            ? Colors.blue[600]
                            : Colors.deepPurple[600],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    'Save Card Details',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCardSection({
    required String title,
    required TextEditingController cardNumberController,
    required TextEditingController cardHolderController,
    required TextEditingController expiryController,
    required TextEditingController cvvController,
    required MaterialColor color,
  }) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.credit_card, color: color[600], size: 24),
              SizedBox(width: 8),
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[800],
                ),
              ),
            ],
          ),
          SizedBox(height: 20),

          // Card Number
          TextFormField(
            controller: cardNumberController,
            decoration: InputDecoration(
              labelText: 'Card Number',
              hintText: '1234 5678 9012 3456',
              prefixIcon: Icon(Icons.credit_card, color: color[600]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: color[600]!, width: 2),
              ),
            ),
            keyboardType: TextInputType.number,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(16),
              CardNumberInputFormatter(),
            ],
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter card number';
              }
              if (value.replaceAll(' ', '').length < 16) {
                return 'Card number must be 16 digits';
              }
              return null;
            },
          ),

          SizedBox(height: 16),

          // Card Holder Name
          TextFormField(
            controller: cardHolderController,
            decoration: InputDecoration(
              labelText: 'Card Holder Name',
              hintText: 'Name',
              prefixIcon: Icon(Icons.person, color: color[600]),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide(color: color[600]!, width: 2),
              ),
            ),
            textCapitalization: TextCapitalization.words,
            validator: (value) {
              if (value == null || value.isEmpty) {
                return 'Please enter card holder name';
              }
              return null;
            },
          ),

          SizedBox(height: 16),

          Row(
            children: [
              // Expiry Date
              Expanded(
                flex: 2,
                child: TextFormField(
                  controller: expiryController,
                  decoration: InputDecoration(
                    labelText: 'Expiry Date',
                    hintText: 'MM/YY',
                    prefixIcon: Icon(Icons.date_range, color: color[600]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: color[600]!, width: 2),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(4),
                    ExpiryDateInputFormatter(),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter expiry date';
                    }
                    if (value.length < 5) {
                      return 'Enter valid expiry date';
                    }
                    return null;
                  },
                ),
              ),

              SizedBox(width: 16),

              // CVV
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: cvvController,
                  decoration: InputDecoration(
                    labelText: 'CVV',
                    hintText: '123',
                    prefixIcon: Icon(Icons.security, color: color[600]),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: color[600]!, width: 2),
                    ),
                  ),
                  keyboardType: TextInputType.number,
                  obscureText: true,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(3),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter CVV';
                    }
                    if (value.length < 3) {
                      return 'CVV must be 3 digits';
                    }
                    return null;
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Process form data
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '${_selectedCardType == 'credit' ? 'Credit' : 'Debit'} card details saved successfully!',
          ),
          backgroundColor:
              _selectedCardType == 'credit'
                  ? Colors.blue[600]
                  : Colors.green[600],
        ),
      );

      // Here you would typically save the data or make an API call
      print('Card Type: $_selectedCardType');
      if (_selectedCardType == 'credit') {
        print('Credit Card Number: ${_creditCardNumberController.text}');
        print('Credit Card Holder: ${_creditCardHolderController.text}');
        print('Credit Expiry: ${_creditExpiryController.text}');
        print('Credit CVV: ${_creditCvvController.text}');
      } else {
        print('Debit Card Number: ${_debitCardNumberController.text}');
        print('Debit Card Holder: ${_debitCardHolderController.text}');
        print('Debit Expiry: ${_debitExpiryController.text}');
        print('Debit CVV: ${_debitCvvController.text}');
      }
    }
  }
}

// Custom input formatter for card number (adds spaces every 4 digits)
class CardNumberInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    if (newValue.selection.baseOffset == 0) {
      return newValue;
    }

    var buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 4 == 0 && nonZeroIndex != text.length) {
        buffer.write('  '); // Add double space
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}

// Custom input formatter for expiry date (adds slash after 2 digits)
class ExpiryDateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    var text = newValue.text;

    if (newValue.selection.baseOffset == 0) {
      return newValue;
    }

    var buffer = StringBuffer();
    for (int i = 0; i < text.length; i++) {
      buffer.write(text[i]);
      var nonZeroIndex = i + 1;
      if (nonZeroIndex % 2 == 0 &&
          nonZeroIndex != text.length &&
          text.length > 2) {
        buffer.write('/');
      }
    }

    var string = buffer.toString();
    return newValue.copyWith(
      text: string,
      selection: TextSelection.collapsed(offset: string.length),
    );
  }
}
