import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intro_proj/components/auto_expanded.dart';
import 'package:intro_proj/components/custom_app_bar.dart';
import 'package:intro_proj/localization/locale_keys.dart';
import 'package:intro_proj/main.dart';
import 'package:intro_proj/models/player_model.dart';
import 'package:intro_proj/modules/category/provider/category_provider.dart';
import 'package:intro_proj/modules/category/repository/category_repo.dart';
import 'package:intro_proj/modules/category/repository/trivia_categories.dart';
import 'package:intro_proj/modules/category/widgets/category_card.dart';
import 'package:intro_proj/modules/quiz/screens/quiz_screen.dart';
import 'package:intro_proj/resources/app_colors.dart';
import 'package:intro_proj/services/size_service.dart';
import 'package:provider/provider.dart';

Widget player(
  BuildContext context, {
  String name = "Unnamed",
  String url =
      "https://imgs.search.brave.com/qyIumuf5BkcbpdvFdzofdEgpbXR-EVA50nkOcUGMLuQ/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly93YWxs/cGFwZXJzLWNsYW4u/Y29tL3dwLWNvbnRl/bnQvdXBsb2Fkcy8y/MDIyLzA4L2RlZmF1/bHQtcGZwLTIuanBn",
  List<int> scoreRatio = const [0, 0],
}) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: SizeService.getWidthPercentage(context, percentage: 0.2),
          height: SizeService.getWidthPercentage(context, percentage: 0.2),
          child: CircleAvatar(backgroundImage: NetworkImage(url)),
        ),
        Padding(padding: EdgeInsetsGeometry.only(top: 10), child: Text(name)),
        Padding(
          padding: EdgeInsetsGeometry.only(top: 0),
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: "${scoreRatio[0]}",
                  style: TextStyle(color: AppColors.good),
                ),
                TextSpan(
                  text: " : ",
                  style: TextStyle(color: AppColors.primaryText),
                ),
                TextSpan(
                  text: "${scoreRatio[1]}",
                  style: TextStyle(color: AppColors.error),
                ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

List<Widget> players(BuildContext context, CategoryProvider value) {
  List<Widget> p = [];
  for (var i = 0; i < value.topTenPlayers!.length; i++) {
    PlayerModel nthPlayer = value.topTenPlayers![i];
    p.add(
      player(
        context,
        name: nthPlayer.name,
        scoreRatio: [
          nthPlayer.totalAnswered - nthPlayer.totalMistakes,
          nthPlayer.totalMistakes,
        ],
      ),
    );
  }
  return p;
}

class CategoryScreen extends StatelessWidget {
  Widget categories(CategoryProvider provider, BuildContext context) {
    List<Widget> c = [];
    for (var i = 0; i < provider.categories.length; i++) {
      c.add(
        CategoryCard(
          category: provider.categories[i],
          onTap: () {
            provider.onCategorySelect(context, i);
          },
        ),
      );
    }
    return Column(children: c);
  }

  Widget _body() {
    return Consumer<CategoryProvider>(
      builder: (context, value, child) {
        if (value.isLoading) {
          //loading State
          return child!;
        } else if (value.errorMessage != null) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error, size: 50, color: AppColors.error),
              Text(
                value.errorMessage ?? "",
                style: GoogleFonts.roboto(color: AppColors.error, fontSize: 27),
              ),
            ],
          );
        } else if (value.categories.isEmpty) {
          return Center(child: Text("No Data"));
        } else if (value.topTenPlayers == null) {
          return Center(child: Text("No Top Players"));
        } else {
          return Padding(
            padding: EdgeInsets.fromLTRB(10, 10, 10, 0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 10),
                    child: Text(
                      LocaleKeys.topTen.tr,
                      style: GoogleFonts.roboto(fontSize: 20),
                    ),
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: players(context, value),
                    ),
                  ),
                  expandedHorizontal(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Text(
                      LocaleKeys.pickCategory.tr,
                      style: GoogleFonts.roboto(fontSize: 20),
                      textAlign: TextAlign.start,
                    ),
                  ),
                  categories(value, context),
                ],
              ),
            ),
          );
        }
      },
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  SnackBar getSnackBar({required Widget content}) {
    return SnackBar(
      content: content,
      duration: Duration(seconds: 4),
      dismissDirection: DismissDirection.down,
    );
  }

  @override
  Widget build(BuildContext context) {
    context.read<CategoryProvider>().getAllData();
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primaryBg,
        surfaceTintColor: AppColors.primaryBg,
        actions: [
          IconButton(
            onPressed: () async {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(getSnackBar(content: Text("Logged Out")));

              context.read<CategoryProvider>().signUserOut();
            },
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      backgroundColor: AppColors.primaryBg,
      body: _body(),
    );
  }
}
