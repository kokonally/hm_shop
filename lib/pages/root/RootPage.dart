import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/**
 * 主页页面
 */

class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("主页")),
      body: Center(child: Text("主页页面")),
    );
  }
}
