import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PRONATEC',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
      ),
      home: const MyHomePage(title: 'Receita de cuscuz cearense'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepOrangeAccent,

        title: Text(
          title,
          textAlign: TextAlign.start,
          style: TextStyle(
            height: 500,
            fontWeight: FontWeight.w900,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
      ),

      body: Container(
        margin: EdgeInsets.only(top: 10, left: 8, right: 8),
        child: Column(
          children: [
            ClipRRect(
              child: Image.asset('img/cuscuz.jpeg'),
              borderRadius: BorderRadius.circular(20),
            ),
            Container(
              margin: EdgeInsets.only(top: 25),
              child: Text(
                "Cuscuz cearense",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 10, right: 10, top: 40),
              child: Text(
                textAlign: TextAlign.center,
                "Um prato feito á base de farinha de milho, arroz, ou mandioca. Salgado elevamente umedecida, a massa é posta a margarina para incorporar o tempero. Seu cuzemento se dá pela infusão a vapor",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, size: 15, color: Colors.orange),
                      Icon(Icons.star, size: 15, color: Colors.orange),
                      Icon(Icons.star, size: 15, color: Colors.orange),
                      Icon(Icons.star, size: 15, color: Colors.orange),
                      Icon(Icons.star_border_outlined, size: 15),
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        "170 Opiniões",
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 165),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        Icon(Icons.timer),
                        Text("Preparo"),
                        Text("5 min"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.timer),
                        Text("Tempo"),
                        Text("15 min"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.timer),
                        Text("Porções"),
                        Text("3 - 4"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
