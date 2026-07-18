import 'package:flutter/material.dart';

class ExpandedFlexiblePage extends StatelessWidget {
  const ExpandedFlexiblePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Row(
            children: [
              Expanded(child: Container(height: 20, color: Colors.teal)),
              Flexible(
                child: Container(
                  height: 20,
                  color: Colors.orange,
                  child: Text("data"),
                ),
              ),
              Expanded(child: Container(height: 20, color: Colors.red)),
            ],
          ),
          Divider(),
          Row(
            children: [
              Expanded(child: Container(height: 20, color: Colors.teal)),
              Flexible(
                child: Container(
                  height: 20,
                  color: Colors.orange,
                  child: Text("data"),
                ),
              ),
              Expanded(child: Container(height: 20, color: Colors.red)),
            ],
          ),
        ],
      ),
    );
  }
}
