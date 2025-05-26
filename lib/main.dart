import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'Pages/nextpage.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, dynamic>> Data = [
    {
      "title": "FICTION",
      "movie": [
        "assets/images/f1.jpeg",
        "assets/images/f2.jpeg",
        "assets/images/f3.jpeg",
        "assets/images/f4.jpeg",
        "assets/images/f5.jpeg",
        "assets/images/f6.jpeg",
      ],
      "mn": ["GRAVITY", "TENET", "TRON", "INCEPTION", "KIN", "MATRIX"],
    },
    {
      "title": "PHILOSOPHY",
      "movie": [
        "assets/images/p1.jpeg",
        "assets/images/p2.jpeg",
        "assets/images/p3.jpeg",
        "assets/images/p4.jpeg",
        "assets/images/p5.jpeg",
        "assets/images/p6.jpeg",
      ],
      "mn": [
        "RANGOON",
        "DERRIDA",
        "ANOTHER EARTH",
        "WAKING LIFE",
        "THINKING THROUGH FLIM",
        "THINKING FLIM",
      ],
    },
    {
      "title": "DRAMA",
      "movie": [
        "assets/images/d1.jpeg",
        "assets/images/d2.jpeg",
        "assets/images/d3.jpeg",
        "assets/images/d4.jpeg",
        "assets/images/d5.jpeg",
        "assets/images/d6.jpeg",
      ],
      "mn": [
        "AMONG TIMES",
        "ENCOUNDER YAKINLASMA",
        "EPiK",
        "WRINKLE IN TIME",
        "AMONG TIMES",
        "THE STORY OF CASTLEROCK",
      ],
    },
    {
      "title": "HISTORY",
      "movie": [
        "assets/images/h1.jpeg",
        "assets/images/h2.jpeg",
        "assets/images/h3.jpeg",
        "assets/images/h4.jpeg",
        "assets/images/h5.jpeg",
        "assets/images/h6.jpeg",
      ],
      "mn": [
        "PANIPAT",
        "CHHAAVA",
        "FAREWELL",
        "ANNA KARENINA",
        "THE LORD OF THE RINGS",
        "GLADIATOR",
      ],
    },
    {
      "title": "HUMOUR",
      "movie": [
        "assets/images/hu1.jpeg",
        "assets/images/hu2.jpeg",
        "assets/images/hu3.jpeg",
        "assets/images/hu4.jpeg",
        "assets/images/hu5.jpeg",
        "assets/images/hu6.jpeg",
      ],
      "mn": [
        "FLIM SOURCING",
        "FUKREY",
        "REAL HERO",
        "THE HANGOVER",
        "THE JOHNSONS",
        "JACKASS THE MOVIE",
      ],
    },
    {
      "title": "ADVENTURE",
      "movie": [
        "assets/images/a1.jpeg",
        "assets/images/a2.jpeg",
        "assets/images/a3.jpeg",
        "assets/images/a4.jpeg",
        "assets/images/a5.jpeg",
        "assets/images/a6.jpeg",
      ],
      "mn": [
        "ARCHER",
        "AMAZON ADVANTURE",
        "JUMANJI",
        "THE JUNGLEBOOK",
        "THE AMAZING PANDA ADVENTURE",
        "THE ANCIENT ADVENTURE",
      ],
    },
    {
      "title": "POLITICS",
      "movie": [
        "assets/images/po1.jpeg",
        "assets/images/po2.jpeg",
        "assets/images/po3.jpeg",
        "assets/images/po4.jpeg",
        "assets/images/po5.jpeg",
        "assets/images/po6.jpeg",
      ],
      "mn": [
        "JAI BHIM",
        "DIRTY POLITICS",
        "WORLD WAR M",
        "BEYOND GAY THE POLITICS OF PRIDE",
        "KILL THE MESSENGER",
        "EMERGENCY",
      ],
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color.fromARGB(37, 233, 30, 98),
        appBar: AppBar(
          title: Text(
            "Gutenberg Project",
            style: TextStyle(color: Colors.blue),
          ),
        ),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 248, 248, 248),
                Color.fromARGB(255, 255, 214, 233),
              ],
              
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: ListView.builder(
            itemCount: Data.length,
            itemBuilder: (context, int a) {
              return Card(
                child: ListTile(
                  title: ShaderMask(
                    shaderCallback:
                        (bounds) => const LinearGradient(
                          colors: [Colors.pinkAccent, Colors.blue],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ).createShader(
                          Rect.fromLTWH(0, 0, bounds.width, bounds.height),
                        ),
                    child: Text(
                      Data[a]['title'],
                      style: const TextStyle(color: Colors.white, fontSize: 17),
                    ),
                  ),
                  leading: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.science),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AfterPage(user: Data[a]),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
