import 'CoordinateRequest.dart';

class PackageCreationRequest {

  late int cityId;
  late String packageTitle;
  late String packageDescription;
  late List<int> tags;
  late String userToken;
  late List<CoordinateRequest> coords;
  late double packageCost;

  PackageCreationRequest();

  @override
  String toString() {
    return 'PackageCreationRequest{cityId: $cityId, packageTitle: $packageTitle, packageDescription: $packageDescription, tags: $tags, userToken: $userToken, coords: $coords, packageCost: $packageCost}';
  }
}