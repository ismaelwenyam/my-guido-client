import 'dart:convert';

import 'package:logger/logger.dart';
import 'package:my_guido/utilities/Constants.dart';
import 'package:http/http.dart' as http;

import '../payload/response/TagResponse.dart';
import '../service/ApplicationService.dart';

class TagController {
  static const String getActiveTagsPath = '/get-active-tags';
  late List<TagResponse> tagsResponse;
  var log = Logger();

  Future<List<TagResponse>> getActiveTags (String token) async {
    log.i("START - getActiveTags");
    var url = Uri.parse('${Constants.host}$getActiveTagsPath');
    var response = await http.get(
        url,
      headers: <String,String> {
          'Content-Type' : 'application/json',
          'X-Auth' : token
      }
    );
    var status = jsonDecode(response.body)['status'];
    var message = jsonDecode(response.body)['message'];
    log.i('STATUS : $status --- Message : $message --- ResponseBody : ${response.body}');
    if(status == 200){
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');      log.i('ApiResponse : $apiResponse');
      var message = jsonDecode(response.body)['message'] as List;
      tagsResponse = message.map((model) => TagResponse.fromJson(model)).toList();
      log.i(tagsResponse);
      log.i("END - getActiveTags");
      return tagsResponse;
    }else{
      var apiResponse = ApplicationService.getApiResponse(response);
      log.i('Response status code :  ${apiResponse.status} - Response path : ${apiResponse.path} - Response message : ${apiResponse.message}');      log.i('ApiResponse : $apiResponse');
      log.i("END - getActiveTags");
      throw Exception('Failed to retrieve tags');
    }
  }
}