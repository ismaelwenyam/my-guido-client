import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';

import '../controller/CityController.dart';
import '../controller/MediaController.dart';
import '../screens/bookmark_screen.dart';
import '../screens/create_package_tag_screen.dart';
import '../screens/search_type_screen.dart';
import '../screens/tag_filter_screen.dart';
import '../screens/user_profile_screen.dart';
import '../service/ApplicationService.dart';

var log = Logger();
class BottomBar extends StatefulWidget {
  final String userToken;
  const BottomBar({Key? key, required this.userToken}) : super(key: key);

  @override
  State<BottomBar> createState() => _BottomBarState();
}

class _BottomBarState extends State<BottomBar> {
  int _selectedIndex = 0;
  late Future<String> _imageFuture;
  late String _imageResponse;
  String username = 'Marco';

  @override
  initState() {
    getUserImage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      items: const  <BottomNavigationBarItem> [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',

        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.search_rounded),
          label: 'Search',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.add_circle_outline,size: 45.0),
          label: '',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.bookmark_border),
          label: 'Bookmark',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
      currentIndex: _selectedIndex,
      selectedItemColor: Colors.amber[800],
      onTap: _onItemTapped,
    );
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    _onBarItemPressed();
  }

  Future<void> getUserImage() async {
    _imageFuture = MediaController().getProfileImage(widget.userToken);
    _imageResponse = await _imageFuture;
  }

  Future<void> _onBarItemPressed () async {
    switch (_selectedIndex) {
      case 0 :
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
      break;
      case 1 :
        Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => SearchTypeScreen(
                userToken: widget.userToken,
              )
          )
        );
        break;
      case 2 :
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
                    userToken: widget.userToken, cityId: cityId)
            )
        );
        break;
      case 3 :
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => BookmarkScreen(userToken: widget.userToken)
            )
        );
        break;
      case 4 :
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => UserProfileScreen(
                    username: username, userImage: _imageResponse)
            )
        );
        break;
    }
  }
}
