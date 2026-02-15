import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dataClasses.dart';

class FeedbackForm extends StatefulWidget {
  final String emailID;

  const FeedbackForm({super.key, required this.emailID});

  @override
  State<FeedbackForm> createState() => _FeedbackFormState(emailID);
}

class _FeedbackFormState extends State<FeedbackForm> {
  final String email;
  _FeedbackFormState(this.email);

  final _formKey = GlobalKey<FormState>();

  String companyEmail = 'evelynyong200@gmail.com';

  final TextEditingController _subjectController = TextEditingController();

  final TextEditingController _feedbackController = TextEditingController();

  late userData findUser;

  @override
  void initState() {
    super.initState();

    findUser = user.users.firstWhere(
      (e) => e.emailID == widget.emailID,
    );
  }

  Future<void> _sendFeedback() async {
    final subject = _subjectController.text.trim();
    final feedback = _feedbackController.text.trim();

    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: companyEmail,
      query: 'subject=$subject&body=$feedback',
    );

    if (!await launchUrl(emailUri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open mail app!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: true,
        centerTitle: true,
        title: const Text('Feedback Form'),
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
                  enabled: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                    labelText: 'From',
                  ),
                  initialValue: findUser.emailID,
                ),

                const SizedBox(height: 10,),

                TextFormField(
                  enabled: false,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                    labelText: 'To',
                  ),
                  initialValue: companyEmail,
                ),

                const SizedBox(height: 10,),

                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                    labelText: 'Subject',
                  ),
                  controller: _subjectController,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your subject!';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10,),

                TextFormField(
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      ),
                    labelText: 'Feedback',
                  ),
                  controller: _feedbackController,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your feedback!';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 10,),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).colorScheme.primary,
                    foregroundColor: Theme.of(context).colorScheme.secondary,
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      _sendFeedback();
                    }
                  },
                  child: const Text('Submit Feedback'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}