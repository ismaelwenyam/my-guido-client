import 'package:http/http.dart';

class CoordinateRequest {

  late String latitude;
  late String longitude;

  @override
  String toString() {
    return 'CoordinateRequest{latitude: $latitude, longitude: $longitude}';
  }

  CoordinateRequest({required this.latitude, required this.longitude});

  Map toJson () => {
    'latitude' : latitude,
    'longitude' : longitude,
  };
}