import 'package:flutter/material.dart';

class YakitNoktalari extends StatefulWidget {
  const YakitNoktalari({super.key});

  @override
  State<YakitNoktalari> createState() => _YakitNoktalariState();
}

class _YakitNoktalariState extends State<YakitNoktalari> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("Yakit İstasyonları Sayfası")));
  }
}
