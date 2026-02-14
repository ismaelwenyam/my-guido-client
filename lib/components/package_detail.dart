import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';

import '../payload/response/CoordinateResponse.dart';
import '../screens/package_preview_screen.dart';

const String kStartMyTour = 'Start my tour';
BoxDecoration packDetailDecoration = BoxDecoration(
  borderRadius: BorderRadius.circular(12.0),
);

var log = Logger();

class PackageDetail extends StatefulWidget {
  final String packageTitle;
  final String packageDescription;
  final double averageRating;
  final int ratingCount;
  final List<CoordinateResponse> coordinates;
  final String imagePath;
  final String userToken;
  final int packageId;
  const PackageDetail({required this.packageTitle, required this.packageDescription, required this.averageRating, required this.ratingCount, required this.imagePath, Key? key, required this.coordinates, required this.userToken, required this.packageId}) : super(key: key);

  @override
  State<PackageDetail> createState() => _PackageDetailState();
}

class _PackageDetailState extends State<PackageDetail> {
  @override
  Widget build(BuildContext context) {
    var imgVariable = AssetImage(widget.imagePath);
    return Container(
      margin: const EdgeInsets.all(8.0),
      width: 200.0,
      height: 50.0,
      decoration: packDetailDecoration.copyWith(
        color: Colors.grey,
        image: DecorationImage(
            image: imgVariable,
          fit: BoxFit.fill,
          onError: (Object exception, StackTrace? stackTrace){
              log.i(exception);
            setState((){
              imgVariable = const AssetImage('images/default_img.png');
            });
          }
        )
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40.0,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                /*Text(kStartMyTour,
                  style: GoogleFonts.actor(
                      color: Colors.white,
                      fontSize: 10.0,
                      fontWeight: FontWeight.bold
                  ),
                ),*/
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => PackagePreviewScreen(averageRating: widget.averageRating, ratingCount: widget.ratingCount, image: widget.imagePath,title: widget.packageTitle, description: widget.packageDescription, coordinates: widget.coordinates, userToken: widget.userToken, packageId: widget.packageId,)
                        )
                    );
                  },
                  child: Container(
                      height: 70,
                      width: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.3),
                        border: Border.all(
                            color: Colors.white,
                            width: 2.0
                        ),
                      ),
                      child: const Icon(Icons.play_arrow_rounded,
                        color: Colors.white,
                        size: 60.0,
                      )
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20.0,),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(widget.packageTitle,
                  style: GoogleFonts.actor(
                      color: Colors.white,
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold
                  ),
                ),

              ],
            ),
          ),
        ],
      ),
    );
  }
}