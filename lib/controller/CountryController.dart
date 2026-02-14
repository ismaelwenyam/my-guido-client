import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/response/CountryResponse.dart';
import 'package:my_guido/service/ApplicationService.dart';
import 'package:my_guido/utilities/Constants.dart';
import 'package:http/http.dart' as http;

class CountryController extends ChangeNotifier {
  late List<CountryResponse> countriesResponse;

  var log = Logger();
  static const String addCountryPath = '/add-country';
  static const String getAllCountriesPath = '/get-countries';
  Future<bool> addCountry(
      String countryName, String countryCode, String token) async {
    log.i("START - addCountry");
    var url = Uri.parse('${Constants.host}$addCountryPath?countryName=$countryName&countryCode=$countryCode');
    var response = await http.post(
      url,
      headers: <String, String>{
        'X-Auth': token,
      },
    );
    var status = jsonDecode(response.body)['status'];
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');      log.i('ApiResponse : $apiResponse');
      log.i("END - addCountry");
      return true;
    } else {
      var message = jsonDecode(response.body)['message'] as String;
      log.i("Response message : $message");
      log.i("END - addCountry");
      return false;
    }
  }

  Future<List<CountryResponse>> getAllCountries(String token) async {
    log.i("START - getAllCountries");
    var url = Uri.parse('${Constants.host}$getAllCountriesPath');
    var response = await http.get(
      url,
      headers: <String, String>{
        'X-Auth': token,
      },
    );
    var status = jsonDecode(response.body)['status'];
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      var message = jsonDecode(response.body)['message'] as List;
      countriesResponse = message.map((model) => CountryResponse.fromJson(model)).toList();
      notifyListeners();
        log.i(countriesResponse);
      log.i("END - getAllCountries");
      return countriesResponse;
    } else {
      var message = jsonDecode(response.body)['message'] as String;
      log.i("Response message : $message");
      log.i("END - getAllCountries");
      throw Exception('Failed to retrieve countries');
    }
  }
}
