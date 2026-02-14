import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:logger/logger.dart';

import '../controller/CountryController.dart';
import '../payload/response/CountryResponse.dart';
import 'city_filter_screen.dart';

var log = Logger();
class CreatePackageCountryScreen extends StatefulWidget {
  static const String createPackageCountryScreenId = '/create_package_country_screen';
  final String userToken;
  const CreatePackageCountryScreen({Key? key, required this.userToken}) : super(key: key);

  @override
  State<CreatePackageCountryScreen> createState() => _CreatePackageCountryScreenState();
}

class _CreatePackageCountryScreenState extends State<CreatePackageCountryScreen> {
  late Future<List<CountryResponse>> _countriesFuture;
  late List<CountryResponse> _countriesResponse;
  List<String> _countriesName = [];
  String _countryName = '';
  late String _countryCode;

  @override
  initState(){
    super.initState();
    getCountries();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
          child: FutureBuilder(
              future: _countriesFuture,
              builder: (context,snapshot){
                if(snapshot.hasData){
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        Center(
                          child: Container(
                            child: Text('Type country',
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
                              return _countriesName.where((String option) {
                                return option.toUpperCase().startsWith(textEditingValue.text.toUpperCase());
                              });
                            },
                            onSelected: (String selection) {
                              debugPrint('You just selected $selection');
                              setState(
                                      () {
                                    _countryName = selection;
                                    for (var element in _countriesResponse) {
                                      if(_countryName == element.countryName){
                                        _countryCode = element.countryCode;
                                        log.i('CountryId = $_countryCode');
                                      }
                                    }

                                  }
                              );
                            },
                          ),
                        ),
                        Visibility(
                          visible: _countryName != '' ? true : false,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (context) => CityFilterScreen(userToken: widget.userToken, countryCode: _countryCode,)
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
                  log.i(snapshot.error);
                }
                return const Center(
                    child: CircularProgressIndicator()
                );
              }
          )
      ),
    );
  }

  Future<void> getCountries() async {
    log.i('START - CountryFilterScreen - getCountries');
    _countriesFuture = CountryController().getAllCountries(widget.userToken);
    _countriesResponse = await _countriesFuture;
    for (var element in _countriesResponse) {
      log.i('Initializing cities..');
      _countriesName.add(element.countryName);
    }
    log.i('END - CountryFilterScreen - getCountries');
  }
}
