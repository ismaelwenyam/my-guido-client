import 'package:my_guido/payload/response/CommentResponse.dart';
import 'package:my_guido/payload/response/CoordinateResponse.dart';

import 'TagResponse.dart';

class PackageCoordinateResponse {
  late int packageId;
  late String packageTitle;
  late String packageDescription;
  late double rating;
  late int ratingCount;
  late double packageCost;
  late String cityName;
  late List<CoordinateResponse> coordinates;
  late List<TagResponse> tags;
  late List<CommentResponse> comments;

  PackageCoordinateResponse(
      this.packageId,
      this.packageTitle,
      this.packageDescription,
      this.rating,
      this.ratingCount,
      this.packageCost,
      this.cityName,
      this.coordinates,
      this.tags,
      this.comments);


  @override
  String toString() {
    return 'PackageCoordinateResponse{packageId: $packageId, packageTitle: $packageTitle, packageDescription: $packageDescription, rating: $rating, ratingCount: $ratingCount, packageCost: $packageCost, cityName: $cityName, coordinates: $coordinates, tags: $tags, comments: $comments}';
  }

  factory PackageCoordinateResponse.fromJson(dynamic json) {
    var jsonTCoordx = json['coordinates'] as List;
    List<CoordinateResponse> coordxResponse =
        jsonTCoordx.map((c) => CoordinateResponse.fromJson(c)).toList();

    var jsonTTags = json['tags'] as List;
    List<TagResponse> tagsResponse =
        jsonTTags.map((t) => TagResponse.fromJson(t)).toList();

    var jsonTComments = json['comments'] as List;
    List<CommentResponse> commentsResponse =
        jsonTComments.map((cms) => CommentResponse.fromJson(cms)).toList();

    return PackageCoordinateResponse(
        json['packageId'] as int,
        json['packageTitle'] as String,
        json['packageDescription'] as String,
        json['rating'] as double,
        json['ratingCount'] as int,
        json['packageCost'] as double,
        json['cityName'] as String,
        coordxResponse,
        tagsResponse,
        commentsResponse);
  }
}
