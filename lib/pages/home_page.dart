import 'dart:convert';

import 'package:coincap/pages/details_page.dart';
import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

class HomePage extends StatefulWidget {

  @override
  State<StatefulWidget> createState() {
    return _HomePageState();
  }

}

class _HomePageState extends State<HomePage> {

  double? _deviceHeight, _deviceWidth; // variables for device's heights and width

  HTTPService? _http; // obj/reference to the HTTPService class

  String? _selectedCoin = "bitcoin";  // variable of the coin

  @override
  void initState() {
    super.initState();

    _http = GetIt.instance.get<HTTPService>(); // getting the instance from HTTPService

  }

  @override
  Widget build(BuildContext context) {

    _deviceHeight = MediaQuery.of(context).size.height; // assigning device's height
    _deviceWidth = MediaQuery.of(context).size.width; // assigning device's width

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly, // decorations for the Column
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,
          
            children: [
              _selectedCoinDropdown(),
              _dataWidgets()
            ]
          ),
        ),
      ),
    );
  }

  Widget _selectedCoinDropdown() {

    List<String> _coins = ["bitcoin","ethereum","tether","cardano","ripple","doge","tron"]; // List of type string called _coins

    List<DropdownMenuItem<String>> _items = _coins            // List of Menu Items of type string called _items
        .map((e) => DropdownMenuItem(value: e, child: Text(e, // mapping each element "e" of the _coins list to MenuItem widget with "e" as value and Text(e) as child pairs.... kinda like (k:v) pairs
                    style: TextStyle(fontWeight: FontWeight.w600, fontSize: 40,color: Colors.white),
                  )
                )
        )
        .toList();// converting every MenuItems to ListS

    return DropdownButton(

      value: _selectedCoin,   // value of the _coins list that is SHOWN IN THE UI
      items: _items,         // items from the _items list
      onChanged: (_value) {
        setState(() {                // this updates the value of the variable
           _selectedCoin = _value;
        });
      },


      dropdownColor: Colors.teal[400],  // decorations for the dropdown
      iconSize: 30,
      icon: Icon(Icons.arrow_drop_down, color: Colors.white,),  // down icon

      underline: Container(),  // this means not underlined

    );
  }



  Widget _dataWidgets(){

    return FutureBuilder(               // FutureBuilder is used to handle the response "get()" from the http service of datatype "Future"
      future: _http!.get("/coins/${_selectedCoin}/"),    // assigning the url path of "Future" datatype to the future: parameter using "get()" function
      builder:(BuildContext _context,AsyncSnapshot _snapshot){  //snapshot contains all the status and value of the response
        if(_snapshot.hasData){
           Map _data = jsonDecode(_snapshot.data.toString());  // storing the values from snapshot as string into the "Map" _data

           num _inrPrice = _data["market_data"]["current_price"]["inr"]; // assigning the  "market_data":{ -> "current_price":{ -> "inr" :     
           num _usdPrice = _data["market_data"]["current_price"]["usd"]; // assigning the  "market_data":{ -> "current_price":{ -> "usd" :     

           num _change24h = _data["market_data"]["price_change_percentage_24h"];

           Map _exchangeRates = _data["market_data"]["current_price"];    // variable for the exchange rate values
            
           //print(_exchangeRates);

           return Column(

            mainAxisAlignment: MainAxisAlignment.spaceBetween,  // decorations for the Column
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.center,

             children: [
              GestureDetector(
                onDoubleTap: (){
                  Navigator.push(context, MaterialPageRoute(builder: (BuildContext _context){   // this pushes the given route to the Navigator
                    return DetailsPage(rates: _exchangeRates,);  // calling the DetailsPage class with constructor  
                  }));
                },

                child: _coinImage(_data["image"]["large"])
              ),
              _currentPriceWidget(_inrPrice,"inr"),
              _currentPriceWidget(_usdPrice,"usd"),
              _percentChange(_change24h),
              _descriptionCard(_data["description"]["en"]),
             ],
           );  
         }
        else{
          return Center(
             child: CircularProgressIndicator(),
          );
        }
      } 
    );
  }

  Widget _currentPriceWidget(num _rate,String _type){ 
    if (_type == "inr"){  
      return Text(
        "₹ ${_rate.toStringAsFixed(2)}",      // returns upto 2 decimal values as string
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.w200
        ),
      );
    }
    else{
      return Text(
        "\$ ${_rate.toStringAsFixed(2)}",      // returns upto 2 decimal values as string
        style: TextStyle(
          color: Colors.white,
          fontSize: 30,
          fontWeight: FontWeight.w200
        ),
      );
    }
  }

  Widget _percentChange(num _change){
    return Text("${_change.toString()} %",
      style: TextStyle(
        color: Colors.white70,
        fontWeight: FontWeight.w200,
        fontSize: 16
      ),
    );
  }

  Widget _coinImage(String _imgURL){
    return Container(
      padding: EdgeInsets.all(4),

      height: _deviceHeight! * 0.15,
      width: _deviceWidth! * 0.15,

      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(_imgURL)   // Network image is used to load the image from the website/url
        )
      ),
    );
  }

  Widget _descriptionCard(String _description){
    return Container(
      height: _deviceHeight! * 0.45, //decoration for the container
      width: _deviceWidth! * 0.90,
      margin: EdgeInsets.symmetric(vertical: _deviceHeight! * 0.05),
      padding: EdgeInsets.symmetric(vertical: _deviceHeight! * 0.01,horizontal: _deviceHeight! * 0.01),
      
      child: Text(_description, 
          style: TextStyle(
            color: Colors.white,
          ),
          textAlign: TextAlign.justify,
          
      ),
      
    );
  }

}
