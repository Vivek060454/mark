import 'package:flutter/material.dart';
import 'package:mark_app/widgets/custom_appBar.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: "Home Screen",
      ),
      body: Center(child: Text("WELCOME HOME SCREEN")),
    );
  }
}
