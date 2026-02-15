import 'package:flutter/material.dart';
import 'bottomNavBar.dart';
import 'dataClasses.dart';
import 'login.dart';

class ProfilePage extends StatefulWidget {
  final String emailID;

  const ProfilePage({super.key, required this.emailID});

  @override
  State<ProfilePage> createState() => _ProfilePageState(emailID);
}

class _ProfilePageState extends State<ProfilePage> {
  final String email;
  _ProfilePageState(this.email);

  final _formKey = GlobalKey<FormState>();

  String _email = '';
  String _pwd = '';

  late userData findUser;

  @override
  void initState() {
    super.initState();

    findUser = user.users.firstWhere(
      (e) => e.emailID == widget.emailID,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: const Text('Profile'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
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
                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                  ),
                  initialValue: findUser.emailID,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Email ID!';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _email = value!;
                  },
                ),
        
                const SizedBox(height: 10,),
        
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                  ),
                  initialValue: findUser.pwd,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password!';
                    }
                    return null;
                  },
                  onSaved: (value) {
                    _pwd = value!;
                  },
                ),
        
                const SizedBox(height: 10,),
        
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save();

                      final existingEmail = user.users.any(
                        (e) => e.emailID == _email && e != findUser,
                      );

                      if (existingEmail) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Email already exists!')),
                        );
                        return;
                      }

                      setState(() {
                        findUser.emailID = _email;
                        findUser.pwd = _pwd;
                      });

                      await userStorage.saveUsers();

                      ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Successfully updated!')),
                        );
                      
                    }
                  },
                  child: Text('Update'),
                ),
        
                const SizedBox(height: 10,),
        
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromRGBO(221, 34, 0, 1.0),
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context) => const LoginPage()));
                  },
                  child: const Text('Logout'),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigation(
        currentIndex: 4,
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
              // Navigate to the homepage
              Navigator.pushNamed(context, 'homePage', arguments: email);
              break;

            case 3:
            // Navigate to the user's reservations
            Navigator.pushNamed(context, 'userReservation', arguments: email);
            break;

            case 4:
              // Currently on the profile page
              break;
          }
        },
      ),
    );
  }
}