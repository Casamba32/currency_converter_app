import 'package:flutter/material.dart';
import '../functions/fetchrates.dart';

class AnyToAny extends StatefulWidget {
  const AnyToAny({super.key, required this.rates, required this.allCurrencies});

  final dynamic rates;
  final Map allCurrencies;

  @override
  State<AnyToAny> createState() => _AnyToAnyState();
}

class _AnyToAnyState extends State<AnyToAny> {
  TextEditingController amountController = TextEditingController();
  String dropdownValue1 = 'INR';
  String dropdownValue2 = 'AUD';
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
            const Center(
              child: Text(
                'Any to Any Currency',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              key: const Key('amount'),
              controller: amountController,
              cursorColor: Colors.white,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                hintText: 'Enter amount',
                hintStyle: TextStyle(color: Colors.white54),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 15),
            
            // Layout Fix: Directly use Expanded inside this Row
            Row(
              children: [
                Expanded(
                  child: DropdownButton<String>(
                    dropdownColor: Colors.grey.shade900,
                    value: widget.allCurrencies.containsKey(dropdownValue1) ? dropdownValue1 : null,
                    style: const TextStyle(color: Colors.white),
                    isExpanded: true,
                    items: widget.allCurrencies.keys.map((value) {
                      return DropdownMenuItem<String>(
                        value: value.toString(),
                        child: Text(value.toString()),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() { dropdownValue1 = newValue!; });
                    },
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Text('to', style: TextStyle(color: Colors.white)),
                ),
                Expanded(
                  child: DropdownButton<String>(
                    dropdownColor: Colors.grey.shade900,
                    value: widget.allCurrencies.containsKey(dropdownValue2) ? dropdownValue2 : null,
                    style: const TextStyle(color: Colors.white),
                    isExpanded: true,
                    items: widget.allCurrencies.keys.map((value) {
                      return DropdownMenuItem<String>(
                        value: value.toString(),
                        child: Text(value.toString()),
                      );
                    }).toList(),
                    onChanged: (newValue) {
                      setState(() { dropdownValue2 = newValue!; });
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  answer = "${amountController.text} $dropdownValue1 = ${convertany(widget.rates, amountController.text, dropdownValue1, dropdownValue2)} $dropdownValue2";
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueGrey.shade700,
                minimumSize: const Size(double.infinity, 45), // Makes button full width
              ),
              child: const Text('Convert', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 15),
            Text(
              answer,
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}