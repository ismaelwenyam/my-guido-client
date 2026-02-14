class CommentRequest {

  late String comment;
  late int refersTo;
  late int packageId;

  @override
  String toString() {
    return 'CommentRequest{comment: $comment, refersTo: $refersTo, packageId: $packageId}';
  }
}