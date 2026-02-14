import 'package:flutter/material.dart';
import 'package:my_guido/screens/register_screen_two.dart';
import 'package:email_validator/email_validator.dart';

class RegisterScreenOne extends StatefulWidget {
  static const String registerScreenOneId = '/register_screen_one';
  const RegisterScreenOne({Key? key}) : super(key: key);

  @override
  State<RegisterScreenOne> createState() => _RegisterScreenOneState();
}

class _RegisterScreenOneState extends State<RegisterScreenOne> {
  var emailFieldBorderColor = Colors.black;
  String email = '';
  String password = '';
  TextEditingController emailTextController = TextEditingController();
  TextEditingController passwordTextController = TextEditingController();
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
                const Text('Register',
                  style: TextStyle(
                    fontSize: 40.0
                  ),
                ),
                const SizedBox(height: 40.0,),
                TextField(
                  controller: emailTextController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: 'Email',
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
                    email = mail;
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
                      borderSide: const BorderSide(color: Colors.black, width: 2.0),
                      borderRadius: BorderRadius.circular(25.0),
                    ),
                  ),
                  onChanged: (pass){
                    password = pass;
                  },
                ),
                const SizedBox(height: 30.0,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    primary: Colors.black,
                    minimumSize: Size(double.infinity, 50.0)
                  ),
                    onPressed: () {
                      if(checkFields()){
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => RegisterScreenTwo(email: email, password: password)
                            )
                        );
                      }
                    },
                    child: Text('NEXT')
                )
              ],
            ),
          )
      ),
    );
  }

  bool checkFields() {
    bool fieldsOk = false;
    if (email.isEmpty && password.isEmpty) {
      setState(
              () {
            emailTextFieldColor = Colors.red;
            passwordTextFieldColor = Colors.red;
          }
      );
    } else if (email.isEmpty) {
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
