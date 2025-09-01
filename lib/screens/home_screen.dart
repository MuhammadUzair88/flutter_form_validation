import 'package:flutter/material.dart';

// ignore: camel_case_types
class homescreen extends StatefulWidget {
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

// ignore: camel_case_types
class _homescreenState extends State<homescreen> {
  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.indigo),
      body: Form(
        key: formKey,
        child: Column(
          spacing: 20,
          children: [
            TextFormField(
              controller: name,
              decoration: InputDecoration(hintText: "Name"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please Enter Your Name";
                }
                return null;
              },
            ),

            TextFormField(
              controller: phone,
              decoration: InputDecoration(hintText: "Phone"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please Enter Your phone";
                }
                if (value.length < 11) {
                  return 'MInimum length must be 11';
                }
                return null;
              },
            ),
            TextFormField(
              controller: email,
              decoration: InputDecoration(hintText: "Email"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please Enter Your Email";
                }
                if (!value.contains("@")) {
                  return "ENter a valid Email";
                }
                return null;
              },
            ),
            TextFormField(
              controller: password,
              decoration: InputDecoration(hintText: "Password"),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Please Enter Your Password";
                }
                return null;
              },
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  print('Name:${name.text}');
                  print('phone:${phone.text}');
                  print('Name:${email.text}');
                  print('Name:${password.text}');
                }
              },
              child: Text("Register"),
            ),
          ],
        ),
      ),
    );
  }
}
