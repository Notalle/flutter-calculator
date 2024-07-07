import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:project_calculator/widgets/calculate_button_settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const MyCalculator(),
    );
  }
}

class MyCalculator extends StatefulWidget {
  const MyCalculator({super.key});

  @override
  State<MyCalculator> createState() => _MyCalculatorState();
}

class _MyCalculatorState extends State<MyCalculator> {
  @override
  Widget build(BuildContext context) {
    final styler = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('MyCalculator'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
                color: styler.colorScheme.inversePrimary),
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Text(
                'Numbers Here.',
                textAlign: TextAlign.right,
                style: styler.textTheme.titleLarge,
              ),
            ),
          ),
          Column(
            children: [
              CalculateButtonRow(
                styler: styler,
                label_1: '^2',
                label_2: '√',
                label_3: '%',
                label_4: 'Del',
              ),
              CalculateButtonRow(
                  styler: styler,
                  label_1: '7',
                  label_2: '8',
                  label_3: '9',
                  label_4: 'X'),
              CalculateButtonRow(
                  styler: styler,
                  label_1: '4',
                  label_2: '5',
                  label_3: '6',
                  label_4: '-'),
              CalculateButtonRow(
                  styler: styler,
                  label_1: '1',
                  label_2: '2',
                  label_3: '3',
                  label_4: '+'),
            ],
          )
        ],
      ),
    );
  }
}
