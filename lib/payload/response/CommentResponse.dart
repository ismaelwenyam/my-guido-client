class CommentResponse {
  late int commentId;
  late String comment;
  late int commentAuthor;

  @override
  String toString() {
    return 'CommentResponse{commentId: $commentId, comment: $comment, commentAuthor: $commentAuthor}';
  }

  CommentResponse.fromJson(dynamic json)
      : commentId = json['commentId'],
        comment = json['comment'],
        commentAuthor = json['commentAuthor'];
}
