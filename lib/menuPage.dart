import 'package:flutter/material.dart';
import 'dataClasses.dart';
import 'reservationPage.dart';

class MenuPage extends StatelessWidget {
  final String email;
  final restaurantData restaurant;

  const MenuPage({super.key, required this.email, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text(restaurant.title),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            pinned: false,
            expandedHeight: 100,
            flexibleSpace: FlexibleSpaceBar(
              background: Image.asset(
                restaurant.bannerImg,
                fit: BoxFit.cover,
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.all(10),
            sliver: SliverGrid(
              // Layout
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 1.0,
              ),

              // Build each menu item
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final menuItem = restaurant.menu[index];

                  return Card(
                    child: Column(
                      children: [
                        Expanded(
                          child: Image.asset(
                            menuItem.itemImg,
                            fit: BoxFit.cover,
                          ),
                        ),

                        Text(
                          menuItem.name,
                          textAlign: TextAlign.center,
                        ),

                        if (menuItem.price != null)
                          Text(
                            '\$${menuItem.price!.toStringAsFixed(2)}',
                          ),
                      ],
                    ),
                  );
                },
                childCount: restaurant.menu.length,
              ),
              // 
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(height: 90,),
          ),
        ]
      ),
      bottomNavigationBar: BottomAppBar(
        // elevation: 0,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Theme.of(context).colorScheme.secondary,
            ),
            onPressed: () {
              // Navigate to the reservation page
              Navigator.push(context, MaterialPageRoute(builder: (_) => ReservationForm(email: email, restaurant: restaurant)));
            },
            label: const Text('Reserve'),
            icon: const Icon(Icons.table_bar),
          ),
        ),
      ),
    );
  }
}