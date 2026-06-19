import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class TwitterPage extends StatefulWidget {
  const TwitterPage({super.key});

  @override
  State<TwitterPage> createState() => _TwitterPageState();
}

class _TwitterPageState extends State<TwitterPage> {
  bool activar = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0XFF1DA1F2),
      body: Center(
        child: ZoomOut(
          animate: activar,
          from: 30,
          duration: const Duration(seconds: 1),
          child: const FaIcon(
            FontAwesomeIcons.xTwitter,
            color: Colors.white,
            size: 40,
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          activar = !activar;

          setState(() {});
        },
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
        child: FaIcon(FontAwesomeIcons.play),
      ),
    );
  }
}
