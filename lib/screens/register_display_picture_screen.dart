import 'dart:io';

import 'package:flutter/material.dart';
import 'package:my_guido/screens/sign_in_screen.dart';import '../controller/UserController.dart';


import '../payload/request/SignUpRequest.dart';

class RegisterDisplayPictureScreen extends StatefulWidget {
  final SignUpRequest signUpRequest;
  final String imagePath;
  const RegisterDisplayPictureScreen({Key? key, required this.signUpRequest, required this.imagePath}) : super(key: key);

  @override
  State<RegisterDisplayPictureScreen> createState() => _RegisterDisplayPictureScreenState();
}

class _RegisterDisplayPictureScreenState extends State<RegisterDisplayPictureScreen> {
  String userName = '';
  bool isLoading = false;
  var usernameTextFieldColor = Colors.black;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: Column(
            children: [
              Image.file(
                  File(widget.imagePath)
              ),
              const SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          child: Icon(Icons.cancel,size: 50.0,)
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context){
                              return FractionallySizedBox(
                                heightFactor: 0.2,
                                child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(20.0),
                                          topRight: Radius.circular(20.0)
                                      ),
                                    ),
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        ElevatedButton(
                                            style: ElevatedButton.styleFrom(
                                                primary: Colors.black,
                                                minimumSize: Size(double.infinity, 50.0)
                                            ),
                                            onPressed: () async {
                                                setState (
                                                        () {
                                                      isLoading = true;
                                                    }
                                                );
                                                File image = File(widget.imagePath);
                                                var signUpOk = await UserController().signUpUser(widget.signUpRequest, image);
                                                if(signUpOk){
                                                  Navigator.pushNamed(context, SignInScreen.signInScreenId);
                                                }
                                                setState (
                                                        () {
                                                      isLoading = false;
                                                    }
                                                );
                                            },
                                            child: isLoading ?  CircularProgressIndicator(color: Colors.white,) : Text('SIGN UP')
                                        )
                                      ],
                                    )
                                ),
                              );
                            }
                        );
                      },
                      child: Container(
                        height: 50.0,
                        width: 50.0,
                        margin: EdgeInsets.all(4.0),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12.0),
                              color: Colors.green
                          ),
                          child: const Center(
                              child: Text('SIGN UP',style: TextStyle(
                                fontSize: 12.0,
                                color: Colors.white
                              ),
                              )
                          )
                      ),
                    )
                  ],
                ),
              )
            ],
          )
      ),
    );
  }

}
