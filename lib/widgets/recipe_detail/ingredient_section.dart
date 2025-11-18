import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:recipe_app/models/meal_detail_model.dart';
import 'package:recipe_app/widgets/recipe_detail/circle_and_ingredient.dart';

class IngredientsSection extends StatelessWidget {
  const IngredientsSection({super.key, this.mealDetail});

  final MealDetailModel? mealDetail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Ingredients",
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: const Color.fromRGBO(
              15,
              23,
              42,
              1,
            ),
          ),
        ),
        const SizedBox(height: 14),
        mealDetail?.strIngredient1?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure1 ?? ''} ${mealDetail?.strIngredient1 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient2?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure2 ?? ''} ${mealDetail?.strIngredient2 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient3?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure3 ?? ''} ${mealDetail?.strIngredient3 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient4?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure4 ?? ''} ${mealDetail?.strIngredient4 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient5?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure5 ?? ''} ${mealDetail?.strIngredient5 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient6?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure6 ?? ''} ${mealDetail?.strIngredient6 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient7?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure7 ?? ''} ${mealDetail?.strIngredient7 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient8?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure8 ?? ''} ${mealDetail?.strIngredient8 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient9?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure9 ?? ''} ${mealDetail?.strIngredient9 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient10?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure10 ?? ''} ${mealDetail?.strIngredient10 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient11?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure11 ?? ''} ${mealDetail?.strIngredient11 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient12?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure12 ?? ''} ${mealDetail?.strIngredient12 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient13?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure13 ?? ''} ${mealDetail?.strIngredient13 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient14?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure14 ?? ''} ${mealDetail?.strIngredient14 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient15?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure15 ?? ''} ${mealDetail?.strIngredient15 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient16?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure16 ?? ''} ${mealDetail?.strIngredient16 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient17?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure17 ?? ''} ${mealDetail?.strIngredient17 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient18?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure18 ?? ''} ${mealDetail?.strIngredient18 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient19?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure19 ?? ''} ${mealDetail?.strIngredient19 ?? ''}',
              )
            : const SizedBox(),
        mealDetail?.strIngredient20?.isNotEmpty == true
            ? CircleAndIngredient(
                ingredient:
                    '${mealDetail?.strMeasure20 ?? ''} ${mealDetail?.strIngredient20 ?? ''}',
              )
            : const SizedBox(),
      ],
    );
  }
}
