import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/PackageController.dart';
import 'package:my_guido/controller/UserController.dart';
import 'package:my_guido/payload/request/PackageRequest.dart';
import 'package:my_guido/screens/package_navigation_screen.dart';
import 'package:my_guido/screens/package_preview_screen.dart';
import '../components/bottom_app_bar_items.dart';
import '../components/package_detail.dart';
import '../controller/CityController.dart';
import '../payload/response/PackageCoordinateResponse.dart';
import '../service/ApplicationService.dart';
import 'create_package_tag_screen.dart';

var log = Logger();
class PackageScreen extends StatefulWidget {
  final String userToken;
  PackageResquest packageRequest;


  PackageScreen({required this.userToken, required this.packageRequest, Key? key}) : super(key: key);
  static const String packageScreenId = '/package_screen';

  @override
  State<PackageScreen> createState() => _PackageScreenState();
}

class _PackageScreenState extends State<PackageScreen> {
  bool packageSelected = false;
  var packageSelectedHeight = 374.0;
  var packageNotSelectedHeight = 174.0;
  var packageWidth = 344.0;
  var mapOverviewHeight = 222.0;
  var playButton = 0;
  late Future<List<PackageCoordinateResponse>> _packagesFuture;
  late List<PackageCoordinateResponse> _packagesResponse;
  Map<String,List<PackageCoordinateResponse>> _packages = {};
  final List<Expanded> _packagesView = [];

  @override
  initState(){
    super.initState();
    getPackages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black54,
        automaticallyImplyLeading: false,
        title: Text('MyGuido',
          style: GoogleFonts.pacifico(
              fontSize: 20.0,
              color: Colors.orange
          ),
        ),
      ),
      body: SafeArea(
          child: FutureBuilder(
            future: _packagesFuture,
            builder: (context,snapshot) {
              if(snapshot.hasData){
                return Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children:  _packagesView,
                  ),
                );
              }else if (snapshot.hasError){
                log.i('${snapshot.error}');
                return AlertDialog(
                  title: const Text('No packages found here'),
                  content: const Text('Want to create one?'),
                  actions: [
                    ElevatedButton(
                        onPressed: () async {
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
                    child: Text('Create'),
                    ),
                    ElevatedButton(
                        onPressed: () {
                          var count = 0;
                          Navigator.popUntil(context, (route) {
                            return count++ == 1;
                          });
                        },
                        child: Text('Back'),
                    ),
                  ],
                );
              }
              return const Center(
                  child: CircularProgressIndicator()
              );
            },
          )
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: BottomAppBarItems(userToken: widget.userToken,),
        ),
      ),
    );
  }

  Future<void> getPackages() async {
    log.i('PackScreen - getPackages');
    _packagesFuture = PackageController().getPackagesByUser(widget.userToken, widget.packageRequest);
    _packagesResponse = await _packagesFuture;
    splitPackages(_packagesResponse);
  }

  void splitPackages(List<PackageCoordinateResponse> packages) {
    List<PackageCoordinateResponse> packCoords = [];
    for (var pack in packages) {
      for (var tag in pack.tags) {
        if(!_packages.containsKey(tag.tagName)){
          _packages[tag.tagName] = [pack];
          log.i(_packages);
        }else{
          _packages[tag.tagName]?.add(pack);
        }
      }
    }
    log.i(_packages);
    setPackagesView();
  }

  void setPackagesView () {
    for(String tagName in _packages.keys){
      var listView = Expanded(
          child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _packages[tagName]?.length,
              itemBuilder: (BuildContext context, int index){
                return PackageDetail(
                    packageTitle: _packages[tagName]![index].packageTitle,
                    packageDescription: _packages[tagName]![index].packageDescription,
                    averageRating: _packages[tagName]![index].rating,
                    ratingCount: _packages[tagName]![index].ratingCount,
                    coordinates: _packages[tagName]![index].coordinates,
                    userToken: widget.userToken,
                    packageId: _packages[tagName]![index].packageId,
                    imagePath: 'path_to_img',

                );
              }
          )
      );
      log.i(listView);
      _packagesView.add(listView);
    }
  }
}