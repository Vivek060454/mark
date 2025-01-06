import 'package:flutter/material.dart';
import 'package:mark_app/widgets/custom_appBar.dart';

class ConnectHubScreen extends StatefulWidget {
  const ConnectHubScreen({super.key});

  @override
  State<ConnectHubScreen> createState() => _ConnectHubScreenState();
}

class _ConnectHubScreenState extends State<ConnectHubScreen> {
  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: "Connect Hub Screen",
      ),
      body: Center(child: Text("WELCOME CONNECT HUB SCREEN")),
    );
  }
}
