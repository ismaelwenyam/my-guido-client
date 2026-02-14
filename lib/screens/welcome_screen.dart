import 'package:flutter/material.dart';
import 'package:my_guido/screens/register_screen_one.dart';
import 'package:my_guido/screens/sign_in_screen.dart';

class WelcomeScreen extends StatelessWidget {
  static const String welcomeScreenId = '/welcome_screen';
  const WelcomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
            children: [
              Expanded(
                  child: Container(
                    child: Image.asset('images/welcome_img.png',),
                  )
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          minimumSize: Size(0.0, 50.0),
                          primary: Colors.white,
                          side: BorderSide(
                            color: Colors.black,
                            width: 2.0,
                          )
                        ),
                          onPressed: () {
                            Navigator.pushNamed(context, SignInScreen.signInScreenId);
                          },
                          child: Text('LOG IN',
                            style: TextStyle(
                              color: Colors.black
                            ),
                          )
                      ),
                    ),
                    SizedBox(width: 20.0,),
                    Expanded(
                      child: ElevatedButton(
                          onPressed: () {
                            Navigator.pushNamed(context, RegisterScreenOne.registerScreenOneId);
                          },
                          style: ElevatedButton.styleFrom(
                              primary: Colors.black,
                            minimumSize: Size(0.0, 50.0),
                          ),
                          child: Text('REGISTER')
                      ),
                    ),
                  ],
                ),
              )
            ],
          )
      ),
    );
  }
}
