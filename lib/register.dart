import 'package:flutter/material.dart';
import 'dataClasses.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _pwdController = TextEditingController();

  String errorMsg = '';

  userData? findUser;

  bool checkUser(String email) {
    try {
      findUser = user.users.firstWhere(
        (e) => e.emailID == email,
      );
      return true;
    }
    catch (_) {
      findUser = null;
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.secondary,
        title: const Text('Register'),
        centerTitle: true,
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
                      labelText: 'Email Address',
                  ),
                  controller: _emailController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your Email ID!';
                    }
                    if (checkUser(value)) {
                      return 'Email ID already exists, please choose another Email ID!';
                    }
                    return null;
                  },
                ),
        
                const SizedBox(height: 20,),
        
                TextFormField(
                  obscureText: true,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                      labelText: 'Password',
                  ),
                  controller: _pwdController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your password!';
                    }
                    return null;
                  },
                ),
        
                const SizedBox(height: 20,),
        
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      String _email = _emailController.text;
                      String _pwd = _pwdController.text;
        
                      final userData newUser = userData(emailID: _email, pwd: _pwd);
        
                      user.users.add(newUser);

                      await userStorage.saveUsers();
        
                      Navigator.pushNamed(context, 'homePage', arguments: _email);
                    }
                  },
                  child: const Text('Register'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}