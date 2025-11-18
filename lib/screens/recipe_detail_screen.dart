import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '/recipe_model.dart';
import '/widgets/error_text.dart';
import '/widgets/loading.dart';
import '/widgets/recipe_detail/ingredient_section.dart';
import '/widgets/recipe_detail/instructions_section.dart';

class RecipeDetailScreen extends StatefulWidget {
  const RecipeDetailScreen({super.key});

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  @override
  void initState() {
    Future.delayed(
      const Duration(seconds: 0),
      () {
        if (mounted) {
          String mealId = ModalRoute.of(context)!.settings.arguments as String;
          context.read<RecipeModel>().getMealDetails(mealId);
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 50),
        child: Stack(
          children: [
            Consumer<RecipeModel>(
              builder: (context, recipeModel, child) {
                return recipeModel.isDetailScreenLoading
                    ? const Padding(
                        padding: EdgeInsets.only(top: 250),
                        child: Loading(),
                      )
                    : (recipeModel.isDetailScreenError
                          ? const Padding(
                              padding: EdgeInsets.only(top: 400),
                              child: ErrorText(),
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                recipeModel
                                            .mealDetail
                                            ?.strMealThumb
                                            ?.isNotEmpty ==
                                        true
                                    ? Image.network(
                                        recipeModel.mealDetail!.strMealThumb!,
                                        width: double.infinity,
                                        fit: BoxFit.fill,
                                      )
                                    : const SizedBox(),
                                Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        recipeModel.mealDetail?.strMeal ?? '',
                                        style: GoogleFonts.poppins(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: const Color.fromRGBO(
                                            15,
                                            23,
                                            42,
                                            1,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      IngredientsSection(
                                        mealDetail: recipeModel.mealDetail,
                                      ),
                                      const SizedBox(height: 15),
                                      InstructionsSection(
                                        mealDetail: recipeModel.mealDetail,
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ));
              },
            ),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                width: 44,
                height: 44,
                margin: const EdgeInsets.only(top: 54, left: 24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: Image.asset('assets/icons/arrow-left.png'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
