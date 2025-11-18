import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LastViewedMealCardForSearchScreen extends StatelessWidget {
  const LastViewedMealCardForSearchScreen({
    super.key,
    required this.name,
    required this.image,
    required this.onTap,
  });
  final String name;
  final String image;
  final Function onTap;

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width * 0.4;
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        width: width,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          boxShadow: const [
            BoxShadow(
              blurRadius: 16,
              offset: Offset(0, 4),
              color: Color.fromRGBO(34, 34, 34, 0.04),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadiusGeometry.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
              child: Image.network(
                width: width,
                height: 90,
                image,
                fit: BoxFit.fill,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: const Color.fromRGBO(15, 23, 42, 1),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
