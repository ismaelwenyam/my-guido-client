import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';
import 'package:my_guido/screens/create_package_cost_screen.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../payload/request/CoordinateRequest.dart';
import '../service/ApplicationService.dart';
import 'camera_screen.dart';

import 'package:http/http.dart' as http;

var log = Logger();
class CreatePackageCoordinateScreen extends StatefulWidget {
  final PackageCreationRequest packageCreationRequest;
  static const createPackageCoordinateScreenId = '/create_package_coordinate_screen';
  const CreatePackageCoordinateScreen({Key? key, required this.packageCreationRequest}) : super(key: key);

  @override
  State<CreatePackageCoordinateScreen> createState() => _CreatePackageCoordinateScreenState();
}

class _CreatePackageCoordinateScreenState extends State<CreatePackageCoordinateScreen> {
  late Future<Position> getLoc;
  late GoogleMapController _googleMapController;
  late LatLng _initialPosition;
  String description  = '';
  var descriptionTextFieldController = TextEditingController();
  Map<MarkerId,Marker> markers = <MarkerId,Marker>{};
  int _markerId = 1;
  List<CoordinateRequest> coordinates = [];
  List<http.MultipartFile> _files = [];
  bool atLeastOneMarker = false;
  late String _mapStyle;

  @override
  initState () {
    super.initState();
    getLoc = getUserPosition();
    rootBundle.loadString('assets/map_style.txt').then((string) {
      _mapStyle = string;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: FutureBuilder(
            future: getLoc,
            builder: (context,data){
              if(data.hasData){
                return Stack(
                  children: [
                    GoogleMap(

                      myLocationEnabled: true,
                      onMapCreated: (controller){
                        _googleMapController = controller;
                        _googleMapController.setMapStyle(_mapStyle);
                      },
                      initialCameraPosition: CameraPosition(
                          target: _initialPosition,
                          zoom: 15
                      ),
                      markers: Set<Marker>.of(markers.values),
                    ),
                    Positioned(
                      left: 10,
                      child: Container(
                        margin: EdgeInsets.all(8.0),
                        child: Column(
                          children: [
                            CircleAvatar(
                              foregroundImage: AssetImage('images/girl_img.jpg'),
                              minRadius: 40.0,
                            ),
                            SizedBox(height: 5.0,),
                            Text('Elisa',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 5,
                      right: -5,
                      child: Container(
                        height: 80.0,
                        width: 400.0,
                        margin: const EdgeInsets.all(12.0),
                        padding: const EdgeInsets.all(10.0),
                        decoration: BoxDecoration(
                          color: Colors.white,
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            GestureDetector(
                              onTap: () {
                                File file = File('images/default_image.png');
                                addPackageCoordinateAndMediaAndMarkers(file);
                              },
                              child: const Icon(Icons.add,color: Colors.grey),
                            ),
                            GestureDetector(
                              onTap: () {
                                removeLastMarkerAndCoordinate();
                              },
                              child: const Icon(Icons.restore,color: Colors.grey),
                            ),
                            GestureDetector(
                              onTap: () async {
                                final cameras = await availableCameras();
                                final firstCamera = cameras[1];
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => CameraScreen(cameras: cameras, mediaTaked: (media, saveImage) {
                                    if(saveImage){
                                      addPackageCoordinateAndMediaAndMarkers(media);
                                    }else{
                                      File file = File('images/default_image.png');
                                      addPackageCoordinateAndMediaAndMarkers(file);
                                    }
                                  })
                                  )
                                );
                              },
                              child: const Icon(Icons.add_a_photo,size: 30,color: Colors.grey,),
                            ),
                            GestureDetector(
                              onTap: () {
                                showModalBottomSheet(
                                    context: context,
                                    builder: (BuildContext context){
                                      return Column(
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.all(20.0),
                                            child: TextField(
                                              controller: descriptionTextFieldController,
                                              decoration: InputDecoration(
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
                                                      description = input;
                                                    }
                                                );
                                                print(description);
                                              },
                                            ),
                                          ),
                                          GestureDetector(
                                            onTap: () {
                                              //TODO Add comment to coordinate request
                                              Navigator.pop(context);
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
                                                  child: Text('Add',
                                                    style: GoogleFonts.outfit(
                                                        fontWeight: FontWeight.bold,
                                                        fontSize: 20
                                                    ),
                                                  )
                                              ),

                                            ),
                                          ),
                                        ],
                                      );
                                    }
                                );
                              },
                              child: const Icon(Icons.description,color: Colors.grey,),
                            ),
                            GestureDetector(
                              onTap: () {
                                //TODO Add Handle audio registration
                                //addPackageCoordinateAndMediaAndMarkers();
                              },
                              child: Icon(Icons.mic,color: Colors.grey,),
                            ),
                            Visibility(
                              visible: atLeastOneMarker,
                              child: GestureDetector(
                                onTap: () {
                                  showDialog(
                                      context: context,
                                      builder: (context) => AlertDialog(
                                        title: Text('Are you done ?'),
                                        actions: [
                                          ElevatedButton(
                                              onPressed: () {
                                                widget.packageCreationRequest.coords = coordinates;
                                                Navigator.push(context, MaterialPageRoute(builder: (context) => CreatePackageCostScreen(packageCreationRequest: widget.packageCreationRequest, files: _files,)
                                                  )
                                                );
                                              },
                                              child: Text('Yes')
                                          ),
                                          ElevatedButton(
                                              onPressed: (){
                                                Navigator.pop(context);
                                              },
                                              child: Text('No')
                                          )
                                        ],
                                      )
                                  );
                                },
                                child: Container(
                                  height: 40.0,
                                  width: 40.0,
                                  decoration: BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle
                                  ),
                                  child: Center(
                                    child: Text('Done',style: GoogleFonts.actor(
                                      color: Colors.white
                                    ),
                                    ),
                                  ),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                );
              }else{
                return const Center(
                    child: CircularProgressIndicator(
                      backgroundColor: Colors.pinkAccent,
                    )
                );
              }
            },
          )
      ),
    );
  }

  Future<Position> getUserPosition () async {
    var position = await ApplicationService.determinePosition();
    print(position);
    setState (
            () {
          _initialPosition = LatLng(position.latitude, position.longitude);
        }
    );
    print('latitude = ${position.latitude}, longitude = ${position.longitude}');
    return position;
  }

  /*
  void addPackageCoordinateAndMarkers()  async {
      var userLocation = await getUserPosition();
      String mId = _markerId.toString();
      MarkerId markerId = MarkerId(mId);
      Marker marker = Marker(
        markerId: markerId,
        position: LatLng(userLocation.latitude,userLocation.longitude),
        icon: BitmapDescriptor.defaultMarker,
      );
      CoordinateRequest coordinateRequest = CoordinateRequest(userLocation.latitude.toString(), userLocation.longitude.toString());
      coordinates.add(coordinateRequest);
      log.i('Coordinates = $coordinates');
      setState (() {
        markers[markerId] = marker;
        atLeastOneMarker = !atLeastOneMarker;
      });
      _markerId++;
      log.i(_markerId);
  }*/

  void addPackageCoordinateAndMediaAndMarkers(File file)  async {
    var userLocation = await getUserPosition();
    String mId = _markerId.toString();
    MarkerId markerId = MarkerId(mId);
    Marker marker = Marker(
      markerId: markerId,
      position: LatLng(userLocation.latitude,userLocation.longitude),
      icon: BitmapDescriptor.defaultMarker,
    );
    String newName = userLocation.latitude.toString() + userLocation.longitude.toString();
    File newFileName = changeFileNameSync(file, newName);
    var stream =
    http.ByteStream(Stream.castFrom(newFileName.openRead()));
    var length = await newFileName.length();
    log.i('File length : $length');
    var multipartFile = http.MultipartFile("files",stream, length, filename: newFileName.path);
    log.i('File path : ${newFileName.path}');
    _files.add(multipartFile);
    CoordinateRequest coordinateRequest = CoordinateRequest(latitude: userLocation.latitude.toString(), longitude: userLocation.longitude.toString());
    coordinates.add(coordinateRequest);
    log.i('Coordinates = $coordinates');
    setState (() {
      markers[markerId] = marker;
      atLeastOneMarker = !atLeastOneMarker;
    });
    _markerId++;
    log.i(_markerId);
  }

  File changeFileNameSync (File file , String newFileName) {
    var path = file.path;
    var fileExtension = path.substring(path.length -3, path.length);
    var lastSeparator = path.lastIndexOf(Platform.pathSeparator);
    var newPath = path.substring(0, lastSeparator + 1) + newFileName + '.' + fileExtension;
    return file.renameSync(newPath);
  }

  void removeLastMarkerAndCoordinate() {
    MarkerId markerId = MarkerId((_markerId-1).toString());
    if(markers[markerId] != null){
      _files.removeAt(coordinates.length-1);
      coordinates.removeAt(coordinates.length-1);
      log.i('Coordinates = $coordinates');
      setState((){
        markers.remove(markerId);
        atLeastOneMarker = !atLeastOneMarker;
      });
      log.i(markers);
      _markerId--;
    }

  }
}
