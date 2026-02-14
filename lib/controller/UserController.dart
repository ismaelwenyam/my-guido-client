import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/request/SignInRequest.dart';
import 'package:my_guido/payload/request/SignUpRequest.dart';
import 'package:http/http.dart' as http;
import 'package:my_guido/payload/response/ApiResponse.dart';
import 'package:my_guido/utilities/Constants.dart';
import 'package:async/async.dart';

var log = Logger();
class UserController {
  static String userToken = '';

  Future<bool> signUpUser(SignUpRequest signUpRequest, File file) async {
    var stream =
    http.ByteStream(Stream.castFrom(file.openRead()));
    var length = await file.length();
    log.i('File length : $length');
    var multipartFile = http.MultipartFile("file",stream, length, filename: file.path);
    log.i('File path : ${file.path}');
    var url = Uri.parse('http://192.168.1.222:8080/public/signup');
    var request = http.MultipartRequest('POST', url)
      ..fields['email'] = signUpRequest.email
      ..fields['username'] = signUpRequest.username
      ..fields['password'] = signUpRequest.password;
      //..files.add(await http.MultipartFile.fromPath('media', 'images/bar_tag.png'));
    request.files.add(multipartFile);
    var response = await request.send();
    if (response.statusCode == 200) {
      log.i('Uploaded!');
      return true;
    }else{
      log.d('Something went wrong');
      var responsed = await http.Response.fromStream(response);
      var responseData = jsonDecode(responsed.body);
      log.d(responseData);
      return false;
    }
  }

  Future<String> signInUser (SignInRequest signInRequest) async {
    var url = Uri.parse('http://192.168.1.222:8080/public/signin');
    var response = await http.post(
      url,
      body: jsonEncode(signInRequest),
      headers: <String,String>{
        'Content-Type': 'application/json; charset=UTF-8',
      }
    );
    Map<String, dynamic> apiResponseMap = jsonDecode(response.body);
    var apiResponse = ApiResponse.fromJson(apiResponseMap);
    userToken = apiResponse.message['token'];
    if(kDebugMode){
      log.i('User token :  $userToken');
    }
    if (apiResponse.status == 200) {
      return userToken;
    } else {
      throw Exception('Failed to sign in user');
    }
  }
}
