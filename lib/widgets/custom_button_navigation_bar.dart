import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';

import '/recipe_model.dart';

class CustomButtonNavigationBar extends StatelessWidget {
  const CustomButtonNavigationBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      padding: const EdgeInsets.only(top: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color.fromRGBO(34, 34, 34, 0.04),
            offset: Offset(0, -4),
            blurRadius: 16,
          ),
        ],
      ),
      child: Consumer<RecipeModel>(
        builder: (context, recipeModel, child) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ButtonNavigationBarItem(
                icon: "assets/icons/navbar/home.png",
                text: "Home",
                isActive: recipeModel.activeScreen == 0,
                onTap: () {
                  return recipeModel.changeActiveScreen(0);
                },
              ),
              ButtonNavigationBarItem(
                icon: "assets/icons/navbar/search.png",
                text: "Search",
                isActive: recipeModel.activeScreen == 1,
                onTap: () {
                  return recipeModel.changeActiveScreen(1);
                },
              ),
            ],
          );
        },
      ),
    );
  }
}

class ButtonNavigationBarItem extends StatelessWidget {
  const ButtonNavigationBarItem({
    super.key,
    required this.icon,
    required this.text,
    required this.isActive,
    required this.onTap,
  });

  final String icon;
  final String text;
  final bool isActive;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onTap(),
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Image.asset(
              icon,
              color: isActive
                  ? const Color.fromRGBO(251, 148, 0, 1)
                  : const Color.fromRGBO(209, 213, 219, 1),
            ),
            const SizedBox(height: 4),
            Text(
              text,
              style: GoogleFonts.poppins(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isActive
                    ? const Color.fromRGBO(251, 148, 0, 1)
                    : const Color.fromRGBO(209, 213, 219, 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
