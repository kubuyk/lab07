import 'package:flutter/material.dart';

class V2 extends StatefulWidget {
  const V2({super.key});

  @override
  State<V2> createState() => _V2State();
}

class _V2State extends State<V2> {
  double _topLeft = 0;
  double _topRight = 0;
  double _bottomLeft = 0;
  double _bottomRight = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        const Text("Top Left Radius"),
        Slider(
          value: _topLeft,
          min: 0,
          max: 150,
          onChanged: (value) {
            setState(() => _topLeft = value);
          },
        ),

        const Text("Top Right Radius"),
        Slider(
          value: _topRight,
          min: 0,
          max: 150,
          onChanged: (value) {
            setState(() => _topRight = value);
          },
        ),

        const Text("Bottom Left Radius"),
        Slider(
          value: _bottomLeft,
          min: 0,
          max: 150,
          onChanged: (value) {
            setState(() => _bottomLeft = value);
          },
        ),

        const Text("Bottom Right Radius"),
        Slider(
          value: _bottomRight,
          min: 0,
          max: 150,
          onChanged: (value) {
            setState(() => _bottomRight = value);
          },
        ),

        const SizedBox(height: 20),

        Center(
          child: Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(_topLeft),
                topRight: Radius.circular(_topRight),
                bottomLeft: Radius.circular(_bottomLeft),
                bottomRight: Radius.circular(_bottomRight),
              ),
            ),
          ),
        )
      ],
    );
  }
}
