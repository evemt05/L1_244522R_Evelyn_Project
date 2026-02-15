import 'package:flutter/material.dart';
import 'bottomNavBar.dart';
import 'dataClasses.dart';
import 'reservationDetailsPage.dart';

class UserReservationPage extends StatelessWidget {
  final String email;

  const UserReservationPage({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    final userRes = userReservation.reservations.where((r) => r.userEmail == email).toList();

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: const Text('Reservations'),
      ),
      body: Padding(
        padding: const EdgeInsets.only(
        left: 10,
        right: 10,
        top: 10,
        bottom: kBottomNavigationBarHeight,
        ),
        child: userRes.isEmpty ? const Center(child: Text('No reservations')) : ListView.separated(
          itemCount: userRes.length,
          itemBuilder: (BuildContext context, int index) {
            final r = userRes[index];

            return ListTile(
              onTap: () {
                final restaurant = restaurantLists.firstWhere((rest) => rest.id == r.restaurantId);
                Navigator.push(context, MaterialPageRoute(builder: (_) => ReservationDetailsPage(email: email, restaurant: restaurant)));
              },
              leading: Text(
                '${r.queueNo}',
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                  color: Color.fromRGBO(71, 27, 23, 1.0),
                ),
              ),
              title: Text(
                r.restTitle,
                style: const TextStyle(
                  color: Color.fromRGBO(71, 27, 23, 1.0),
                ),
              ),
              subtitle: Text(
                'Number of people: ${r.pax}',
                style: const TextStyle(
                  color: Color.fromRGBO(71, 27, 23, 1.0),
                ),
              ),
            );
          },
          separatorBuilder: (BuildContext context, int index) => const Padding(padding: EdgeInsets.all(5),),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 3,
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
              // Navigator to the homepage
              Navigator.pushNamed(context, 'homePage', arguments: email);
              break;

            case 3:
            // Currently on the user's reservations
            break;

            case 4:
              // Navigate to the profile page
              Navigator.pushNamed(context, 'profilePage', arguments: email);
              break;
          }
        },
      )
    );
  }
}