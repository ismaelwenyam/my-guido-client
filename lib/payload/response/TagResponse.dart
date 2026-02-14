class TagResponse {
  late int tagId;
  late String tagName;

  @override
  String toString() {
    return 'TagResponse{tagId: $tagId, tagName: $tagName}';
  }

  TagResponse.fromJson(dynamic json)
      : tagId = json['tagId'] as int,
        tagName = json['tagName'] as String;
}
