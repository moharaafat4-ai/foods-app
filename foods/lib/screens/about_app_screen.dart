import 'package:flutter/material.dart';

// ignore: use_key_in_widget_constructors
class AboutAppScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("عن التطبيق")),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "تطبيق وصفات الطعام يتيح لك تصفح أفضل الوصفات، "
          "حفظها، وتجربتها بسهولة في منزلك. التطبيق متكامل مع Firebase "
          "ومصادر وصفات محلية عبر API.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
