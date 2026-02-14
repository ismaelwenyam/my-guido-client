import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';
import 'package:my_guido/screens/create_package_recap_screen.dart';
import 'package:http/http.dart' as http;

var log = Logger();
class CreatePackageCostScreen extends StatefulWidget {
  static const String createPackageScreenId = '/create_package_cost_screen';
  final PackageCreationRequest packageCreationRequest;
  final List<http.MultipartFile> files;
  const CreatePackageCostScreen({Key? key, required this.packageCreationRequest, required this.files}) : super(key: key);

  @override
  State<CreatePackageCostScreen> createState() => _CreatePackageCostScreenState();
}

class _CreatePackageCostScreenState extends State<CreatePackageCostScreen> {
  String dropdownValue = '9.99';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              Text('How much does your package worth ?',style: GoogleFonts.actor(
                fontSize: 30.0
              ),
              ),
              const SizedBox(height: 50.0,),
              DropdownButton(
                isExpanded: true,
                  value: dropdownValue,
                  items: <String>['9.99','19.99','29.99','39.99']
                      .map<DropdownMenuItem<String>>((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      dropdownValue = newValue!;
                    });
                  },
              ),
              const SizedBox(height: 50.0,),
              GestureDetector(
                onTap: () async {
                  widget.packageCreationRequest.packageCost = double.parse(dropdownValue);
                  Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => CreatePackageRecapScreen(packageCreationRequest: widget.packageCreationRequest, files: widget.files,))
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
            ],
          ),
        ),
      ),
    );
  }
}
