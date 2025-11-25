import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:review_projuct/Home.dart';
import 'models.dart';


class LoginPage extends StatelessWidget {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passController = TextEditingController();

  LoginPage({super.key});

  void login(BuildContext context) {
    final box = Hive.box<User>('_mybox');

    String name = nameController.text.trim();
    String password = passController.text.trim();

    bool found = false;

    for (var user in box.values) {
      if (user.name == name && user.password == password) {
        found = true;
        break;
      }
    }

    if (found) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage(username: name)),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Invalid username or password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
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
              onPressed: () => login(context),
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}
