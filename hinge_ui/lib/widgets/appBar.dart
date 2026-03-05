import 'package:flutter/material.dart';

PreferredSizeWidget hingeAppBar() {
  return AppBar(
    backgroundColor: Colors.white,
    elevation: 0,
    title: const Text(
      "Discover",
      style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
    ),
    centerTitle: true,
  );
}
