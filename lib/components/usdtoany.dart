import 'package:flutter/material.dart';
import '../functions/fetchrates.dart';

class UsdToAny extends StatefulWidget {
  const UsdToAny({super.key, required this.rates, required this.allCurrencies});

  final dynamic rates;
  final Map allCurrencies; // This is treated as Map<dynamic, dynamic>

  @override
  State<UsdToAny> createState() => _UsdToAnyState();
}

class _UsdToAnyState extends State<UsdToAny> {
  TextEditingController usdController = TextEditingController();
  String dropdownValue = 'INR';
  String answer = 'Converted currency';

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              child: const Text(
                'USD to Any Currency',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              key: const Key('usd'),
              controller: usdController,
              cursorColor: Colors.white,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Enter amount in USD',
                hintStyle: TextStyle(color: Colors.white54),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    dropdownColor: Colors.grey.shade900,
                    // Check if the current value exists in the map to avoid crash
                    value: widget.allCurrencies.containsKey(dropdownValue) ? dropdownValue : null,
                    style: const TextStyle(color: Colors.white),
                    icon: const Icon(
                      Icons.arrow_drop_down_rounded,
                      color: Colors.white,
                    ),
                    iconSize: 24,
                    elevation: 16,
                    isExpanded: true,
                    underline: Container(
                      height: 2,
                      color: Colors.grey.shade400,
                    ),
                    onChanged: (String? newValue) {
                      if (newValue != null) {
                        setState(() {
                          dropdownValue = newValue;
                        });
                      }
                    },
                    // FIX: Explicitly cast keys to strings to satisfy DropdownMenuItem<String>
                    items: widget.allCurrencies.keys.map((value) {
                      return DropdownMenuItem<String>(
                        value: value.toString(),
                        child: Text(
                          value.toString(),
                          style: const TextStyle(color: Colors.white),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Container(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    answer = "${usdController.text} USD = ${convertusd(widget.rates, usdController.text, dropdownValue)} $dropdownValue";
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey.shade700,
                ),
                child: const Text('Convert', style: TextStyle(color: Colors.white)),
              ),
            ),
            const SizedBox(height: 15),
           Container(
            child: Text(
              answer,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
           )
          ], // Added missing closing bracket for Column
        ),
      ),
    );
  }
}