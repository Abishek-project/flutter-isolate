import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int sum = 0;

  Future<void> computeHeavyWork() async {
    // we pass number to calculate
    int result = await compute(addSum, 1000000000);
    sum = result;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("ISOLATE"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              sum.toString(),
              style: const TextStyle(fontSize: 24),
            ),
            Image.asset("assets/ball.gif"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                computeHeavyWork();
              },
              child: const Text("Task 1"),
            )
          ],
        ),
      ),
    );
  }
}

// top-level function (outside class)
int addSum(int upto) {
  int sum = 0;
  for (var i = 0; i < upto; i++) {
    sum += i;
  }
  return sum;
}
