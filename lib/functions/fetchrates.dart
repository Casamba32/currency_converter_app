import 'package:http/http.dart' as http;
import '../models/allcurrencies.dart';
import '../models/ratesmodel.dart';


Future<RatesModel> fetchRates() async {
  final response = await http.get(Uri.parse('https://openexchangerates.org/api/latest.json?app_id=39646f1785fa4d08958e5965449fbda3' ));
  print(response.body);
  final result = ratesModelFromJson(response.body);

  return result;
}

Future<Map> fetchcurrencies() async {
  final response = await http.get(Uri.parse('https://openexchangerates.org/api/currencies.json?app_id=39646f1785fa4d08958e5965449fbda3' ));
  final allcurrencies = allcurrenciesFromJson(response.body);
  

  return allcurrencies;
}


String convertusd(Map echangeRates, String usd, String currency){
  String output = ((echangeRates[currency]! * double.parse(usd)).toStringAsFixed(2));
  return output;
}

String convertany(Map echangeRates, String amount, String currencybase, String currencyfinal){
  String output = ((echangeRates[currencybase]! / echangeRates[currencyfinal]! * double.parse(amount)).toStringAsFixed(2).toString());
  return output;
}