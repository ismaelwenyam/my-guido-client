import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/screens/bookmark_screen.dart';
import 'package:my_guido/screens/search_type_screen.dart';
import 'package:my_guido/screens/user_profile_screen.dart';

import '../controller/CityController.dart';
import '../controller/MediaController.dart';
import '../screens/create_package_country_screen.dart';
import '../screens/create_package_tag_screen.dart';
import '../screens/tag_filter_screen.dart';
import '../service/ApplicationService.dart';

const itemsSize = 30.0;
const itemsInactiveColor = Colors.grey;
const itemsActiveColor = Colors.black;
const String tagScreenTitle = 'What to find ?';
var log = Logger();

class BottomAppBarItems extends StatefulWidget {
  final String userToken;
  const BottomAppBarItems({
    Key? key,
    required this.userToken,
  }) : super(key: key);

  @override
  State<BottomAppBarItems> createState() => _BottomAppBarItemsState();
}

class _BottomAppBarItemsState extends State<BottomAppBarItems> {
  String userImage = 'images/boy_img.jpg';
  String username = 'Marco';
  bool homeActive = true;
  bool searchActive = false;
  bool bookmarkActive = false;
  bool circleAvatarActive = false;
  late Future<String> _imageFuture;
  late String _imageResponse;

  @override
  initState() {
    getUserImage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        GestureDetector(
            onTap: () async {
              log.i('Home button pressed');
              Position position = await ApplicationService.determinePosition();
              log.i('Position = $position');
              List<Placemark> placemarkers = await placemarkFromCoordinates(position.latitude, position.longitude,localeIdentifier: 'en_US');
              Placemark place = placemarkers[0];
              log.i('Place = $place');
              int cityId = await CityController().getCityByName(place.locality.toString(), widget.userToken);
              Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TagFilterScreen(userToken: widget.userToken, cityId: cityId)
                  )
              );
            },
            child: Icon(
              Icons.home_outlined,
              size: itemsSize,
              color: homeActive ? itemsActiveColor : itemsInactiveColor,
            )),
        GestureDetector(
            onTap: () {
              log.i('Search button pressed');
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => SearchTypeScreen(
                            userToken: widget.userToken,
                          )));
            },
            child: const Icon(
              Icons.search_rounded,
              size: itemsSize,
              color: itemsInactiveColor,
            )),
        GestureDetector(
          onTap: () async {
            log.i('Logo button pressed');
            Position position = await ApplicationService.determinePosition();
            log.i('Position = $position');
            List<Placemark> placemarkers = await placemarkFromCoordinates(
                position.latitude, position.longitude,
                localeIdentifier: 'en_US');
            Placemark place = placemarkers[0];
            log.i('Place = $place');
            int cityId = await CityController()
                .getCityByName(place.locality.toString(), widget.userToken);
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => CreatePackageTagScreen(
                        userToken: widget.userToken, cityId: cityId)));
          },
          child: Container(
            height: 48.0,
            width: 50.0,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(80.0)),
                border: Border.all(color: Colors.grey, width: 3.0)),
            child: Center(
                child: Text('Mg',style: GoogleFonts.pacifico(
                    fontSize: 20.0,
                  color: Colors.orange
                  ),
                )
            ),
          ),
        ),
        GestureDetector(
            onTap: () {
              log.i('Bookmark button pressed');
              Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => BookmarkScreen(userToken: widget.userToken)
                  )
              );
            },
            child: const Icon(Icons.bookmark_border_outlined,
                size: itemsSize, color: itemsInactiveColor)
        ),
        FutureBuilder(
          future: _imageFuture,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return GestureDetector(
                onTap: () {
                  log.i('CircleAvatar button pressed');
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => UserProfileScreen(
                              username: username, userImage: _imageResponse)
                      )
                  );
                },
                child: CircleAvatar(
                  radius: 15.0,
                  backgroundImage: NetworkImage(_imageResponse),
                ),
              );
            }else if (snapshot.hasError){
              log.i('${snapshot.error}');
              return GestureDetector(
                onTap: () {
                  log.i('CircleAvatar button pressed');
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => UserProfileScreen(
                              username: username, userImage: 'default_ima.jpg')));
                },
                child: CircleAvatar(
                  radius: 15.0,
                  child: Text(username[0] + username[1].toUpperCase()),
                ),
              );
            }
            return GestureDetector(
              onTap: () {
                log.i('CircleAvatar button pressed');
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => UserProfileScreen(
                            username: username, userImage: _imageResponse)));
              },
              child: CircleAvatar(
                radius: 15.0,
              ),
            );
          },
        ),
      ],
    );
  }

  void changeColor() {}

  Future<void> getUserImage() async {
    _imageFuture = MediaController().getProfileImage(widget.userToken);
    _imageResponse = await _imageFuture;
  }
}
