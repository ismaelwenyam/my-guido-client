import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:my_guido/controller/UserController.dart';
import 'package:my_guido/payload/request/SignUpRequest.dart';
import 'package:my_guido/screens/package_screen.dart';
import 'package:my_guido/screens/package_navigation_screen.dart';
import 'package:my_guido/screens/register_camera_screen.dart';
import 'package:my_guido/screens/sign_in_screen.dart';

class RegisterScreenTwo extends StatefulWidget {
  static const registerScreenTwoId = '/register_screen_two';
  RegisterScreenTwo({Key? key, required this.email, required this.password}) : super(key: key);
  final String email;
  final String password;

  @override
  State<RegisterScreenTwo> createState() => _RegisterScreenTwoState();
}

class _RegisterScreenTwoState extends State<RegisterScreenTwo> {
  String userName = '';
  bool isLoading = false;
  var usernameTextFieldColor = Colors.black;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20.0,),
                GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.arrow_back_ios)
                ),
                const SizedBox(height: 30.0,),
                const Text('Register',
                  style: TextStyle(
                      fontSize: 40.0
                  ),
                ),
                const SizedBox(height: 40.0,),
                TextField(
                  decoration: InputDecoration(
                    hintText: 'Username',
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: usernameTextFieldColor)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Colors.black, width: 2.0),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                  onChanged: (username) {
                    userName = username;
                  },
                ),
                const SizedBox(height: 30.0,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.black,
                        minimumSize: Size(double.infinity, 50.0)
                    ),
                    onPressed: () async {
                      if(checkFields()){
                        final cameras = await availableCameras();
                        SignUpRequest signUpRequest = SignUpRequest();
                        signUpRequest.email = widget.email;
                        signUpRequest.password = widget.password;
                        signUpRequest.username = userName;
                        Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => RegisterCameraScreen(cameras: cameras, signUpRequest: signUpRequest))
                          );
                      }
                    },
                    child: isLoading ?  CircularProgressIndicator(color: Colors.white,) : Text('SIGN UP')
                )
              ],
            ),
          )
      ),
    );
  }

  bool checkFields() {
    bool fieldsOk = false;
    if (userName.isEmpty) {
      setState(
              () {
                usernameTextFieldColor = Colors.red;
          }
      );
    } else {
      fieldsOk = true;
    }
    return fieldsOk;
  }
}
