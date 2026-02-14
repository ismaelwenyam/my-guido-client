import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_guido/controller/PackageController.dart';
import 'package:my_guido/payload/request/CreatePackageRequest.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';

import 'create_package_description_screen.dart';

class CreatePackageTitleScreen extends StatefulWidget {
  static const String createPackageTitleScreenId = '/create_package_title_screen';
  final PackageCreationRequest packageCreationRequest;
  const CreatePackageTitleScreen({Key? key, required this.packageCreationRequest}) : super(key: key);

  @override
  State<CreatePackageTitleScreen> createState() => _CreatePackageTitleScreenState();
}

class _CreatePackageTitleScreenState extends State<CreatePackageTitleScreen> {
  var titleTextFieldController = TextEditingController();
  String title = '';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12.0),
              child: Text('Enter a title',
                style: GoogleFonts.actor(
                    fontSize: 30.0
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.all(20.0),
              child: TextField(
                controller: titleTextFieldController,
                decoration: InputDecoration(
                  hintText: 'Title',
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide(color: Colors.black)
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: const BorderSide(
                        color: Colors.black, width: 2.0),
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                ),
                onChanged: (input) {
                  setState(
                      () {
                        title = input;
                      }
                  );
                },
              ),
            ),
            Visibility(
              visible: title != '' ? true : false,
              child: GestureDetector(
                onTap: () async {
                  bool titleExists = await PackageController().packageTitleExists(widget.packageCreationRequest.userToken,title);
                  if(titleExists){
                    showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Title already exists"),
                          actions: [
                            Center(
                              child: ElevatedButton(
                                  onPressed: (){
                                    Navigator.pop(context);
                                  },
                                  child: const Text('Ok')
                              ),
                            )
                          ],
                        )
                    );
                    titleTextFieldController.clear();
                  }else{
                    widget.packageCreationRequest.packageTitle = title;
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CreatePackageDescriptionScreen(packageCreationRequest: widget.packageCreationRequest))
                    );
                  }
                },
                child: Container(
                  height: 60.0,
                  width: 300.0,
                  margin: const EdgeInsets.all(12.0),
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(40.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 1.0,
                        spreadRadius: 0.0,
                        offset: Offset(2.0, 2.0), // shadow direction: bottom right
                      )
                    ],
                  ),
                  child: Center(
                      child: Text('Continue',
                        style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 20
                        ),
                      )
                  ),

                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
