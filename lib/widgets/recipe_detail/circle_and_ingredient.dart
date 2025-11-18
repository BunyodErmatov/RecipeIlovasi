import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CircleAndIngredient extends StatelessWidget {
  const CircleAndIngredient({
    super.key,
    required this.ingredient,
  });

  final String ingredient;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(top: 6, right: 5, bottom: 5, left: 5),
            child: Icon(
              Icons.circle,
              size: 5,
              color: Color.fromRGBO(100, 116, 139, 1),
            ),
          ),
          const SizedBox(width: 5),
          Expanded(
            child: Text(
              ingredient,
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: const Color.fromRGBO(100, 116, 139, 1),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
