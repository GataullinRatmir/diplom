import 'package:diplom/Theme/app_images.dart';
import 'package:flutter/material.dart';

class Example extends StatefulWidget {
  const Example({super.key});

  @override
  State<Example> createState() => _ExampleState();
}

class _ExampleState extends State<Example> {
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: Center(
        child: Image(image: AppImages.qr),
      ),
    );
  }
}