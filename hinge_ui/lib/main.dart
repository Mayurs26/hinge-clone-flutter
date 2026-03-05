import 'package:flutter/material.dart';
import 'widgets/profile_view.dart';
import 'utils/profiles_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
        debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  nextProfile() {
    setState(() => index++);
  }

  @override
  Widget build(BuildContext context) {
    if (index >= profiles.length) {
      return const Scaffold(body: Center(child: Text("No more profiles")));
    }

    return Scaffold(
      body: GestureDetector(
        onHorizontalDragEnd: (details) {
          if (details.primaryVelocity! > 0) {
            nextProfile(); // like
          } else {
            nextProfile(); // pass
          }
        },
        child: ProfileView(profile: profiles[index]),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton(
              backgroundColor: Colors.white,
              child: const Icon(Icons.close, color: Colors.black),
              onPressed: nextProfile),
          FloatingActionButton(
              backgroundColor: Colors.pink,
              child: const Icon(Icons.favorite),
              onPressed: nextProfile)
        ],
      ),
    );
  }
}
