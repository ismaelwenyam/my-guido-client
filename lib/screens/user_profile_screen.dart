import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class UserProfileScreen extends StatefulWidget {
  static const userProfileScreenId = '/user_profile_screen';
  static const rightListViewCardHeight = 200.0;
  static const leftListViewCardHeight = 150.0;
  String username;
  String userImage;

  UserProfileScreen({required this.username, required this.userImage, Key? key}) : super(key: key);

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  bool following = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  foregroundImage: NetworkImage(widget.userImage),
                  radius: 60,
                  child: Text(widget.username[0] + widget.username[1].toUpperCase(),style: TextStyle(fontSize: 30.0),),
                ),
                const SizedBox(height: 10.0,),
                ListTile(
                  title: Text(widget.username,
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 30.0
                    ),
                  ),
                  subtitle: Text('Tourist enthusiast',
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0
                    ),
                  ),
                ),
                const SizedBox(height: 10.0,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.black,
                        minimumSize: Size(double.infinity, 50.0)
                    ),
                    onPressed: () {
                      setState((){
                        following = !following;
                      });
                    },
                    child: Text(following ? 'FOLLOWING' : 'FOLLOW',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0,
                        color: following ? Colors.blueAccent.shade100 : Colors.white
                      ),
                    )
                ),
                const SizedBox(height: 10.0,),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    primary: Colors.white,
                      minimumSize: Size(double.infinity, 50.0),
                    side: BorderSide(color: Colors.black,width: 3.0)
                  ),
                    onPressed: () {

                    },
                    child: Text('MESSAGE',style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0,
                      color: Colors.black
                      ),
                    )
                ),
                const SizedBox(height: 10.0,),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        primary: Colors.red,
                        minimumSize: Size(double.infinity, 50.0),
                        //side: BorderSide(color: Colors.black,width: 3.0)
                    ),
                    onPressed: () {

                    },
                    child: Text('LOGOUT',style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 20.0,
                        color: Colors.white
                    ),
                    )
                ),
                const SizedBox(height: 10.0,),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ListView(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,
                          children: [
                            Container(
                              color: Colors.blue,
                              child: Image.asset('images/venezia.jpg'),
                            ),
                            Container(
                              color: Colors.red,
                              child: Image.asset('images/colosseo.jpg'),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: ListView(
                          shrinkWrap: true,
                          scrollDirection: Axis.vertical,

                          children: [
                            Container(
                              color: Colors.blue,
                              child: Image.asset('images/mole.jpg'),
                            ),

                          ],
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          )
      ),
    );
  }
}
