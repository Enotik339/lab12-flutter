
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ContainerSettings(),
      child: const MyApp(),
    ),
  );
}

// Налаштування контейнера
class ContainerSettings extends ChangeNotifier {
  double width = 200;
  double height = 150;
  double radius = 30;

  // Зміна ширини
  void changeWidth(double value) {
    width = value;
    notifyListeners();
  }

  // Зміна висоти
  void changeHeight(double value) {
    height = value;
    notifyListeners();
  }

  // Зміна радіуса кута
  void changeRadius(double value) {
    radius = value;
    notifyListeners();
  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

// Головний екран
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Конфігуратор контейнера'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            const Text(
              'Мій контейнер',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            // Віджет червоного контейнера
            const ContainerPreview(),

            const SizedBox(height: 35),

            // Віджет з повзунками
            const SlidersSection(),
          ],
        ),
      ),
    );
  }
}

// Окремий віджет червоного контейнера
class ContainerPreview extends StatelessWidget {
  const ContainerPreview({super.key});

  @override
  Widget build(BuildContext context) {
    // налаштування з Provider
    final settings = context.watch<ContainerSettings>();

    return Container(
      width: settings.width,
      height: settings.height,

      decoration: BoxDecoration(
        color: Colors.red,

        // Заокруглюється тільки верхній правий кут
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(settings.radius),
        ),
      ),

      child: const Center(
        child: Text(
          'Container',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
          ),
        ),
      ),
    );
  }
}

//  віджет з повзунками
class SlidersSection extends StatelessWidget {
  const SlidersSection({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<ContainerSettings>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Ширина
        Text('Ширина: ${settings.width.toInt()}'),

        Slider(
          min: 50,
          max: 300,
          divisions: 25,
          value: settings.width,
          onChanged: (value) {
            context.read<ContainerSettings>().changeWidth(value);
          },
        ),

        const SizedBox(height: 15),

        // Висота
        Text('Висота: ${settings.height.toInt()}'),

        Slider(
          min: 50,
          max: 300,
          divisions: 25,
          value: settings.height,
          onChanged: (value) {
            context.read<ContainerSettings>().changeHeight(value);
          },
        ),

        const SizedBox(height: 15),

        // Радіус верхнього правого кута
        Text('Радіус кута: ${settings.radius.toInt()}'),

        Slider(
          min: 0,
          max: 100,
          divisions: 20,
          value: settings.radius,
          onChanged: (value) {
            context.read<ContainerSettings>().changeRadius(value);
          },
        ),
      ],
    );
  }
}
