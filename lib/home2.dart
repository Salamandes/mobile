import 'package:flutter/material.dart';


class Home2Screen extends StatelessWidget {
  const Home2Screen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home 2'),
        backgroundColor: Colors.black,
      ),
      body: Container(
        color: Colors.black, // Полностью чёрный фон
        alignment: Alignment.center,
        child: const Text(
          'Это пустой экран Home2',
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ),
    );
  }
}
