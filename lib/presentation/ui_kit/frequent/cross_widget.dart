import 'package:flutter/material.dart';

class CrossWidget extends StatelessWidget {
  final VoidCallback onTap;
  final double size;
  final bool isArrowButton;

  const CrossWidget({
    super.key,
    required this.onTap,
    this.size = 24.0,
    this.isArrowButton = false,
  });


  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size * 1.5,
        height: size * 1.5,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(3),
              spreadRadius: 5,
              blurRadius: 5
            ),
          ],
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.grey[200]!,
                Colors.white
              ]
          ),
          border: Border.all(color: Colors.white, width: 1)
        ),
        alignment: Alignment.center,
        child: Icon(isArrowButton ? Icons.arrow_back_ios_outlined : Icons.close, color: Colors.grey)
      ),
    );
  }
}

