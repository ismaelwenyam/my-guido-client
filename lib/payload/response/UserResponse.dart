class UserResponse {
  late String userName;
  late List<String> authorities;
  late String token;

  @override
  String toString() {
    return 'UserResponse{userName: $userName, authorities: $authorities, token: $token}';
  }

  UserResponse.fromJson(dynamic json)
      : userName = json['message']['username'] as String,
        authorities = json['messgae']['authorities'] as List<String>,
        token = json['message']['token'] as String;
}
