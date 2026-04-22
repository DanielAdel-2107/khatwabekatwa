import 'package:khatwabekatwa/app/my_app.dart';
import 'package:flutter/material.dart';
import 'package:khatwabekatwa/main.dart';

showSnackBar({required String title}) {
  ScaffoldMessenger.of(navigatorKey.currentState!.context).showSnackBar(
    SnackBar(
      content: Text(title),
    ),
  );
}
