import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class CustomLoader extends StatelessWidget {
  final Color color;
  
  CustomLoader({required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SpinKitThreeBounce( 
        color: color,
        size: 30.0,
      ),
    );
  }
}
