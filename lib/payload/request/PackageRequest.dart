class PackageResquest {

  late int cityId;
  late List<int> tags;

  @override
  String toString() {
    return 'PackageResquest{cityId: $cityId, tags: $tags}';
  }

  PackageResquest({required this.cityId, required this.tags});

  Map toJson () {
    return {
      'cityId' : cityId,
      'tags' : tags
    };
  }
}