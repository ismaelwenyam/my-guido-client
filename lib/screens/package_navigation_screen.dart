import 'dart:async';

import 'package:custom_info_window/custom_info_window.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/BookmarkController.dart';
import 'package:my_guido/controller/MediaController.dart';
import 'package:my_guido/screens/camera_screen.dart';
import 'package:my_guido/screens/user_profile_screen.dart';
import 'package:my_guido/service/ApplicationService.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:my_guido/utilities/Constants.dart';

import '../payload/response/CoordinateResponse.dart';
import 'package:camera/camera.dart';

var log = Logger();
class PackageNavigationScreen extends StatefulWidget {
  final List<CoordinateResponse> coordinates;
  final bool isBookmarked;
  final String userToken;
  final int packageId;
  const PackageNavigationScreen({Key? key, required this.coordinates, required this.isBookmarked, required this.userToken, required this.packageId}) : super(key: key);
  static const String packageNavigationScreenId = '/package_navigation_screen';

  @override
  State<PackageNavigationScreen> createState() => _PackageNavigationScreenState();
}

class _PackageNavigationScreenState extends State<PackageNavigationScreen> {
  CustomInfoWindowController _customInfoWindowController = CustomInfoWindowController();
  String username = 'Elisa';
  String userImage = 'images/girl_img.jpg';
  late LatLng _initialPosition;
  bool _thumbUpTapped = false;
  bool _playing = false;
  bool _audioOn = false;
  bool _bookmarked = false;
  late Future<Position> getLoc;
  Map<MarkerId,Marker> markers = <MarkerId,Marker>{};
  late GoogleMapController _googleMapController;
  late String _mapStyle;
  bool infoWindowOpened = false;

  @override
  initState () {
    super.initState();
    _bookmarked = widget.isBookmarked ? true : false;
    addPackageMarkers();
    getLoc = getUserPosition();
    rootBundle.loadString('assets/map_style.txt').then((string) {
      _mapStyle = string;
    });
  }

  @override
  void dispose () {
    _googleMapController.dispose();
    _customInfoWindowController.dispose();
    super.dispose();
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
                      onTap: (position) {
                        _customInfoWindowController.hideInfoWindow!();
                      },
                      onMapCreated: (controller){
                        _customInfoWindowController.googleMapController = controller;
                        _customInfoWindowController.googleMapController?.setMapStyle(_mapStyle);
                      },
                      initialCameraPosition: CameraPosition(
                          target: _initialPosition,
                          zoom: 15
                      ),
                      markers: Set<Marker>.of(markers.values),
                    ),
                    CustomInfoWindow(
                        controller: _customInfoWindowController,
                        height: 100,
                        width: 100,
                        offset: 50,

                    ),
                    Positioned(
                      left: 10,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => UserProfileScreen(username: username, userImage: userImage)
                              )
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.all(8.0),
                          child: Column(
                            children: const [
                              CircleAvatar(
                                foregroundImage: AssetImage('images/girl_img.jpg'),
                                radius: 40.0,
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
                                setState ((){
                                  _thumbUpTapped = !_thumbUpTapped;
                                });
                              },
                              child: Icon(Icons.thumb_up,color: _thumbUpTapped ? Colors.blue : Colors.grey),
                            ),
                            GestureDetector(
                              onTap: () async {
                                final cameras = await availableCameras();
                                final firstCamera = cameras[1];
                                Navigator.pushNamed(context, CameraScreen.cameraScreenId, arguments: firstCamera);
                              },
                              child: const Icon(Icons.add_a_photo,size: 30,color: Colors.grey,),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState (
                                        () {
                                      _playing = !_playing;
                                    }
                                );
                              },
                              child: Icon(_playing ? Icons.pause : Icons.play_arrow,color: Colors.grey,),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState (
                                        () {
                                      _audioOn = !_audioOn;
                                    }
                                );
                              },
                              child: Icon(Icons.headset,color: _audioOn ? Colors.blue : Colors.grey,),
                            ),
                            GestureDetector(
                              onTap: () {
                                setState (
                                        () {
                                      _bookmarked = !_bookmarked;
                                    }
                                );
                                if(_bookmarked){
                                  BookmarkController().addPackageToBookmark(widget.userToken, widget.packageId);
                                }else{
                                  BookmarkController().deletePackageFromBookmark(widget.userToken, widget.packageId);
                                }
                              },
                              child: Icon(_bookmarked ? Icons.bookmark : Icons.bookmark_border_outlined,color: _bookmarked ? Colors.blue : Colors.grey,),
                            ),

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
    log.i(position);
    setState (
        () {
          _initialPosition = LatLng(position.latitude, position.longitude);
        }
    );
    log.i('latitude = ${position.latitude}, longitude = ${position.longitude}');
    return position;
  }

  Future<void> addPackageMarkers() async {
    BitmapDescriptor markerIcon = await BitmapDescriptor.fromAssetImage(const ImageConfiguration(size: Size(48,48 )), 'images/marker.png');

    for (var coord in widget.coordinates) {
      String fileName = coord.latitude + coord.longitude;
      log.i("File name = $fileName");
      String uri = await MediaController().getCoordinateImage(widget.userToken, fileName);
      String mId = coord.coordinateId.toString();
      log.i('Cooridnate id : $mId');
      MarkerId markerId = MarkerId(mId);
      Marker marker = Marker(
        markerId: markerId,
        position: LatLng(double.parse(coord.latitude),double.parse(coord.longitude)),
        icon: markerIcon,
        onTap: () async {
            _customInfoWindowController.addInfoWindow!(
                Container(
                  height: 50.0,
                  width: 50.0,
                  foregroundDecoration: BoxDecoration(
                      image: DecorationImage(
                          image: NetworkImage(uri),
                          fit: BoxFit.fitWidth
                      )
                  ),
                  decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(12.0)
                  ),
                  child: uri.isEmpty ? Image(image: AssetImage('images/default_image.png')) : Image(image: NetworkImage(uri)),

                ),
                LatLng(double.parse(coord.latitude),double.parse(coord.longitude))
            );
        }
      );
      setState (() {
        markers[markerId] = marker;
      });
    }
  }



}
