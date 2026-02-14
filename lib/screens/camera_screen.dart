import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:logger/logger.dart';

import 'display_picture_screen.dart';

var log = Logger();
class CameraScreen extends StatefulWidget {
  static const String cameraScreenId = '/camera_screen';
  final List<CameraDescription> cameras;
  final Function mediaTaked;

  const CameraScreen({Key? key, required this.cameras, required this.mediaTaked}) : super(key: key);

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;
  late Future<double> _minZoom;
  late Future<double> _maxZoom;
  double _currentSliderValue = 1.0;

  @override
  void initState() {
    super.initState();
    // To display the current output from the Camera,
    // create a CameraController.
    _controller = CameraController(
      // Get a specific camera from the list of available cameras.
      widget.cameras[2],
      // Define the resolution to use.
      ResolutionPreset.max,
    );

    // Next, initialize the controller. This returns a Future.
    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    // Dispose of the controller when the widget is disposed.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: FutureBuilder(
              future: _initializeControllerFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.done) {
                  // If the Future is complete, display the preview.
                  return Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.0)
                        ),
                          child: CameraPreview(
                              _controller,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    RotatedBox(
                                      quarterTurns: 1,
                                      child: Slider(
                                          max: 8.0,
                                          min: 1.0,
                                          value: _currentSliderValue,
                                          thumbColor: Colors.black,
                                          inactiveColor: Colors.grey,
                                          activeColor: Colors.black54.withOpacity(.5),
                                          onChanged: (value) {
                                            setState (() {
                                              _currentSliderValue = value;
                                              _controller.setZoomLevel(value);
                                            });
                                          }
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.all(8.0),
                                  //margin: EdgeInsets.all(8.0),
                                  child: SingleChildScrollView(
                                    scrollDirection: Axis.horizontal,
                                    child: Row(
                                      children: [
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                            color: Colors.blue,
                                            shape: BoxShape.circle
                                          ),
                                        ),
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle
                                          ),
                                        ),
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                              color: Colors.white,
                                              shape: BoxShape.circle
                                          ),
                                        ),
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                              color: Colors.purple,
                                              shape: BoxShape.circle
                                          ),
                                        ),
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                              color: Colors.brown,
                                              shape: BoxShape.circle
                                          ),
                                        ),
                                        Container(
                                          height: 100.0,
                                          width: 100.0,
                                          margin: EdgeInsets.all(8.0),
                                          decoration: BoxDecoration(
                                              color: Colors.white10,
                                              shape: BoxShape.circle
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                      ),
                      SizedBox(height: 10.0,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(width: 20.0,),
                          GestureDetector(
                            onTap: () {

                            },
                            child: Container(
                              height: 60.0,
                              width: 60.0,
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.only(
                                  bottomRight: Radius.circular(12),
                                  topRight: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                  topLeft: Radius.circular(12),
                                )
                              ),
                              child: Icon(Icons.filter, color: Colors.white,),
                            ),
                          ),
                          const SizedBox(width: 90.0,),
                          GestureDetector(
                              onTap: () async {
                                // Take the Picture in a try / catch block. If anything goes wrong,
                                // catch the error.
                                try {
                                  // Ensure that the camera is initialized.
                                  await _initializeControllerFuture;

                                  // Attempt to take a picture and get the file `image`
                                  // where it was saved.
                                  final image = await _controller.takePicture();
                                  File media = File(image.path);
                                  // If the picture was taken, display it on a new screen.
                                  await Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => DisplayPictureScreen(
                                        // Pass the automatically generated path to
                                        // the DisplayPictureScreen widget.
                                        imagePath: image.path,
                                        saveImage: (value){
                                          widget.mediaTaked(media, value);
                                        },
                                      ),
                                    ),
                                  );
                                } catch (e) {
                                  // If an error occurs, log the error to the console.
                                  print(e);
                                }
                              },
                              onLongPress: () {
                                print('Long pressed');
                                //TODO make video
                              },
                              onLongPressEnd: (details) {
                                print('Long pressed end');
                                //TODO save video?
                              },
                              child: Container(
                                height: 80.0,
                                width: 80.0,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    border: Border.all(color: Colors.black)
                                ),
                                child: const Icon(Icons.camera_alt),
                              )
                          ),
                          const SizedBox(width: 90.0,),
                          GestureDetector(
                            onTap: () {
                              log.i('Camera lens direction : ${_controller.description.lensDirection.name}');
                              int lensDirection = 0;
                              if(_controller.description.lensDirection.name == 'back'){
                                lensDirection = 3;
                              }else{
                                lensDirection = 2;
                              }
                              setState(
                                  () {
                                    _controller = CameraController(
                                        widget.cameras[lensDirection],
                                        ResolutionPreset.max
                                    );
                                    _initializeControllerFuture = _controller.initialize();
                                  }
                              );

                            },
                            child: Container(
                              height: 30.0,
                              width: 60.0,
                              decoration: BoxDecoration(
                                  color: Colors.black,
                                  borderRadius: BorderRadius.only(
                                    bottomRight: Radius.circular(12),
                                    topRight: Radius.circular(12),
                                    bottomLeft: Radius.circular(12),
                                    topLeft: Radius.circular(12),
                                  )
                              ),
                              child: Icon(Icons.compare_arrows, color: Colors.white,),
                            ),
                          ),
                        ],
                      )
                    ],
                  );
                } else {
                  // Otherwise, display a loading indicator.
                  return const Center(
                      child: CircularProgressIndicator()
                  );
                }
              })),
    );
  }
}
