import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';
import 'package:riding_app/application/lat_lng.dart';

import 'application/app_state.dart';
import 'application/error_string.dart';
import 'application/sign_up_business_logic.dart';
import 'application/user_provider.dart';
import 'firebase_options.dart';
import 'infrastructure/services/auth.dart';
import 'presentation/view/splash_screen/splash_view.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  if(Platform.isAndroid) {
    AndroidGoogleMapsFlutter.useAndroidViewSurface = true;
  }
  runApp(MultiProvider(providers: [
    ChangeNotifierProvider(create: (context) => UserProvider()),
    ChangeNotifierProvider(create: (context) => ErrorString()),
    ChangeNotifierProvider(create: (context) => SignUpBusinessLogic()),
    ChangeNotifierProvider(create: (context) => LocationProvider()),
    ChangeNotifierProvider(create: (context) => AppState()),
    ChangeNotifierProvider(
      create: (_) => AuthServices.instance(),
    ),
    StreamProvider(
      create: (context) => context.read<AuthServices>().authState,
      initialData: AuthServices.instance().authState,
    )
  ], child: const MyApp()));

}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // This widget is the root of your application.
  @override
  void initState() {
    FirebaseAuth.instance.signInAnonymously();

    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Okab Rider',
        theme: ThemeData(fontFamily: "Poppins",
        scaffoldBackgroundColor: Colors.white),
        home: const SplashView());
  }
}
