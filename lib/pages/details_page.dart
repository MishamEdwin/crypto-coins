import 'package:flutter/material.dart';

class DetailsPage extends StatelessWidget{
  final Map rates;                // variable for the rates as Map datatype

  DetailsPage({required this.rates}); // Constructor for this class to catch the data passed


  @override
  Widget build(BuildContext context) {

  List _currencies = rates.keys.toList(); // List to store the keys of the rates
  List _exchangeRates = rates.values.toList(); // List to store the values of the rates

    return Scaffold(
      body: SafeArea(
        child: ListView.builder(          // List View to display the lists
            itemCount: _currencies.length,
            itemBuilder: (_context,_index){
              
              String _currency = _currencies[_index].toString().toUpperCase();
              String _rate = _exchangeRates[_index].toString();

              return ListTile(                         // List Tile to display each List item
                 title: Text("$_currency : $_rate",    // Displaying the (k:v)  pairs
                        style: TextStyle(
                          color: Colors.white,

                        ),
                 ),
              );
            }
        )
      )
    );
  }


}

