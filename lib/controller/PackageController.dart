import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/request/PackageRequest.dart';
import 'package:my_guido/service/ApplicationService.dart';
import 'package:my_guido/utilities/Constants.dart';
import 'package:http/http.dart' as http;

import '../payload/request/CreatePackageRequest.dart';
import '../payload/response/CommentResponse.dart';
import '../payload/response/CoordinateResponse.dart';
import '../payload/response/PackageCoordinateResponse.dart';
import '../payload/response/TagResponse.dart';

var log = Logger();

class PackageController extends ChangeNotifier {
  static const String createPackagePath = '/create-package';
  static const String getPackageByUserPath = '/get-package-by-user';
  static const String checkPackageTitle = '/check-package-title';
  static const String getPackageBookmarkedByUserPath = '/get-package-bookmarked-by-user';

  List<PackageCoordinateResponse> packageCoordxRespByUser = [];
  List<CoordinateResponse> coordsResponse = [];
  List<TagResponse> tagsResponse = [];
  List<CommentResponse> commentsResponse = [];

  Future<bool> createPackage(
      String token, CreatePackageRequest createPackageRequest) async {
    log.i("START - createPackage");
    var url = Uri.parse('${Constants.host}$createPackagePath');
    var response =
        await http.post(url, body: jsonEncode(createPackageRequest), headers: {
      'Content-Type': 'application/json',
      'X-Auth': token,
    });
    var status = jsonDecode(response.body)['status'];
    var message = jsonDecode(response.body)['message'];
    log.i('$status -- $message');
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      log.i("END - createPackage");
      return true;
    } else {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      log.i("END - createPackage");
      return false;
    }
  }

  Future<List<PackageCoordinateResponse>> getPackagesByUser(
      String token, PackageResquest packageResquest) async {
    log.i("START - getPackagesByUser");
    log.i('Token: $token, packageRequest : $packageResquest');
    var url = Uri.parse('${Constants.host}$getPackageByUserPath');
    var response = await http.post(
        url,
        body: jsonEncode(packageResquest),
        headers: <String, String>{
          'Content-Type': 'application/json',
          'X-Auth': token
        });
    log.i("Request done - getPackagesByUser");
    var status = jsonDecode(response.body)['status'];
    var message = jsonDecode(response.body)['message'];
    log.i('$status -- $message');
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      var message = jsonDecode(response.body)['message'] as List;
      packageCoordxRespByUser = message
          .map((model) => PackageCoordinateResponse.fromJson(model))
          .toList();
      log.i('$packageCoordxRespByUser');
      log.i("END - getPackagesByUser");
      return packageCoordxRespByUser;
    } else {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      log.i("END - getPackagesByUser");
      throw Exception('Failed to retrieve packages');
    }
  }

  Future<List<PackageCoordinateResponse>> getPackagesBookmarkedByUser(
      String token) async {
    log.i("START - getPackagesByUser");
    log.i('Token: $token');
    var url = Uri.parse('${Constants.host}$getPackageBookmarkedByUserPath');
    var response = await http.get(
        url,
        headers: <String, String>{
          'Content-Type': 'application/json',
          'X-Auth': token
        });
    log.i("Request done - getPackagesByUser");
    var status = jsonDecode(response.body)['status'];
    var message = jsonDecode(response.body)['message'];
    log.i('$status -- $message');
    if (status == 200) {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      var message = jsonDecode(response.body)['message'] as List;
      packageCoordxRespByUser = message
          .map((model) => PackageCoordinateResponse.fromJson(model))
          .toList();
      log.i('$packageCoordxRespByUser');
      log.i("END - getPackagesByUser");
      return packageCoordxRespByUser;
    } else {
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i(
          'Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i('ApiResponse : $apiResponse');
      log.i("END - getPackagesByUser");
      throw Exception('Failed to retrieve bookmarked packages');
    }
  }

  Future<bool> packageTitleExists(String token, String title) async {
    log.i('START - PackageController - packageTitleExists');
    var url =
        Uri.parse('${Constants.host}$checkPackageTitle?packageTitle=$title');
    var response = await http.get(url, headers: <String, String>{
      'Content-Type': 'application/json',
      'X-Auth': token
    });

    var status = jsonDecode(response.body)['status'];
    log.i('Response body : ${response.body}');
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - PackageController - packageTitleExists");
      return apiResponse.message;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - PackageController - packageTitleExists");
      log.i('Failed to check if package is bookmarked');
      return apiResponse.message;
    }
  }
}
