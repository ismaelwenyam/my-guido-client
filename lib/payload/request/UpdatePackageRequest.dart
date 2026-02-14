import 'UpdateTagRequest.dart';

class UpdatePackageRequest {
  late int packageId;
  late String packageTitle;
  late String packageDescription;
  late double packageCost;
  late bool tagsChanged;
  late Set<UpdateTagRequest> tags;

  @override
  String toString() {
    return 'UpdatePackageRequest{packageId: $packageId, packageTitle: $packageTitle, packageDescription: $packageDescription, packageCost: $packageCost, tagsChanged: $tagsChanged, tags: $tags}';
  }
}