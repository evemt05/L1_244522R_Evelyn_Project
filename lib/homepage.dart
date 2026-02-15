import 'package:flutter/material.dart';
import 'bottomNavBar.dart';
import 'dataClasses.dart';
import 'menuPage.dart';

class HomePage extends StatefulWidget {
  final String emailID;

  const HomePage({super.key, required this.emailID});

  @override
  State<HomePage> createState() => _HomePageState(emailID);
}

class _HomePageState extends State<HomePage> {
  final String email;
  _HomePageState(this.email);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: const Text('Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
        left: 5,
        right: 5,
        top: 5,
        bottom: kBottomNavigationBarHeight,
        ),
        child: ListView.separated(
            itemCount: restaurantLists.length,
            itemBuilder: (BuildContext context, int index) {
              final restaurant = restaurantLists[index];

              return Card(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Image(
                      image: AssetImage('images/${restaurant.logo}'),
                      width: 150,
                      height: 120,
                      fit: BoxFit.contain,
                    ),

                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          restaurant.title,
                        ),
                      ],
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        foregroundColor: Theme.of(context).colorScheme.secondary,
                      ),
                      onPressed: () {
                        // Navigate to the menu page of the selected restaurant
                        Navigator.push(context, MaterialPageRoute(builder: (_) => MenuPage(email: email, restaurant: restaurant)));
                      },
                      child: const Text('View Menu'),
                    ),
                  ],
                ),
              );
            },
            separatorBuilder: (BuildContext context, int index) => const Padding(padding: EdgeInsets.all(5),),
          ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 2,
        onTabTapped: (index) {
          // Handle the navigation based on the index
          switch (index) {
            case 0:
              // Navigate to the about page
              Navigator.pushNamed(context, 'aboutPage', arguments: email);
              break;

            case 1:
              // Navigate to the search page
              Navigator.pushNamed(context, 'searchPage', arguments: email);
              break;

            case 2:
              // Currently on the homepage
              break;

            case 3:
            // Navigate to the user's reservations
            Navigator.pushNamed(context, 'userReservation', arguments: email);
            break;

            case 4:
              // Navigate to the profile page
              Navigator.pushNamed(context, 'profilePage', arguments: email);
              break;
          }
        },
      ),
    );
  }
}