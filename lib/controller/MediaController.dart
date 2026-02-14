import 'dart:convert';

import 'package:logger/logger.dart';

import 'package:http/http.dart' as http;

import '../service/ApplicationService.dart';
import '../utilities/Constants.dart';

var log = Logger();

class MediaController {
  static const String getMyProfileImagePath = '/get-my-profile-image';
  static const String saveMediaFilesPath = '/save-media-files';
  static const String getCoordinateImagePath = '/get-coordinate-image';

  Future<String> getProfileImage (String userToken) async {
    log.i("START - MediaController - getProfileImage");
    var url = Uri.parse('${Constants.host}$getMyProfileImagePath');
    var response = await http.get(
        url,
        headers: {
          'Content-Type' : 'application/json',
          'X-Auth' : userToken,
        }
    );
    var status = jsonDecode(response.body)['status'];
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      String uri = apiResponse.message['httpRequest']['uri'];
      log.i("END - MediaController - getProfileImage");
      return uri;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - MediaController - getProfileImage");
      log.i('Failed to retrieve image uri');
      throw Exception('Failed to retrieve image uri');
    }

  }

  Future<String> getCoordinateImage (String userToken, String latLong) async {
    log.i("START - MediaController - getCoordinateImage");
    var url = Uri.parse('${Constants.host}$getCoordinateImagePath?fileName=$latLong');
    var response = await http.get(
        url,
        headers: {
          'Content-Type' : 'application/json',
          'X-Auth' : userToken,
        }
    );
    log.i(jsonDecode(response.body));
    var status = jsonDecode(response.body)['status'];
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      String uri = apiResponse.message['httpRequest']['uri'];
      log.i("END - MediaController - getCoordinateImage");
      return uri;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');
      log.i("END - MediaController - getCoordinateImage");
      log.i('Failed to retrieve image uri');
      throw Exception('Failed to retrieve image uri');
    }

  }

  Future<void> saveMediaFiles (List<http.MultipartFile> files, String userToken) async {
    log.i("START - MediaController - saveMediaFiles");
    var url = Uri.parse('${Constants.host}$saveMediaFilesPath');
    var request = http.MultipartRequest('POST', url);
    request.headers.addAll({'X-Auth' : userToken});
    request.files.addAll(files);
    var response = await request.send();
    if (response.statusCode == 200) {
      log.i('Files uploaded!');
    }else{
      log.d('Something went wrong in uploading files');
      var responsed = await http.Response.fromStream(response);
      var responseData = jsonDecode(responsed.body);
      log.d(responseData);
    }
    log.i("END - MediaController - saveMediaFiles");
  }


}