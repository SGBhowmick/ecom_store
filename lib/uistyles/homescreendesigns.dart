import 'package:flutter/material.dart';

class HeaderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = const LinearGradient(
        colors: [
          const Color.fromARGB(255, 158, 63, 11),
          Color.fromARGB(255, 174, 69, 9),
          Color.fromARGB(255, 211, 95, 32),
          Color.fromARGB(255, 220, 92, 23),
          Color.fromARGB(255, 220, 100, 23),
          Color.fromARGB(255, 226, 111, 49),
          Color.fromARGB(255, 255, 255, 255),
        ],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height))
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height * 0.6);
    path.quadraticBezierTo(
        size.width * 0.5, size.height, size.width, size.height * 0.6);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class RatingWidget extends StatelessWidget {
  final double rating;
  final ValueChanged<double> onRatingChanged;
  final int maxRating;

  RatingWidget(
      {required this.rating,
      required this.onRatingChanged,
      this.maxRating = 5});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(maxRating, (index) {
        return GestureDetector(
          onTap: () {
            onRatingChanged(index + 1.0);
          },
          child: Icon(
            index < rating ? Icons.star : Icons.star_border,
            color: index < rating ? Colors.amber : Colors.grey[200],
            size: 18.0,
          ),
        );
      }),
    );
  }
}
