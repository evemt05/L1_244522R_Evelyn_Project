import 'package:flutter/material.dart';
import 'dataClasses.dart';

class ReservationDetailsPage extends StatefulWidget {
  final String email;
  final restaurantData restaurant;

  const ReservationDetailsPage({super.key, required this.email, required this.restaurant});

  @override
  State<ReservationDetailsPage> createState() => _ReservationDetailsPageState();
}

class _ReservationDetailsPageState extends State<ReservationDetailsPage> {

  List<reservation> _restReserveLists = [];

  reservation? _userReservations;

  int? _restSmallestQ;
  int? _restLatestQ;

  @override
  void initState() {
    super.initState();
    _loadReservations();
  }

  Future<void> _loadReservations() async {
    await reservationStorage.loadAllReservations();

    final rid = widget.restaurant.id;

    // Filter all reservations for the selected restaurant
    final restReserve = userReservation.reservations.where((r) => r.restaurantId == rid).toList();

    int? currentQ;
    int? latestQ;

    if (restReserve.isNotEmpty) {
      final qNo = restReserve.map((r) => r.queueNo).toList()..sort();

      currentQ = qNo.first;
      latestQ = qNo.last;
    }

    // Find the current logged in user's reservations for the selected restaurant
    final userReserve = restReserve.where((r) => r.userEmail == widget.email).toList();

    reservation? userQueueNo;

    if (userReserve.isNotEmpty) {
      // If there are multiple reservations, show the latest queue no.
      userReserve.sort((a, b) => a.queueNo.compareTo(b.queueNo));

      userQueueNo = userReserve.last;
    }

    if (!mounted) return;

    setState(() {
      _restReserveLists = restReserve;
      _restSmallestQ = currentQ;
      _restLatestQ = latestQ;
      _userReservations = userQueueNo;
    });
  }

  @override
  Widget build(BuildContext context) {
    final title = widget.restaurant.title;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        centerTitle: true,
        title: Text('Queue Details for $title'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              // Restaurant Queue Details
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Text(
                        'Current Queue No.',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                          
                      const SizedBox(height: 5,),
                          
                      Text(
                        _restSmallestQ?.toString() ?? 'No queue yet',
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),
                          
                      const SizedBox(height: 10,),
                          
                      const Text(
                        'People in Queue',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                          
                      const SizedBox(height: 5,),
                          
                      Text(
                        _restReserveLists.length.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20,),
        
              // User's Queue Details
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    children: [
                      const Text(
                        'Your Queue No.',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                        ),
                      ),
                          
                      const SizedBox(height: 5,),
                          
                      if (_userReservations == null)
                        const Text('You have no reservations for this restaurant!')
                      else ...[
                        Text(
                          _userReservations!.queueNo.toString(),
                          style: const TextStyle(
                          fontSize: 20,
                        ),
                        ),
                      ]
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}