import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:review_projuct/Login.dart';
import 'models.dart';


class SignupPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  SignupPage({super.key});

  void signup(BuildContext context) async{
    var box = await Hive.openBox<User>('_mybox');

    final user = User(
      name: nameController.text.trim(),
      password: passController.text.trim(),
    );

    box.add(user);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Signup successful!")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Signup")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Name",
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: passController,
              obscureText: true,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Password",
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => signup(context),
              child: Text("Signup"),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => LoginPage()),
                );
              },
              child: Text("Already have an account? Login"),
            )
          ],
        ),
      ),
    );
  }
}
