import 'package:flutter/material.dart';
import 'package:fortunecookie/widgets/bill_amount.dart';
import 'package:fortunecookie/widgets/person_counter.dart';
import 'package:fortunecookie/widgets/tip_row.dart' show TipRow;
import 'package:fortunecookie/widgets/tip_slider.dart';
import 'package:fortunecookie/widgets/total_person.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const UTip(),
    );
  }
}

class UTip extends StatefulWidget {
  const UTip({super.key});

  @override
  State<UTip> createState() => _UTipState();
}

class _UTipState extends State<UTip> {
  int _personCounter = 1;
  double _tipPercentage = 0.0;
  double _billTotal = 100.0;

  double totalperperson() {
    return (_billTotal + (_billTotal * _tipPercentage)) / _personCounter;
    // return _billTotal / _personCounter;
  }

  void _callIncrement() {
    setState(() {
      _personCounter++;
    });
  }

  void _callDecrement() {
    setState(() {
      if (_personCounter > 1) {
        _personCounter--;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    double total = totalperperson();
    final style = theme.textTheme.titleMedium!.copyWith(
      color: theme.colorScheme.onPrimary,
      fontWeight: FontWeight.bold,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Using Tip", textAlign: TextAlign.left),
        centerTitle: false,
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [
          TotalPerPerson(style: style, total: total, theme: theme),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey, width: 1),
              ),
              child: Column(
                children: [
                  BillAmountField(
                    billAmount: _billTotal.toString(),
                    onChanged: (String value) {
                      setState(() {
                        _billTotal = double.parse(value);
                      });
                    },
                  ),
                  PersonCounter(
                    theme: theme,
                    personCounter: _personCounter,
                    onIncrement: _callIncrement,
                    onDecrement: _callDecrement,
                  ),

                  TipRow(theme: theme, billTotal: _billTotal, tipPercentage: _tipPercentage),
                  Text("${(_tipPercentage * 100).round()}%"),
                  TipSlider(
                    tipPercentage: _tipPercentage,
                    onChanged: (double value) {
                      setState(() {
                        _tipPercentage = value;
                      });
                    },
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
