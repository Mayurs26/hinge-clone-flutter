import 'package:flutter/material.dart';

void showMatch(BuildContext context, String name) {
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("It's a Match!"),
          content: Text("You liked $name"),
          actions: [
            TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text("Continue"))
          ],
        );
      });
}
