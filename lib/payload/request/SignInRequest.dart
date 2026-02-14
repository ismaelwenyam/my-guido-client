class SignInRequest {

  late String usernameOrEmail;
  late String password;


  @override
  String toString() {
    return 'SignInRequest{usernameOrEmail: $usernameOrEmail, password: $password}';
  }

  Map<String,dynamic> toJson () => {
    'usernameOrEmail':usernameOrEmail,
    'password':password
  };
}