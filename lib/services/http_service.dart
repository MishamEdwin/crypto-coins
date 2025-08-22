import 'package:dio/dio.dart';   //networking package
import '../models/app_config.dart';
import 'package:get_it/get_it.dart'; // Simple Direct Service Locator


class HTTPService{
  final Dio dio = Dio(); //obj to the Dio package

  AppConfig? _appConfig; // obj to the AppConfig class
  String? _baseurl;  // variable

  HTTPService(){  // constructor
      _appConfig = GetIt.instance.get<AppConfig>(); // reference to the singleton that we had registered in the main.dart 

      _baseurl=_appConfig!.COIN_API_BASE_URL; // accessing the variable from AppConfig(), also doing null check

      print(_baseurl);
  }

  Future<Response?> get(String _path) async{ // "?" is used because we may get a response or may not
    try{
        String _url = "$_baseurl$_path";
        Response? _response = await dio.get(_url); // dio returns Future<Response>, there's also .push,.put,.delete, etc,.
        return _response;

    }catch(e){
      print("HTTP Service: Unable to perform the request");
      print(e);
    }

  }


}