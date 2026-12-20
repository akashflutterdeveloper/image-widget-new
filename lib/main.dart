import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Example"),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 15,
          children: [
            SizedBox(width: double.infinity),
            Text("Assets Image Example", style: TextStyle(fontSize: 25)),
            Image(
              image: AssetImage("assets/images/windows flutter.jpg"),
              height: 300,
              width: 300,
              fit: BoxFit.contain,
              alignment: Alignment.topLeft,
            ),
            Text("NetWork Image Example", style: TextStyle(fontSize: 25)),
            Image(
              image: NetworkImage(
                "https://static.vecteezy.com/system/resources/thumbnails/054/876/032/small/mirror-image-snow-capped-mountain-peaks-reflected-in-pristine-lake-free-photo.jpg",
              ),
              height: 300,
              width: 300,
              fit: BoxFit.contain,
              alignment: Alignment.topLeft,
              color: const Color.fromARGB(255, 251, 2, 2),
              colorBlendMode: BlendMode.color,

              //opacity: AlwaysStoppedAnimation(0.1),
            ),
          ],
        ),
      ),
    );
  }
}
