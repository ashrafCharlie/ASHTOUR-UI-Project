import 'package:flutter/material.dart';
import 'package:travel_and_hotel_booking_ui/features/home/presentation/screens/home_screen.dart';

void main() {
  runApp(const AshTourApp());
}

class AshTourApp extends StatelessWidget {
  const AshTourApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "ASHTOUR",
      home: HomeScreen(),
    );
  }
}