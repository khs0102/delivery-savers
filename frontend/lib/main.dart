import 'package:flutter/material.dart';

void main() {
  runApp(const DeliverySaversApp());
}

class DeliverySaversApp extends StatelessWidget {
  const DeliverySaversApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Delivery Savers',
      home: Scaffold(body: Center(child: Text('Delivery Savers'))),
    );
  }
}
