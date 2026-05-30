import 'package:flutter/material.dart';

class Noinfo extends StatelessWidget {
  const Noinfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Center(
          child: Padding(
            padding: EdgeInsetsGeometry.all(15),
            child: Text(
              "There is No weather info , Start searching",
              style: TextStyle(fontSize: 24, fontStyle: FontStyle.italic),
            ),
          ),
        ),
      ),
    );
  }
}
