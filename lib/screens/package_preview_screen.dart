import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/BookmarkController.dart';
import 'package:my_guido/screens/package_navigation_screen.dart';

import '../payload/response/CoordinateResponse.dart';

var log = Logger();
class PackagePreviewScreen extends StatefulWidget {
  static const String packagePreviewScreenId = '/package_preview_screen';
  final double averageRating;
  final int ratingCount;
  final String image;
  final String title;
  final String description;
  final int packageId;
  final String userToken;
  final List<CoordinateResponse> coordinates;



  PackagePreviewScreen({Key? key, required this.averageRating, required this.ratingCount, required this.image, required this.title, required this.description, required this.coordinates, required this.packageId, required this.userToken}) : super(key: key);

  @override
  State<PackagePreviewScreen> createState() => _PackagePreviewScreenState();
}

class _PackagePreviewScreenState extends State<PackagePreviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Stack(
            children: [
              Image.asset(
                widget.image,
                fit: BoxFit.cover,
                height: double.infinity,
                width: double.infinity,
                errorBuilder: (BuildContext context, Object exception, StackTrace? stackTrace) {
                  //TODO Log exception and stacktrace
                  return Expanded(
                      child: Container(
                        color: Colors.black,
                      )
                  );
                },
              ),
              Positioned(
                top: 30.0,
                left: 20.0,
                child: Container(
                    height: 50.0,
                    width: 50.0,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.0)
                    ),
                    child: GestureDetector(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(Icons.arrow_back)
                    )
                ),
              ),
              Positioned(
                  top: 350.0,
                  left: 50.0,
                  child: Text(widget.title,
                      style: GoogleFonts.actor(
                          fontSize: 50.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      )
                  )
              ),
              Positioned(
                  top: 450.0,
                  left: 50.0,
                  child: Text(widget.description,
                      style: GoogleFonts.actor(
                          fontSize: 20.0,
                          color: Colors.white,
                          fontWeight: FontWeight.bold
                      )
                  )
              ),
              Positioned(
                top: 750.0,
                right: 50.0,
                child: GestureDetector(
                  onTap: () async {
                    bool isBookmarked = await BookmarkController().checkPackageIsBookmarked(widget.userToken, widget.packageId);
                    log.i('isBookmarked = $isBookmarked');
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PackageNavigationScreen(coordinates: widget.coordinates, isBookmarked: isBookmarked ? true : false, packageId: widget.packageId, userToken: widget.userToken)
                        )
                    );
                  },
                  child: Container(
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.green,
                      ),
                      child: Icon(Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 50.0,
                      )
                  ),
                ),
              ),
              Positioned(
                top: 765.0,
                left: 50.0,
                child: Row(
                  children: [
                    const Icon(Icons.star,size: 20.0,color: Colors.yellow,),
                    const SizedBox(width: 5.0,),
                    Text(widget.averageRating.toStringAsFixed(1),
                      style: GoogleFonts.acme(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                    const SizedBox(width: 5.0,),
                    Text('(${widget.ratingCount.toString()})',
                      style: GoogleFonts.actor(
                          color: Colors.white,
                          fontSize: 20.0,
                          fontWeight: FontWeight.bold
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
      ),
    );
  }
}