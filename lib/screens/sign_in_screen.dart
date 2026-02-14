import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/CityController.dart';
import 'package:my_guido/controller/UserController.dart';
import 'package:my_guido/payload/request/SignInRequest.dart';
import 'package:my_guido/screens/city_filter_screen.dart';
import 'package:my_guido/screens/country_filter_screen.dart';
import 'package:my_guido/screens/package_screen.dart';
import 'package:my_guido/screens/tag_filter_screen.dart';

import '../service/ApplicationService.dart';
import '../utilities/Constants.dart';

var log = Logger();
class SignInScreen extends StatefulWidget {
  static const signInScreenId = 'sign_screen_id';
  const SignInScreen({Key? key}) : super(key: key);

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  String emailOrUsername = '';
  String password = '';
  TextEditingController emailTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
  bool isLoading = false;
  var emailTextFieldColor = Colors.black;
  var passwordTextFieldColor = Colors.black;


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
                const Text('Sign In',
                  style: TextStyle(
                      fontSize: 40.0
                  ),
                ),
                const SizedBox(height: 40.0,),
                TextField(
                  controller: emailTextController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'Email or username',
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: emailTextFieldColor)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.black, width: 2.0),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                  onChanged: (mail) {
                    emailOrUsername = mail;
                  },
                ),
                const SizedBox(height: 20.0,),
                TextField(
                  controller: passwordTextController,
                  decoration: InputDecoration(
                    hintText: 'Password',
                    enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide(color: passwordTextFieldColor)
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(
                          color: Colors.black, width: 2.0),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                  onChanged: (pass) {
                    password = pass;
                  },
                ),
                const SizedBox(height: 30.0,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.black,
                        minimumSize: Size(double.infinity, 50.0)
                    ),
                    onPressed: () async {
                      if (checkFields()) {
                        setState(
                                () {
                              isLoading = true;
                            }
                        );
                        SignInRequest signInRequest = SignInRequest();
                        signInRequest.usernameOrEmail = emailOrUsername;
                        signInRequest.password = password;
                        String userToken = await UserController().signInUser(
                            signInRequest);
                        Position position = await ApplicationService.determinePosition();
                        log.i('Position = $position');
                        List<Placemark> placemarkers = await placemarkFromCoordinates(position.latitude, position.longitude,localeIdentifier: 'en_US');
                        Placemark place = placemarkers[0];
                        log.i('Place = $place');
                        int cityId = await CityController().getCityByName(place.locality.toString(), userToken);
                        if (userToken != '') {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => TagFilterScreen(userToken: userToken, cityId: cityId)
                              )
                          );
                        }
                        setState(
                                () {
                              isLoading = false;
                            }
                        );
                      }
                    },
                    child: isLoading ? CircularProgressIndicator(
                      color: Colors.white,) : Text('SIGN IN')
                )
              ],
            ),
          )
      ),
    );
  }

  bool checkFields() {
    bool fieldsOk = false;
    if (emailOrUsername.isEmpty && password.isEmpty) {
      setState(
              () {
            emailTextFieldColor = Colors.red;
            passwordTextFieldColor = Colors.red;
          }
      );
    } else if (emailOrUsername.isEmpty) {
      setState(
              () {
            emailTextFieldColor = Colors.red;
          }
      );
    } else if (password.isEmpty) {
      setState(
              () {
            passwordTextFieldColor = Colors.red;
          }
      );
    } else {
      fieldsOk = true;
    }
    return fieldsOk;
  }

}