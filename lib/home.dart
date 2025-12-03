import 'package:flutter/material.dart';
import 'home2.dart';


class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Получаем размеры экрана
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Фон (заполняет весь экран)
          Image.asset(
            'assets/images/bg.png',
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),

          // Контейнер для контента с отступами от краёв
          Positioned.fill(
            child: SafeArea(
              minimum: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.05, // 5% от ширины экрана
                vertical: screenHeight * 0.1,  // 10% от высоты экрана
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // RELAXUS (отступ сверху ~3% высоты экрана)
                  Text(
                    'RELAXUS',
                    style: TextStyle(
                      fontFamily: 'Oxygen Bold',
                      fontSize: screenWidth * 0.06, // 6% от ширины экрана
                      color: const Color.fromARGB(255, 255, 246, 83),
                    ),
                  ),

                  SizedBox(height: screenHeight * 0.03), // 3% от высоты

                  // «Спите лучше...», центрированный
                  Center(
                    child: Text(
                      'Спите лучше\nРасслабляйтесь лучше.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Oxygen Bold',
                        fontSize: screenWidth * 0.055, // 5.5% от ширины
                        color: const Color.fromARGB(255, 255, 246, 83),
                      ),
                    ),
                  ),

                  Spacer(), // Занимает оставшееся пространство


                  // Кнопка «Продолжить» (прижата к низу с отступом)
                  Align(
                    alignment: Alignment.center,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (context) => const Home2Screen()),
                        );
                      },
                      child: Container(
                        width: screenWidth * 0.7,   // 70% ширины экрана
                        height: screenHeight * 0.08, // 8% высоты экрана
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: const Color.fromARGB(255, 255, 246, 83),
                            width: 2,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Продолжить',
                          style: TextStyle(
                            fontFamily: 'Oxygen Bold',
                            fontSize: screenWidth * 0.04, // 4% от ширины
                            color: const Color.fromARGB(255, 255, 246, 83),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
