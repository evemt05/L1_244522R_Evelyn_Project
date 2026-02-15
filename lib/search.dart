import 'package:flutter/material.dart';
import 'bottomNavBar.dart';
import 'dataClasses.dart';
import 'menuPage.dart';

class SearchPage extends StatefulWidget {
  final String emailiD;

  const SearchPage({super.key,required this.emailiD});

  @override
  State<SearchPage> createState() => _SearchPageState(emailiD);
}

class _SearchPageState extends State<SearchPage> {
  final String email;
  _SearchPageState(this.email);

  String searchText = '';

  @override
  Widget build(BuildContext context) {
    List<restaurantData> filteredRestaurants = restaurantLists.where((restaurant) => restaurant.title.toLowerCase().contains(searchText.toLowerCase())).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: const Text('Search Restaurant'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchText = value;
                });
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  ),
                  labelText: 'Search Restaurant',
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredRestaurants.length,
              itemBuilder: (context, index) {
                restaurantData r = filteredRestaurants[index];

                return ListTile(
                  textColor: const Color.fromRGBO(71, 27, 23, 1.0),
                  title: Text(r.title),
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => MenuPage(email: email, restaurant: r,)));
                  },
                );
              }
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 1,
        onTabTapped: (index) {
          // Handle the navigation based on the index
          switch (index) {
            case 0:
              // Navigate to the about page
              Navigator.pushNamed(context, 'aboutPage', arguments: email);
              break;

            case 1:
              // Currently on the search page
              break;

            case 2:
              // Navigate to the homepage
              Navigator.pushNamed(context, 'homePage', arguments: email);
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