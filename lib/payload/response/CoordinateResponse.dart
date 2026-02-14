class CoordinateResponse {
  late int coordinateId;
  late String latitude;
  late String longitude;

  @override
  String toString() {
    return 'CoordinateResponse{coordinateId: $coordinateId, latitude: $latitude, longitude: $longitude}';
  }


  CoordinateResponse.fromJson(dynamic json)
      : coordinateId = json['coordinateId'],
        latitude = json['latitude'],
        longitude = json['longitude'];
}
