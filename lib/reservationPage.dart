import 'package:flutter/material.dart';
import 'userReservationPage.dart';
import 'dataClasses.dart';

class ReservationForm extends StatefulWidget {
  final String email;
  final restaurantData restaurant;

  const ReservationForm({super.key, required this.email, required this.restaurant});

  @override
  State<ReservationForm> createState() => _ReservationFormState(email, restaurant);
}

class _ReservationFormState extends State<ReservationForm> {
  final String email;
  final restaurantData restaurant;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _remarksController = TextEditingController();

  int _pax = 1;

  _ReservationFormState(this.email, this.restaurant);

  int nextQ(String rid) {
    final existingQ = userReservation.reservations.where((r) => r.restaurantId == rid).map((r) => r.queueNo).toList();

    if (existingQ.isEmpty) {
      return 1;
    }

    existingQ.sort();
    return existingQ.last + 1;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text('Reserving for ${restaurant.title}'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Container(
            width: 500,
            height: 500,
            padding: const EdgeInsets.all(10),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Title
                TextFormField(
                  initialValue: restaurant.title,
                  enabled: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Restaurant',
                  ),
                ),

                // Pax
                DropdownButtonFormField<int>(
                  value: _pax,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Number of People',
                  ),
                  items: List.generate(
                    10,
                    (i) => DropdownMenuItem(
                      value: i + 1,
                      child: Text('${i+1}'),
                    ),
                  ),
                  onChanged: (v) => setState(() => _pax = v ?? 1),
                ),

                const SizedBox(height: 10,),

                // Remarks
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Remarks',
                  ),
                  controller: _remarksController,
                ),

                const SizedBox(height: 10,),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      final queueNo = nextQ(restaurant.id);

                      String _remarks = _remarksController.text;

                      final reservation newReservation = reservation(restaurantId: restaurant.id, userEmail: email, restTitle: restaurant.title, pax: _pax, remarks: _remarks.trim(), queueNo: queueNo);

                      userReservation.reservations.add(newReservation);

                      await reservationStorage.saveAllReservations();

                      await showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Success'),
                          content: const Text('You are now on the queueing list!'),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('OK'),
                            ),

                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                                Navigator.push(context, MaterialPageRoute(builder: (_) => UserReservationPage(email: email)),
                                );
                              },
                              child: const Text('View Queue Number'),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  child: const Text('Book Reservation'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}