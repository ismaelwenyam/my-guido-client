import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_guido/screens/country_filter_screen.dart';

import '../components/bottom_app_bar_items.dart';

class SearchTypeScreen extends StatelessWidget {
  static const String searchTypeScreenId = '/search_type_screen_id';
  final String userToken;
  const SearchTypeScreen({Key? key, required this.userToken}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => CountryFilterScreen(userToken: userToken)
                        )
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
                        child: Text('Search package',
                          style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 20
                          ),
                        )
                    ),

                  ),
                ),
                GestureDetector(
                  onTap: () {
                    /*Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => PackageScreen(userToken: widget.userToken, packageRequest: packageRequest,)
                        )
                    );*/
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
                        child: Text('Search creator',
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
          )
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: BottomAppBarItems(userToken: userToken,),
        ),
      ),
    );
  }
}
