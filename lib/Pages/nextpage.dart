import 'package:flutter/material.dart';

class AfterPage extends StatelessWidget {
  final Map user;
  const AfterPage({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    List movie = List.from(user["movie"]);
    List mn = List.from(user["mn"]);

    return Scaffold(
      appBar: AppBar(
        title: Text(user["title"], style: TextStyle(color: Colors.blue)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          itemCount: movie.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
          ),
          itemBuilder: (context, int a) {
            return GestureDetector(
              onTap: () {
                showDialog(
                  context: context,
                  builder:
                      (_) => AlertDialog(
                        backgroundColor: const Color.fromARGB(
                          166,
                          255,
                          255,
                          255,
                        ),
                        contentPadding: EdgeInsets.zero,
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(height: 20),
                            Image.asset(movie[a], fit: BoxFit.cover),
                            const SizedBox(height: 10),
                            Text(
                              mn[a],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ElevatedButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Close'),
                            ),
                          ],
                        ),
                      ),
                );
              },
              child: Card(
                elevation: 3,
                child: GridTile(
                  child: Image.asset(movie[a], fit: BoxFit.cover),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
