import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:project/currency/currency_conversion.dart';
import 'package:project/login/loginprovider.dart';
import 'package:project/signup/signupprovider.dart';
import 'package:provider/provider.dart';
import 'welcomepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: 'AIzaSyDkhCnQsTXmuvveX6xMvHKPYe8kVW5K3DI',
      appId: '1:1081136600766:android:cc9075112cd039b09b70ef',
      messagingSenderId: '1081136600766',
      projectId: 'currenseeapp-5819a',
    ),
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SignupProvider()),
        ChangeNotifierProvider(create: (_) => LoginProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Currency Converter',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        home: AnimatedSplashScreen(
          splash: 'assets/welcome_image.png',
          nextScreen: StreamBuilder(
            stream: FirebaseAuth.instance.authStateChanges(),
            builder:(context,usrsnp)
            {
              if(usrsnp.hasData){
                return  CurrencyConversionPage();
              }
              else{
                return WelcomePage();
              }
            },
          ),
          duration: 2000,
          splashTransition:SplashTransition.fadeTransition,
          backgroundColor: Colors.lightBlueAccent,
        ),
      ),
    );
  }
}
