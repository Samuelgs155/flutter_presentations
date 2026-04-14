import 'package:flutter/material.dart';
import 'package:flutter_deck/flutter_deck.dart';

void main() {
  runApp(const MyPresentation());
}

class MyPresentation extends StatelessWidget {
  const MyPresentation({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FlutterDeckApp(
        configuration: FlutterDeckConfiguration(
            header: const FlutterDeckHeaderConfiguration(
            showHeader: true,
            title: 'My Presentation',
          ),
          footer: const FlutterDeckFooterConfiguration(
            showFooter: true,
          ),
          controls: const FlutterDeckControlsConfiguration(),
          slideSize: FlutterDeckSlideSize.fromAspectRatio(
            aspectRatio: const FlutterDeckAspectRatio.ratio16x9(),
          ),
        ),
        slides: const [
          TitleSlide(),
          AgendaSlide(),
          DemoSlide(),
          FinalSlide(),
        ],
      ),
    );
  }
}

class TitleSlide extends FlutterDeckSlideWidget {
  const TitleSlide()
      : super(
          configuration: const FlutterDeckSlideConfiguration(
            route: '/title',
            title: 'Flutter Presentation',
          ),
        );

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'My First Flutter Presentation',
            style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 16),
          Text(
            'Built with Flutter + flutter_deck',
            style: TextStyle(fontSize: 20),
          ),
        ],
      ),
    );
  }
}

class AgendaSlide extends FlutterDeckSlideWidget {
  const AgendaSlide()
      : super(
          configuration: const FlutterDeckSlideConfiguration(
            route: '/agenda',
            title: 'Agenda',
          ),
        );

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('1. What is Flutter?', style: TextStyle(fontSize: 28)),
          SizedBox(height: 20),
          Text('2. Why use it for presentations?', style: TextStyle(fontSize: 28)),
          SizedBox(height: 20),
          Text('3. Live demo', style: TextStyle(fontSize: 28)),
          SizedBox(height: 20),
          Text('4. Conclusions', style: TextStyle(fontSize: 28)),
        ],
      ),
    );
  }
}

class DemoSlide extends FlutterDeckSlideWidget {
  const DemoSlide()
      : super(
          configuration: const FlutterDeckSlideConfiguration(
            route: '/demo',
            title: 'Interactive Demo',
          ),
        );

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: DemoCounter(),
    );
  }
}

class DemoCounter extends StatefulWidget {
  const DemoCounter({super.key});

  @override
  State<DemoCounter> createState() => _DemoCounterState();
}

class _DemoCounterState extends State<DemoCounter> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'This slide is interactive',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Text(
          'Count: $count',
          style: const TextStyle(fontSize: 28),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: () {
            setState(() {
              count++;
            });
          },
          child: const Text('Click me'),
        ),
      ],
    );
  }
}

class FinalSlide extends FlutterDeckSlideWidget {
  const FinalSlide()
      : super(
          configuration: const FlutterDeckSlideConfiguration(
            route: '/final',
            title: 'Thank You',
          ),
        );

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Thanks!',
        style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
      ),
    );
  }
}