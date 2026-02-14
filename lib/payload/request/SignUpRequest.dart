class SignUpRequest{

  late String email;
  late String username;
  late String password;


  @override
  String toString() {
    return 'SignUpRequest{email: $email, username: $username, password: $password}';
  }

  Map<String,dynamic> toJson () => {
    'email':email,
    'username':username,
    'password':password
  };
}