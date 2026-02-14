import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';
import 'package:my_guido/screens/create_package_title_screen.dart';
import 'package:my_guido/screens/package_screen.dart';

import '../components/bottom_app_bar_items.dart';
import '../components/tag_button.dart';
import '../controller/TagController.dart';
import '../payload/request/CreatePackageRequest.dart';
import '../payload/request/PackageRequest.dart';
import '../payload/response/TagResponse.dart';
import '../utilities/Constants.dart';

const kGridDelegate = SliverGridDelegateWithFixedCrossAxisCount(
  crossAxisCount: 2,
);
var log = Logger();
class CreatePackageTagScreen extends StatefulWidget {
  static const String createPackageTagScreenId = '/create_package_tag_screen';
  final String userToken;
  final int cityId;
  const CreatePackageTagScreen({Key? key, required this.userToken, required this.cityId}) : super(key: key);

  @override
  State<CreatePackageTagScreen> createState() => _CreatePackageTagScreenState();
}

class _CreatePackageTagScreenState extends State<CreatePackageTagScreen> {
  int selectedTag = 0;
  bool cityTagSelected = false;
  bool drinkTagSelected = false;
  bool shopTagSelected = false;
  late Future<List<TagResponse>> _tagsFuture;
  late List<TagResponse> _tagsResponse;
  late PackageCreationRequest packageCreationRequest;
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
      body: SafeArea(
          child: FutureBuilder(
            future: _tagsFuture,
            builder: (context,snapshot){
              if(snapshot.hasData){
                return Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Center(
                        child: Container(
                          child: Text('What to find ?',
                            style: GoogleFonts.actor(
                                fontSize: 30.0
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20.0,),
                      Expanded(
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
                                  packageCreationRequest = PackageCreationRequest();
                                  packageCreationRequest.tags = _selectedTags;
                                });
                              }else{
                                setState((){
                                  selectedTag--;
                                  _selectedTags.remove(tagId);
                                  packageCreationRequest = PackageCreationRequest();
                                  packageCreationRequest.tags = _selectedTags;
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
                            packageCreationRequest.cityId = widget.cityId;
                            packageCreationRequest.userToken = widget.userToken;
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (context) => CreatePackageTitleScreen(packageCreationRequest: packageCreationRequest,))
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
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: BottomAppBarItems(userToken: widget.userToken,),
        ),
      ),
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
