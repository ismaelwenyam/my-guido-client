import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';

import '../components/bottom_app_bar_items.dart';
import '../components/package_detail.dart';
import '../controller/PackageController.dart';
import '../payload/response/PackageCoordinateResponse.dart';

var log = Logger();
class BookmarkScreen extends StatefulWidget {
  final String userToken;
  const BookmarkScreen({Key? key, required this.userToken}) : super(key: key);

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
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
    _packagesFuture = PackageController().getPackagesBookmarkedByUser(widget.userToken);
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
