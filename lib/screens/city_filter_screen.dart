import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';
import 'package:my_guido/controller/CityController.dart';
import 'package:my_guido/payload/response/CityResponse.dart';
import 'package:my_guido/screens/tag_filter_screen.dart';

import '../service/ApplicationService.dart';
import '../utilities/Constants.dart';

var log = Logger();
class CityFilterScreen extends StatefulWidget {
  static const String cityFilterScreenId = '/city_filter_screen';
  final String userToken;
  final String countryCode;
  const CityFilterScreen({Key? key, required this.userToken, required this.countryCode}) : super(key: key);

  @override
  State<CityFilterScreen> createState() => _CityFilterScreenState();
}

class _CityFilterScreenState extends State<CityFilterScreen> {
  late Future<List<CityResponse>> _citiesFuture;
  late List<CityResponse> _citiesResponse;
  final List<String> _citiesName = [];
  String _cityName = '';
  late int _cityId;
  @override
  initState() {
    super.initState();
    getCity(widget.countryCode);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: FutureBuilder(
              future: _citiesFuture,
              builder: (context,snapshot){
                if(snapshot.hasData){
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Center(
                          child: Container(
                            child: Text('Type city',
                              style: GoogleFonts.actor(
                                  fontSize: 30.0
                              ),
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.all(20.0),
                          child: Autocomplete<String>(
                            optionsBuilder: (TextEditingValue textEditingValue) {
                              if (textEditingValue.text == '') {
                                return const Iterable<String>.empty();
                              }
                              return _citiesName.where((String option) {
                                return option.toUpperCase().startsWith(textEditingValue.text.toUpperCase());
                              });
                            },
                            onSelected: (String selection) {
                              debugPrint('You just selected $selection');
                              setState(
                                      () {
                                        _cityName = selection;
                                        for (var element in _citiesResponse) {
                                          if(_cityName == element.cityName){
                                            _cityId = element.cityId;
                                          }
                                        }

                                  }
                              );
                            },
                          ),
                        ),
                        Visibility(
                          visible: _cityName != '' ? true : false,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => TagFilterScreen(userToken: widget.userToken, cityId: _cityId)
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
              }
          )
      ),
    );
  }

  Future<void> getCity(String countryCode) async {

    _citiesFuture =  CityController().getCitiesByCountryCode(countryCode,widget.userToken);
    _citiesResponse = await _citiesFuture;
    log.i('Initializing cities..');
    for (var element in _citiesResponse) {
      _citiesName.add(element.cityName);
    }
    log.i(_citiesResponse);
    log.i('END - CityFilterScreen - getCities');
  }
}
