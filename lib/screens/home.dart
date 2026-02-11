import 'package:flutter/material.dart';
import 'package:test_application/components/anytoany.dart';
import 'package:test_application/components/usdtoany.dart';
import '../models/ratesmodel.dart';
import '../functions/fetchrates.dart';



class Home extends StatefulWidget {
  const Home({super.key});

  @override
 
    State<Home> createState() => _HomeState();
  
}

class _HomeState extends State<Home> {
  late Future<RatesModel> result;
  late Future<Map> allCurrencies;
  

  final formkey = GlobalKey<FormState>();
  @override

  void initState() {
    super.initState();
    result = fetchRates();
    allCurrencies = fetchRates().then((rates) => rates.rates);
  }
  Widget build(BuildContext context) {
    var h = MediaQuery.of(context).size.height;
    var w = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade900,
        title: const Text('Currency Converter'),
        centerTitle: true,
      ),
      body: Container(
        height: h,
        width: w,
        padding: EdgeInsets.only(top: 65, left: 15, right: 15, ),
        
        
        child: SingleChildScrollView(
          child: Form(key: formkey, child: FutureBuilder<RatesModel>(future: result, builder: (context, snapshot) {
            if(snapshot.connectionState == ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            return Center(
              child: FutureBuilder<Map>(future: allCurrencies, builder: (context, currentSnapshot) {
                if(currentSnapshot.connectionState == ConnectionState.waiting){
                  return Center(child: CircularProgressIndicator(),);
                }
                return Column(
                  children: [
                    UsdToAny(rates: snapshot.data!.rates, allCurrencies: currentSnapshot.data!),
                    SizedBox(height: 75),
                    AnyToAny(rates: snapshot.data!.rates, allCurrencies: currentSnapshot.data!), 
                   ],);
                    // You can add more widgets here to display the rates and currencies
                  
                  
              },),
                 
              
            );
          }
        )
      ),
        ),
      ),
      );
  }
}