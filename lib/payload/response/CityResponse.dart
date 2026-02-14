class CityResponse {
  late int cityId;
  late String cityName;
  late String countryName;
  late String countryCode;

  @override
  String toString() {
    return 'CityResponse{cityId: $cityId, cityName: $cityName, countryName: $countryName, countryCode: $countryCode}';
  }

  CityResponse.fromJson (dynamic json)
  : cityId = json['cityId'] as int,
  cityName = json['cityName'] as String,
  countryName = json['countryName'] as String,
  countryCode = json['countryCode'] as String;
}