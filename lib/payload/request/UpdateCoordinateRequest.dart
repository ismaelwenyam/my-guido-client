class UpdateCoordinateRequest {
  late int coordinateId;
  late bool delete;
  late bool update;
  late bool newCoordinate;
  late String latitude;
  late String longitude;

  @override
  String toString() {
    return 'UpdateCoordinateRequest{coordinateId: $coordinateId, delete: $delete, update: $update, newCoordinate: $newCoordinate, latitude: $latitude, longitude: $longitude}';
  }
}