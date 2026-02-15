import 'package:flutter/material.dart';
import 'dataClasses.dart';
import 'login.dart';
import 'homepage.dart';
import 'profile.dart';
import 'about.dart';
import 'userReservationPage.dart';
import 'search.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await userStorage.loadUsers();
  await reservationStorage.loadAllReservations();
  await queueStorage.loadAllQueues();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          // Mafuyu - Color.fromRGBO(136, 136, 204, 1.0),
          // Kanade - Color.fromRGBO(187, 102, 136, 1.0),
          // Mizuki - Color.fromRGBO(221, 170, 204, 1.0),
          // Ena - Color.fromRGBO(204, 170, 136, 1.0),
          // Kanade bg, Mizuki txt
          // Ena bg, Kanade txt

          // Yanfei - Color.fromRGBO(71, 27, 23, 1.0),
          primary: const Color.fromRGBO(136, 136, 204, 1.0),
          secondary: const Color.fromRGBO(71, 27, 23, 1.0),
        ),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        'homePage': (context) {
          String emailID = ModalRoute.of(context)!.settings.arguments as String;
          return HomePage(emailID: emailID);
        },
        'profilePage': (context) {
          String emailID = ModalRoute.of(context)!.settings.arguments as String;
          return ProfilePage(emailID: emailID);
        },
        'aboutPage': (context) {
          String emailID = ModalRoute.of(context)!.settings.arguments as String;
          return AboutPage(emailID: emailID);
        },
        'userReservation': (context) {
          String emailID = ModalRoute.of(context)!.settings.arguments as String;
          return UserReservationPage(email: emailID);
        },
        'searchPage': (context) {
          String emailID = ModalRoute.of(context)!.settings.arguments as String;
          return SearchPage(emailiD: emailID);
        },
      },
    );
  }
}