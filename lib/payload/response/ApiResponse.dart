class ApiResponse {
  late String timeStamp;
  late int status;
  late String error;
  dynamic message;
  late String path;

  ApiResponse(this.timeStamp,
      this.status,
      this.error,
      this.message,
      this.path);

  @override
  String toString() {
    return 'ApiResponse{timeStamp: $timeStamp, status: $status, error: $error, message: $message, path: $path}';
  }

  ApiResponse.fromJson(Map<String, dynamic> json)
      : timeStamp = json['timeStamp'],
        status = json['status'],
        error = json['error'],
        message = json['message'],
        path = json['path'];
}
