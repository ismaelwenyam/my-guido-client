import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../payload/request/PackageCreationRequest.dart';
import 'create_package_coordinate_screen.dart';

class CreatePackageDescriptionScreen extends StatefulWidget {
  static const String createPackageDescriptionScreenId = '/create_package_description_screen';
  final PackageCreationRequest packageCreationRequest;
  const CreatePackageDescriptionScreen({Key? key, required this.packageCreationRequest}) : super(key: key);

  @override
  State<CreatePackageDescriptionScreen> createState() => _CreatePackageDescriptionScreenState();
}

class _CreatePackageDescriptionScreenState extends State<CreatePackageDescriptionScreen> {
  var descriptionTextFieldController = TextEditingController();
  var description = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12.0),
              child: Text('Enter a description',
                style: GoogleFonts.pacifico(
                    fontSize: 30.0
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.all(20.0),
              child: TextField(
                controller: descriptionTextFieldController,
                decoration: InputDecoration(
                  hintText: 'Description',
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: const BorderSide(color: Colors.black)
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
                            description = input;
                      }
                  );
                },
              ),
            ),
            Visibility(
              visible: description != '' ? true : false,
              child: GestureDetector(
                onTap: () {
                  widget.packageCreationRequest.packageDescription = description;
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => CreatePackageCoordinateScreen(packageCreationRequest: widget.packageCreationRequest))
                  );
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
