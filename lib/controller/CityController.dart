import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';
import 'package:my_guido/payload/response/CityResponse.dart';
import 'package:my_guido/service/ApplicationService.dart';
import 'package:my_guido/utilities/Constants.dart';

class CityController extends ChangeNotifier {
  late List<CityResponse> citiesResponse;

  var log = Logger();
  static const addCityPath = '/add-city';
  static const getCitiesPath = '/get-cities';
  static const getCitiesByCountryPath = '/get-cities-by-country-code';
  static const getCityByNamePath = '/get-city-by-name';

  Future<bool> addCity(String cityName, int countryId, String token) async {
    log.i("START - addCity");
    var url = Uri.parse('${Constants.host}$addCityPath?cityName=$cityName&countryId=$countryId');
    var response = await http.post(
      url,
      headers: <String, String>{
        'X-Auth': token,
      },
    );
    var status = jsonDecode(response.body)['status'];
    var code = jsonDecode(response.body)['code'];
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - addCity");
      return true;
    } else {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - addCity");
      return false;
    }
  }

  Future<bool> getCities(String token) async {
    log.i("START - getCities");
    var url = Uri.parse('${Constants.host}$getCitiesPath');
    var response = await http.get(
        url,
      headers: <String, String> {
          'X-Auth' : token
      }
    );
    var status = jsonDecode(response.body)['status'];
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      var message = jsonDecode(response.body)['message'] as List;
      citiesResponse = message.map((model) => CityResponse.fromJson(model)).toList();
      notifyListeners();
      log.i('END - getCities');
      return true;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('END - getCities');
      return false;
    }
  }

  Future<List<CityResponse>> getCitiesByCountryCode(String countryCode, String token) async {
    log.i('START - getCitiesByCountryCode');
    var url = Uri.parse('${Constants.host}$getCitiesByCountryPath?countryCode=$countryCode');
    var response = await http.get(
        url,
      headers: <String, String> {
          'Content-Type' : 'application/json',
          'X-Auth' : token,
      }
    );
    var status = jsonDecode(response.body)['status'];
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      var message = jsonDecode(response.body)['message'] as List;
      citiesResponse = message.map((model) => CityResponse.fromJson(model)).toList();
      log.i(citiesResponse);
      log.i('END - getCitiesByCountryCode');
      return citiesResponse;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('END - getCitiesByCountry');
      throw Exception('Failed to retrieve cities');
    }
  }

  Future<int> getCityByName(String cityName, String token) async {
    log.i('START - getCityByName');
    var url = Uri.parse('${Constants.host}$getCityByNamePath?cityName=$cityName');
    var response = await http.get(
        url,
        headers: <String, String> {
          'Content-Type' : 'application/json',
          'X-Auth' : token,
        }
    );

    var status = jsonDecode(response.body)['status'];
    log.i(status);
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      int cityId = apiResponse.message['cityId'] as int;
      log.i('END - getCityByName');
      return cityId;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('END - getCityByName');
      throw Exception('Failed to retrieve cities');
    }
  }
}
