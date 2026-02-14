import 'dart:convert';

import 'package:http/http.dart' as http;

import 'package:logger/logger.dart';

import '../service/ApplicationService.dart';
import '../utilities/Constants.dart';

var log = Logger();

class BookmarkController {
  static const String addPackageToBookmarkPath = '/add-package-to-bookmark';
  static const String deletePackageFromBookmarkPath = '/delete-package-from-bookmark';
  static const String checkIfPackageIsBookmarked = '/check-if-package-bookmarked';

  Future<bool> addPackageToBookmark (String userToken, int packageId) async {
    log.i('userToken : $userToken');
    log.i('packageId : $packageId');
    log.i(packageId);
    log.i("START - BookmarkController - addPackageToBookmark");
    var url = Uri.parse('${Constants.host}$addPackageToBookmarkPath?packageId=$packageId');
    var response = await http.put(
        url,
        headers: {
          'Content-Type' : 'application/json',
          'X-Auth' : userToken,
        }
    );
    var status = jsonDecode(response.body)['status'];
    log.i('Response body : ${response.body}');
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - addPackageToBookmark");
      return true;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - addPackageToBookmark");
      log.i('Failed to add package to bookmark');
      return false;
    }
  }

  Future<bool> deletePackageFromBookmark (String userToken, int packageId) async {
    log.i("START - BookmarkController - deletePackageFromBookmark");
    var url = Uri.parse('${Constants.host}$deletePackageFromBookmarkPath?packageId=$packageId');
    var response = await http.put(
        url,
        headers: {
          'Content-Type' : 'application/json',
          'X-Auth' : userToken,
        }
    );
    var status = jsonDecode(response.body)['status'];
    log.i('Response body : ${response.body}');
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - deletePackageFromBookmark");
      return true;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - deletePackageFromBookmark");
      log.i('Failed to delete package from bookmark');
      return false;
    }
  }

  Future<bool> checkPackageIsBookmarked (String userToken, int packageId) async {
    log.i("START - BookmarkController - checkPackageIsBookmarked");
    var url = Uri.parse('${Constants.host}$checkIfPackageIsBookmarked?packageId=$packageId');
    var response = await http.get(
        url,
        headers: {
          'Content-Type' : 'application/json',
          'X-Auth' : userToken,
        }
    );
    var status = jsonDecode(response.body)['status'];
    log.i('Response body : ${response.body}');
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - checkPackageIsBookmarked");
      return apiResponse.message;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - BookmarkController - checkPackageIsBookmarked");
      log.i('Failed to check if package is bookmarked');
      return apiResponse.message;
    }
  }
}