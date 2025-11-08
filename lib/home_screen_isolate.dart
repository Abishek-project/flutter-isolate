import 'dart:isolate';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int sum = 0;

  // this function runs in separate isolate
  static void addSum(SendPort sendPort) {
    int tempSum = 0;
    for (var i = 0; i < 1000000000; i++) {
      tempSum += i;
    }
    sendPort.send(tempSum); // sending result to main
  }

  Future<void> computeHeavyWork() async {
    final receivePort = ReceivePort();
    await Isolate.spawn(addSum, receivePort.sendPort);

    int result = await receivePort.first;

    setState(() {
      sum = result;
    });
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
              onPressed: computeHeavyWork, // notice no () here
              child: const Text("Task 1"),
            )
          ],
        ),
      ),
    );
  }
}
