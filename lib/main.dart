import 'dart:convert';

import 'package:coincap/models/app_config.dart';
import 'package:coincap/pages/home_page.dart';
import 'package:coincap/services/http_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();// This ensures that everything in the application is good to go before starting the application
  await loadConfig();
  registerHTTPService();  // calling the function
  runApp(const MyApp());
}

Future<void> loadConfig() async{  // asynchronous function to load the data from api
  try {
    
    String _configContent = await rootBundle.loadString("/config/main.json"); // Loads the content of the JSON file from the assets folder as a string.
    Map _configData = jsonDecode(_configContent);  // Converts the JSON string into a Dart Map (key-value pairs).


    //print("Config Loaded: $_configData");

    GetIt.instance.registerSingleton<AppConfig>(  //Registers that instance as a singleton.This means: anywhere in your app, you can now access the same AppConfig instance

      AppConfig(
        COIN_API_BASE_URL: _configData["COIN_API_BASE_URL"]
      )
    );

  } catch (e) {
    print("Error loading config: $e");
  }
}

void registerHTTPService(){                 
  GetIt.instance.registerSingleton<HTTPService>(   // registering the HTTPService instance
    HTTPService()            
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CoinCap',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.teal,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  HomePage()
    );
  }
}

