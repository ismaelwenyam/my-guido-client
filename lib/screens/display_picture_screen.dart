
import 'dart:io';

import 'package:flutter/material.dart';

class DisplayPictureScreen extends StatelessWidget {
  const DisplayPictureScreen({Key? key, required this.imagePath, required this.saveImage}) : super(key: key);
  final String imagePath;
  final Function saveImage;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: Column(
            children: [
              Image.file(
                  File(imagePath)
              ),
              const SizedBox(
                height: 20.0,
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white
                          ),
                          child: Icon(Icons.cancel,size: 50.0,)
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context){
                              return FractionallySizedBox(
                                heightFactor: 0.2,
                                child: Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(20.0),
                                      topRight: Radius.circular(20.0)
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ElevatedButton(
                                          onPressed: () {
                                          //TODO Save picture
                                            saveImage(true);
                                            var count = 0;
                                            Navigator.popUntil(context, (route) {
                                              return count++ == 3;
                                            });
                                          },
                                          child: Text('Share on app')
                                      )
                                    ],
                                  )
                                ),
                              );
                            }
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white
                        ),
                          child: Icon(Icons.arrow_forward_outlined,size: 50.0,)
                      ),
                    )
                  ],
                ),
              )
            ],
          )
      ),
    );
  }
}
