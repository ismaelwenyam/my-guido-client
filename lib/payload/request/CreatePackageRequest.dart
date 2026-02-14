import 'CoordinateRequest.dart';

class CreatePackageRequest {

  late int cityId;
  late double packageCost;
  late String packageTitle;
  late String packageDescription;
  late List<int> tags;
  late List<CoordinateRequest> coordinates;

  @override
  String toString() {
    return 'CreatePackageRequest{cityId: $cityId, packageCost: $packageCost, packageTitle: $packageTitle, packageDescription: $packageDescription, tags: $tags, coordinates: $coordinates}';
  }

  CreatePackageRequest(this.cityId, this.packageCost, this.packageTitle,
      this.packageDescription, this.tags, this.coordinates);

  Map toJson () {
    List<Map>? coordsRequest = this.coordinates != null ? this.coordinates.map((coord) => coord.toJson()).toList() : null;
    return {
      'cityId' : cityId,
      'packageCost' : packageCost,
      'packageTitle' : packageTitle,
     'packageDescription' : packageDescription,
      'tags' : tags,
      'coordinates'   : coordinates
    };
  }
}