import 'package:exchange_rate_true/currency_info.dart';
import 'package:exchange_rate_true/http_input.dart';
import 'package:exchange_rate_true/calculate_value.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Currency Converter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Currency Converter'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  final TextEditingController currencyFromController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController currencyToController = TextEditingController();

  double? result;
  late Future<CurrencyList> futureCurrencyList;
  CurrencyList? listOfCurrencies;

  @override
  void initState() {
    super.initState();
    futureCurrencyList = fetchCurrencyList();
    futureCurrencyList.then((data) {
      setState(() {
        listOfCurrencies = data;
      });
    });
  }

  @override
  void dispose() {
    currencyFromController.dispose();
    amountController.dispose();
    currencyToController.dispose();
    super.dispose();
  }

void finalConversion(){
  if (listOfCurrencies == null) return;

    String cur1 = currencyFromController.text;
    String cur2 = currencyToController.text;
    double? amount = double.tryParse(amountController.text);

    double? rate1 = searchList(cur1, listOfCurrencies!.data);
    double? rate2 = searchList(cur2, listOfCurrencies!.data);
    double? finalAmount = calculateValue(rate1, rate2, amount);

  setState(() {
    result = finalAmount;
  });

}

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Currency Converter',
            style: GoogleFonts.interTight(
              fontSize: 22,
              color: Colors.white,
            ),
          ),
          backgroundColor: theme.colorScheme.primary,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 20),

                // 🔹 ORIGINAL
                Text(
                  'Original Currency:',
                  style: GoogleFonts.inter(fontSize: 28),
                ),

                const SizedBox(height: 10),

                _buildInput(currencyFromController, 'Type abbreviation'),

                const SizedBox(height: 10),

                Text('Amount', style: GoogleFonts.inter()),

                _buildInput(amountController, 'Insert amount',
                    isNumber: true),

                const SizedBox(height: 20),

                // 🔹 TARGET
                Text(
                  'Desired Currency:',
                  style: GoogleFonts.inter(fontSize: 28),
                ),

                const SizedBox(height: 10),

                _buildInput(currencyToController, 'Type abbreviation'),

                const SizedBox(height: 20),

                // 🔘 BUTTON (replaces FFButtonWidget)
                ElevatedButton(
                  onPressed: finalConversion,
                  child: const Text('Convert'),
                ),

                const SizedBox(height: 40),

                // 🔢 RESULT
                Text(
                  result != null
                      ? result!.toStringAsFixed(2)
                      : 'Enter values',
                  style: GoogleFonts.inter(fontSize: 40),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }


  Widget _buildInput(TextEditingController controller, String hint,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SizedBox(
        width: 200,
        child: TextField(
          controller: controller,
          keyboardType:
          isNumber ? TextInputType.number : TextInputType.text,
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),
      ),
    );
  }
}
