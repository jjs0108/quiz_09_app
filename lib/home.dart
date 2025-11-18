import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  late int selectedDan;

  @override
  void initState() {
    super.initState();
    selectedDan = 2;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('$selectedDan단'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 300,
              height: 200,
              child: CupertinoPicker(
                itemExtent: 50,
                scrollController: FixedExtentScrollController(initialItem: 0),
                onSelectedItemChanged: (value) {
                  selectedDan = value + 1;
                  setState(() {});
                },
                children: List.generate(
                  9,
                  (index) => Center(
                    child: Text('${index + 1}단'),
                  ),
                ),
              ),
            ),
            SizedBox(width: 300, height: 200,
              child: Container(
                color: Colors.purple[200],
                child: Column(
                  children: List.generate(
                    9,
                    (index) => Text(
                      '$selectedDan × ${index + 1} = ${selectedDan * (index + 1)}',
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}