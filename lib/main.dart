import 'package:flutter/material.dart';
import 'home.dart'; // Импортируем HomeScreen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Logo Animation',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    // Контроллер: 5 сек fade-in + 2 сек пульсации = 7 сек
    _controller = AnimationController(
      duration: const Duration(seconds: 7),
      vsync: this,
    );

    _controller.forward();

    // Переход на HomeScreen через 7 секунд
    Future.delayed(const Duration(seconds: 7), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
Widget build(BuildContext context) {
  return Scaffold(
    backgroundColor: Colors.transparent, // Ключевое изменение!
    body: Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFFC74BBD), // 4% — первый цвет
            Color(0xFF874C89), // 58% — второй цвет
            Color(0xFF5C3998), // 100% — третий цвет
          ],
          stops: [0.04, 0.58, 1.0],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            // Ваш существующий код анимации
            final opacity = _controller.value < 5.0 / 7.0
                ? _controller.value / (5.0 / 7.0)
                : 1.0;

            final pulseScale = _controller.value >= 5.0 / 7.0
                ? 1.0 + (0.1 * (1 - (_controller.value - 5.0 / 7.0) * 5))
                : 1.0;

            return Transform.scale(
              scale: pulseScale,
              child: Opacity(
                opacity: opacity,
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 91,
                  height: 91,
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