import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TP1 App',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),
      home: CurrencyConverter(),
    );
  }
}

class CurrencyConverter extends StatefulWidget {
  @override
  _CurrencyConverterState createState() => _CurrencyConverterState();
}

class _CurrencyConverterState extends State<CurrencyConverter> {
  TextEditingController _amountController = TextEditingController();
  String _selectedConversion = 'DinarToEuro';
  String _result = '';

  // Taux de change réels (Septembre 2025)
  double _dinarToEuro = 0.293; // 1 TND = 0.293 EUR
  double _euroToDinar = 3.41;  // 1 EUR = 3.41 TND

  void _convertCurrency() {
    double amount = double.tryParse(_amountController.text) ?? 0;
    double convertedAmount = 0;

    if (_selectedConversion == 'DinarToEuro') {
      convertedAmount = amount * _dinarToEuro;
      _result = 'Le résultat est ${convertedAmount.toStringAsFixed(3)} euros !';
    } else if (_selectedConversion == 'EuroToDinar') {
      convertedAmount = amount * _euroToDinar;
      _result = 'Le résultat est ${convertedAmount.toStringAsFixed(3)} dinars !';
    }

    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _amountController.text = '100';
    _selectedConversion = 'EuroToDinar';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('TP1 App'),
        backgroundColor: Color(0xFF9C27B0),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        color: Color(0xFFF3E5F5),
        padding: EdgeInsets.all(20),
        height: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 40),
            
            // Champ Montant
            Text(
              'Montant',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: 8),
            TextField(
              controller: _amountController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: UnderlineInputBorder(
                  borderSide: BorderSide(color: Colors.grey),
                ),
                focusedBorder: UnderlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF9C27B0)),
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
            ),
            
            SizedBox(height: 50),

            // Boutons radio
            Row(
              children: [
                Radio<String>(
                  value: 'DinarToEuro',
                  groupValue: _selectedConversion,
                  onChanged: (String? value) {
                    setState(() {
                      _selectedConversion = value!;
                    });
                  },
                  activeColor: Color(0xFF9C27B0),
                ),
                Text(
                  'Dinar ',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                Icon(Icons.arrow_forward, color: Color(0xFF4CAF50), size: 16),
                Text(
                  ' Euro',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
            
            SizedBox(height: 10),
            
            Row(
              children: [
                Radio<String>(
                  value: 'EuroToDinar',
                  groupValue: _selectedConversion,
                  onChanged: (String? value) {
                    setState(() {
                      _selectedConversion = value!;
                    });
                  },
                  activeColor: Color(0xFF9C27B0),
                ),
                Text(
                  'Euro ',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                Icon(Icons.arrow_forward, color: Color(0xFF4CAF50), size: 16),
                Text(
                  ' Dinar',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
              ],
            ),
            
            SizedBox(height: 40),

            // Affichage du résultat
            if (_result.isNotEmpty)
              Padding(
                padding: EdgeInsets.only(left: 20, bottom: 30),
                child: Text(
                  _result,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.red,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

            // Bouton CONVERTIR
            Center(
              child: Container(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  onPressed: _convertCurrency,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF9C27B0),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(25),
                    ),
                    elevation: 2,
                  ),
                  child: Text(
                    'CONVERTIR',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }
}