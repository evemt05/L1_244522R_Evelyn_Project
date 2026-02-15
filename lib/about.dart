import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'bottomNavBar.dart';
import 'feedbackForm.dart';

class AboutPage extends StatelessWidget {
  final String emailID;

  final String phoneNo = '06592702289';

  const AboutPage({super.key, required this.emailID});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('About Us'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
      ),
      body: SingleChildScrollView(
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const ListTile(
                textColor: Color.fromRGBO(71, 27, 23, 1.0),
                title: Text('About QueueReserve'),
                subtitle: Text("This app, QueueReserve, hopes to help users reserve for a table beforehand, especially during peak hours."),
              ),

              Divider(thickness: 1, color: Theme.of(context).colorScheme.secondary,),

              const ListTile(
                textColor: Color.fromRGBO(71, 27, 23, 1.0),
                title: Text('Company'),
                subtitle: Text("We, SkillSpark, aims to develop various mobile applications to improve everyone's life."),
              ),

              Divider(thickness: 1, color: Theme.of(context).colorScheme.secondary,),

              const ListTile(
                textColor: Color.fromRGBO(71, 27, 23, 1.0),
                title: Text('Developer'),
                subtitle: Text("Evelyn, who is in-charge of developing QueueReserve, aims to improve this app based on feedback given from users."),
              ),

              Divider(thickness: 1, color: Theme.of(context).colorScheme.secondary,),

              ListTile(
                title: const Text('Call Us'),
                subtitle: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () async {
                    FlutterPhoneDirectCaller.callNumber(phoneNo);
                  },
                  child: const Text('Phone: +65 9270 2289'),
                ),
              ),

              Divider(thickness: 1, color: Theme.of(context).colorScheme.secondary,),

              ListTile(
                title: const Text('Email to Us'),
                subtitle: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  child: const Text('evelynyong200@gmail.com'),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => FeedbackForm(emailID: emailID)));
                  },
                ),
              ),

              Divider(thickness: 1, color: Theme.of(context).colorScheme.secondary,),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 0,
        onTabTapped: (index) {
          // Handle the navigation based on the index
          switch (index) {
            case 0:
              // Currently on the about page
              break;

            case 1:
              // Navigate to the search page
              Navigator.pushNamed(context, 'searchPage', arguments: emailID);
              break;

            case 2:
              // Navigate to the homepage
              Navigator.pushNamed(context, 'homePage', arguments: emailID);
              break;

            case 3:
            // Navigate to the user's reservations
            Navigator.pushNamed(context, 'userReservation', arguments: emailID);
            break;

            case 4:
              // Navigate to the profile page
              Navigator.pushNamed(context, 'profilePage', arguments: emailID);
              break;
          }
        },
      ),
    );
  }
}