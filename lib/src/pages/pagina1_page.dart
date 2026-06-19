import 'package:animate_do/animate_do.dart';
import 'package:animate_do_app/src/pages/navigation_page.dart';
import 'package:animate_do_app/src/pages/twitter_page.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class Pagina1Page extends StatelessWidget {
  const Pagina1Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const FadeIn(
          duration: Duration(milliseconds: 500),
          child: Text('Animate_do'),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                CupertinoPageRoute(builder: (context) => TwitterPage()),
              );
            },
            icon: FaIcon(FontAwesomeIcons.xTwitter),
          ),
          SlideInLeft(
            from: 100,
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  CupertinoPageRoute(builder: (context) => Pagina1Page()),
                );
              },
              icon: FaIcon(FontAwesomeIcons.arrowRight),
            ),
          ),
        ],
      ),
      floatingActionButton: ElasticInRight(
        child: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              CupertinoPageRoute(builder: (context) => NavigationPage()),
            );
          },
          foregroundColor: Colors.white,
          backgroundColor: Colors.blueAccent,
          child: FaIcon(FontAwesomeIcons.play),
        ),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const ElasticIn(
              delay: Duration(milliseconds: 1110),
              child: Icon(Icons.new_releases, color: Colors.blue, size: 40),
            ),

            const FadeInDown(
              delay: Duration(milliseconds: 200),
              child: Text(
                'Titulo',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.w200),
              ),
            ),

            const FadeInDown(
              delay: Duration(milliseconds: 800),
              child: Text(
                'Soy un texto pequeño',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.normal),
              ),
            ),

            FadeInLeft(
              delay: Duration(milliseconds: 1100),
              child: Container(width: 220, height: 2, color: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }
}
