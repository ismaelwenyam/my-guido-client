class CountryResponse {
  late int countryId;
  late String countryName;
  late String countryCode;

  CountryResponse(this.countryId, this.countryName, this.countryCode);

  @override
  String toString() {
    return 'CountryResponse{countryId: $countryId, countryName: $countryName, countryCode: $countryCode}';
  }

  CountryResponse.fromJson(dynamic json)
      : countryId = json['countryId'] as int,
        countryName = json['countryName'] as String,
        countryCode = json['countryCode'] as String;
}
