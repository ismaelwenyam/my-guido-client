
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/MediaController.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';
import 'package:my_guido/screens/tag_filter_screen.dart';

import '../controller/CityController.dart';
import '../controller/PackageController.dart';
import '../payload/request/CreatePackageRequest.dart';
import '../service/ApplicationService.dart';
import 'package:http/http.dart' as http;

var log = Logger();
class CreatePackageRecapScreen extends StatefulWidget {
  static const String createPackageRecapScreenId = '/create_package_recap_screen';
  final PackageCreationRequest packageCreationRequest;
  final List<http.MultipartFile> files;
  const CreatePackageRecapScreen({Key? key, required this.packageCreationRequest, required this.files}) : super(key: key);

  @override
  State<CreatePackageRecapScreen> createState() => _CreatePackageRecapScreenState();
}

class _CreatePackageRecapScreenState extends State<CreatePackageRecapScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                 Text('Recap',style: GoogleFonts.actor(
                    fontSize: 30.0
                    ),
                 ),
                const SizedBox(height: 20.0,),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(20.0),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: const BorderRadius.all(Radius.circular(20.0),),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(.4),
                          blurRadius: 2.0,
                          spreadRadius: 0.0,
                          offset: const Offset(2.0, 2.0),
                        )
                      ]
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        TextField(
                          decoration: InputDecoration(
                            hintText: widget.packageCreationRequest.packageTitle
                          ),
                          onChanged: (title){
                            if(title != ''){
                              widget.packageCreationRequest.packageTitle = title;
                            }
                          },
                        ),
                        TextField(
                          decoration: InputDecoration(
                              hintText: widget.packageCreationRequest.packageDescription
                          ),
                          onChanged: (description){
                            widget.packageCreationRequest.packageDescription = description;
                          },
                        ),
                        DropdownButton(
                          isExpanded: true,
                          value: widget.packageCreationRequest.packageCost.toString(),
                          items: <String>['9.99','19.99','29.99','39.99']
                              .map<DropdownMenuItem<String>>((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              widget.packageCreationRequest.packageCost = double.parse(newValue!);
                            });
                          },
                        ),
                        SizedBox(height: 30.0,),
                        GestureDetector(
                          onTap: () async {
                            bool titleExists = await PackageController().packageTitleExists(
                                widget.packageCreationRequest.userToken,
                                widget.packageCreationRequest.packageTitle
                            );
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
                            }
                            CreatePackageRequest createPackageRequest = CreatePackageRequest(
                                widget.packageCreationRequest.cityId,
                                widget.packageCreationRequest.packageCost,
                                widget.packageCreationRequest.packageTitle,
                                widget.packageCreationRequest.packageDescription,
                                widget.packageCreationRequest.tags,
                                widget.packageCreationRequest.coords
                            );
                            bool packageCreated = await PackageController().createPackage(widget.packageCreationRequest.userToken, createPackageRequest);
                            if(packageCreated){
                              MediaController().saveMediaFiles(widget.files, widget.packageCreationRequest.userToken);
                              actionAfterPackageCreationFuture ();
                            }else{
                              showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text('Something went wrong'),
                                    actions: [
                                      ElevatedButton(
                                          onPressed: () async {
                                            actionAfterPackageCreationFuture();
                                          },
                                          child: const Text('Ok')
                                      )
                                    ],
                                  )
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          )
      ),
    );
  }

  Future<void> actionAfterPackageCreationFuture () async {
    Position position = await ApplicationService.determinePosition();
    log.i('Position = $position');
    List<Placemark> placemarkers = await placemarkFromCoordinates(position.latitude, position.longitude,localeIdentifier: 'en_US');
    Placemark place = placemarkers[0];
    log.i('Place = $place');
    int cityId = await CityController().getCityByName(place.locality.toString(), widget.packageCreationRequest.userToken);
    Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => TagFilterScreen(userToken: widget.packageCreationRequest.userToken, cityId: cityId)
        )
    );
  }
}


//