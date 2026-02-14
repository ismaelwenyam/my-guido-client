import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:my_guido/payload/request/PackageCreationRequest.dart';
import 'package:my_guido/payload/request/PackageRequest.dart';
import 'package:my_guido/screens/camera_screen.dart';
import 'package:my_guido/screens/city_filter_screen.dart';
import 'package:my_guido/screens/country_filter_screen.dart';
import 'package:my_guido/screens/create_package_coordinate_screen.dart';
import 'package:my_guido/screens/create_package_cost_screen.dart';
import 'package:my_guido/screens/create_package_country_screen.dart';
import 'package:my_guido/screens/create_package_description_screen.dart';
import 'package:my_guido/screens/create_package_recap_screen.dart';
import 'package:my_guido/screens/create_package_tag_screen.dart';
import 'package:my_guido/screens/create_package_title_screen.dart';
import 'package:my_guido/screens/package_screen.dart';
import 'package:my_guido/screens/search_type_screen.dart';
import 'package:my_guido/screens/tag_filter_screen.dart';
import 'package:my_guido/screens/package_navigation_screen.dart';
import 'package:my_guido/screens/package_preview_screen.dart';
import 'package:my_guido/screens/register_screen_one.dart';
import 'package:my_guido/screens/register_screen_two.dart';
import 'package:my_guido/screens/sign_in_screen.dart';
import 'package:my_guido/screens/user_profile_screen.dart';
import 'package:my_guido/screens/welcome_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final cameras = await availableCameras();
  runApp(
      MyApp(cameras: cameras)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key, required this.cameras}) : super(key: key);
  final List<CameraDescription> cameras;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: Colors.white,
      initialRoute: WelcomeScreen.welcomeScreenId,
      routes: {
        WelcomeScreen.welcomeScreenId : (context) => WelcomeScreen(),
        RegisterScreenOne.registerScreenOneId : (context) => RegisterScreenOne(),
        RegisterScreenTwo.registerScreenTwoId : (context) => RegisterScreenTwo(email: '',password: ''),
        SignInScreen.signInScreenId : (context) => SignInScreen(),
        CountryFilterScreen.countryFilterScreenId : (context) => CountryFilterScreen(userToken: ''),
        CityFilterScreen.cityFilterScreenId: (context) => CityFilterScreen(userToken: '',countryCode: ''),
        TagFilterScreen.packageFilterScreenId: (context) => TagFilterScreen(userToken: '', cityId: 0),
        PackageScreen.packageScreenId: (context) => PackageScreen(userToken: '', packageRequest: PackageResquest(cityId: 0, tags: [])),
        SearchTypeScreen.searchTypeScreenId: (context) => SearchTypeScreen(userToken: '',),
        PackagePreviewScreen.packagePreviewScreenId: (context) => PackagePreviewScreen(ratingCount: 0,averageRating: 0.0, image: '', title: '', description: '', coordinates: [], packageId: 0, userToken: '',),
        PackageNavigationScreen.packageNavigationScreenId : (context) => PackageNavigationScreen(coordinates: [], isBookmarked: false, packageId: 0, userToken: '',),
        CameraScreen.cameraScreenId: (context) => CameraScreen(cameras: cameras, mediaTaked: () {},),
        CreatePackageCountryScreen.createPackageCountryScreenId: (context) => CreatePackageCountryScreen(userToken: ''),
        CreatePackageTagScreen.createPackageTagScreenId: (context) => CreatePackageTagScreen(cityId: 0, userToken: '',),
        CreatePackageTitleScreen.createPackageTitleScreenId: (context) => CreatePackageTitleScreen(packageCreationRequest: PackageCreationRequest(),),
        CreatePackageDescriptionScreen.createPackageDescriptionScreenId: (context) => CreatePackageDescriptionScreen(packageCreationRequest: PackageCreationRequest(),),
        CreatePackageCoordinateScreen.createPackageCoordinateScreenId: (context) => CreatePackageCoordinateScreen(packageCreationRequest: PackageCreationRequest(),),
        CreatePackageCostScreen.createPackageScreenId: (context) => CreatePackageCostScreen(packageCreationRequest: PackageCreationRequest(), files: [],),
        CreatePackageRecapScreen.createPackageRecapScreenId: (context) => CreatePackageRecapScreen(packageCreationRequest: PackageCreationRequest(), files: [],),
        UserProfileScreen.userProfileScreenId: (context) => UserProfileScreen(username: '',userImage: '',)
        },

    );
  }
}

