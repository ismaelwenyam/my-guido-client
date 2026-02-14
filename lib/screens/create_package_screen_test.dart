import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/PackageController.dart';
import 'package:my_guido/payload/request/CreatePackageRequest.dart';
import 'package:my_guido/payload/request/PackageRequest.dart';

import '../components/bottom_app_bar_items.dart';
import '../payload/request/CoordinateRequest.dart';


var log = Logger();
class CreatePackageScreenTest extends StatelessWidget {

  PackageResquest packageResquest = PackageResquest(cityId :1, tags : [1,2]);

  String token  = 'eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJlaWxlZW4iLCJhdWRpZW5jZSI6ImF1ZGllbmNlIiwicm9sZXMiOlsiUk9MRV9VU0VSIl0sImlzRW5hYmxlZCI6dHJ1ZSwiZXhwIjoxNjU0OTcyODEyLCJpYXQiOjE2NTQ5NjU2MTI4Nzl9.EDl-L0onSJ8Khyy8osmz1om2oZ_2wnMYWS36LpCDR_g';

  var tagTxtController = TextEditingController();

  var latitudeTxtController = TextEditingController();

  var longitudeTxtController = TextEditingController();

  var cityIdTxtController = TextEditingController();

  var packageCostTxtController = TextEditingController();

  var packageTitleTxtController = TextEditingController();

  var packageDescriptionTxtController = TextEditingController();

  int cityId = 0;

  double packageCost = 0.0;

  String packageTitle = '';

  String packageDescription = '';

  int tag = 0;

  String latitude = '';

  String longitude = '';

  List<int> tags = [];

  List<CoordinateRequest> coordinates = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:  [
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 16.0,horizontal: 8.0),
                child: Text('App name',
                  style: TextStyle(
                      fontSize: 20.0,
                      fontWeight: FontWeight.bold
                  ),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Row(),
                            Row(),
                            Container(),
                            GestureDetector(
                              onTap: () {
                                log.i('Package selected');
                              },
                              child: Container(
                                height: 46.0,
                                decoration: BoxDecoration(
                                  border: Border(
                                      top: BorderSide(
                                          color: Colors.grey
                                      )
                                  ),
                                  /*borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(10.0),
                                      bottomRight: Radius.circular(10.0),
                                  )*/
                                ),
                                child: Icon(Icons.play_circle_outline,size: 30.0,color: Colors.grey,),
                              ),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 174,
                        width: 344,
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                      ),
                      Container(
                        height: 174,
                        width: 344,
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                      ),
                      Container(
                        height: 174,
                        width: 344,
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                      ),
                      Container(
                        height: 174,
                        width: 344,
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                      ),
                      Container(
                        height: 174,
                        width: 344,
                        margin: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10.0),
                            border: Border.all(
                                color: Color(0XFFF0E5CF),
                                width: 2.0
                            ),
                            boxShadow: [
                              BoxShadow(
                                  blurRadius: 2.0,
                                  spreadRadius: 0.0,
                                  color: Colors.black12,
                                  offset: Offset(0,2)
                              )
                            ]
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const BottomAppBar(
                child: Padding(
                  padding: EdgeInsets.all(8.0),
                  child: BottomAppBarItems(userToken: '',),
                ),
              )
            ],
          )
      ),
    );
  }

  void createPackage() {
    CreatePackageRequest createPackageRequest = CreatePackageRequest(cityId, packageCost, packageTitle, packageDescription, tags, coordinates);
    print(createPackageRequest.toString());
    PackageController packageController = PackageController();
    packageController.createPackage(token, createPackageRequest);
  }
}


