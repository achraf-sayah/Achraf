import 'package:flutter/material.dart';

void main() {
  runApp(USDLBPApp());
}

class USDLBPApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConverterPage(),
    );
  }
}

class ConverterPage extends StatefulWidget {
  @override
  _ConverterPageState createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  TextEditingController amountController = TextEditingController();
  TextEditingController rateController = TextEditingController(text: "89500");

  String result = "";
  bool isUsdToLbp = true;

  void convert() {
    double amount = double.tryParse(amountController.text) ?? 0;
    double rate = double.tryParse(rateController.text) ?? 0;

    double output = isUsdToLbp ? amount * rate : amount / rate;

    setState(() {
      result = output.toStringAsFixed(2);
    });
  }

  void swap() {
    setState(() {
      isUsdToLbp = !isUsdToLbp;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("USD ↔ LBP Converter"),
          centerTitle: true,
        ),
        body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextField(
                  controller: amountController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Amount",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 14),
                TextField(
                  controller: rateController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: "Rate (LBP)",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: convert,
                  child: Text(isUsdToLbp ? "Convert USD → LBP" : "Convert LBP → USD"),
                ),

                SizedBox(height: 15),
                ElevatedButton(
                  onPressed: swap,
                  child: Text("Swap USD ↔ LBP"),
                ),

                SizedBox(height: 30),
                Text(
                  "Result: $result",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
              ],
            ),
        ),
        );
    }
}