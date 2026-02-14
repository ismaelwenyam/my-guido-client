import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/components/bottom_navigation_bar.dart';
import 'package:my_guido/controller/MediaController.dart';
import 'package:my_guido/controller/TagController.dart';
import 'package:my_guido/payload/request/PackageRequest.dart';

import '../components/bottom_app_bar_items.dart';
import '../components/tag_button.dart';
import '../payload/response/TagResponse.dart';
import '../utilities/Constants.dart';
import 'package_screen.dart';

var log = Logger();
const tagTitleSize = 12.0;
const kGridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
);

class TagFilterScreen extends StatefulWidget {
  static const String packageFilterScreenId = '/package_filter_screen';
  final String userToken;
  final int cityId;
  const TagFilterScreen({required this.userToken, Key? key, required this.cityId}) : super(key: key);

  @override
  State<TagFilterScreen> createState() => _TagFilterScreenState();
}

class _TagFilterScreenState extends State<TagFilterScreen> {
  int selectedTag = 0;
  bool cityTagSelected = false;
  bool drinkTagSelected = false;
  bool shopTagSelected = false;
  late Future<List<TagResponse>> _tagsFuture;
  late List<TagResponse> _tagsResponse;
  late PackageResquest packageRequest;
  List<int> _selectedTags = [];
  int counter = 0;

  @override
  initState(){
    super.initState();
    getActiveTags();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
          child: FutureBuilder(
            future: _tagsFuture,
            builder: (context,snapshot){
              if(snapshot.hasData){
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    children: [
                      Center(
                        child: Container(
                          child: Text(Constants.tagScreenTitle,
                            style: GoogleFonts.actor(
                                fontSize: 30.0,
                              color: Colors.white
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0,),
                      Expanded(
                        flex: 1,
                        child: GridView.builder(
                          scrollDirection: Axis.vertical,
                          itemCount: _tagsResponse.length,
                          gridDelegate: kGridDelegate,
                            itemBuilder: (context, index){
                              return TagButton(tagName: _tagsResponse[index].tagName, tagId: _tagsResponse[index].tagId, buttonActivatedFunction: (value, tagId){
                                if(value){
                                  setState((){
                                    selectedTag++;
                                    _selectedTags.add(tagId);
                                    packageRequest = PackageResquest(cityId: widget.cityId, tags: _selectedTags);
                                  });
                                }else{
                                  setState((){
                                    selectedTag--;
                                    _selectedTags.remove(tagId);
                                    packageRequest = PackageResquest(cityId: widget.cityId, tags: _selectedTags);
                                  });
                                }
                              });
                          },
                        ),
                      ),
                      Visibility(
                        visible: selectedTag > 0 ? true : false,
                        child: GestureDetector(
                          onTap: () {
                            Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => PackageScreen(userToken: widget.userToken, packageRequest: packageRequest,)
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
                                child: Text('Continue',
                                  style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20
                                  ),
                                )
                            ),

                          ),
                        ),
                      ),
                    ],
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
      bottomNavigationBar: BottomBar(userToken: widget.userToken),
    );
  }

  void updateTagCounter(bool selection) {
    if(!selection){
      selectedTag--;
    }else{
      selectedTag++;
    }
    print('SELECTED TAGS = $selectedTag');
  }

  Future<void> getActiveTags () async {
    log.i('START - TagFilterScreen - getTags');
    _tagsFuture = TagController().getActiveTags(widget.userToken);
    _tagsResponse = await _tagsFuture;
    log.i('END - TagFilterScreen - getTags');
  }
}
