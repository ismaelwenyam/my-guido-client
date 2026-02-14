class PackageResponse {
  late int packageId;
  late String packageTitle;
  late String packageDescription;
  late double packageCost;
  late String cityName;
  late double rate;
  late int ratingCount;

  @override
  String toString() {
    return 'PackageResponse{packageId: $packageId, packageTitle: $packageTitle, packageDescription: $packageDescription, packageCost: $packageCost, cityName: $cityName, rate: $rate, ratingCount: $ratingCount}';
  }
}