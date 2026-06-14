import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/news_detail_screen.dart';
import 'package:provider_migrante_demo/view_model/first_bottom_view_model.dart';

import '../../res/theme/base_theme.dart';
class GoalsScreenDestacado extends StatefulWidget {
  const GoalsScreenDestacado({super.key, required this.goalsScreensData});
  final String goalsScreensData;

  @override
  State<GoalsScreenDestacado> createState() => _GoalsScreenDestacadoState();
}

class _GoalsScreenDestacadoState extends State<GoalsScreenDestacado> {
  FirstBottomViewModel firstBottomViewModel = FirstBottomViewModel();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<FirstBottomViewModel>(context, listen: false).goalNewsListApi(context: context, text: "", str: widget.goalsScreensData);
    });

  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Consumer<FirstBottomViewModel>(builder: (context, value, child) {
        switch(value.newsList.status){
          case Status.loading:
            return Center(
              child: CircularProgressIndicator(),
            );
          case Status.completed:
            final list = value.newsList.data;
            if (list == null || list.isEmpty) {
              return Center(child: Text("Datos no encontrados"));
            }
            return Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Stack(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 10),
                        Expanded(
                          child: ListView.builder(
                            itemCount: list.length,
                            itemBuilder: (BuildContext context, int index) {
                              final data = list[index];
                              return InkWell(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => NewsDetailScreen(id: data.id,)));
                                },
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Row(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Expanded(
                                                      child: Text(
                                                        data.title ?? "",
                                                        maxLines: 1,
                                                        overflow: TextOverflow.ellipsis,
                                                        style: TextStyle(
                                                            fontSize: 14,
                                                            color: appTheme.buttonGreen,
                                                            fontFamily: "Onest"),
                                                      ),
                                                    ),
                                                    SizedBox(width: 15),
                                                    Text(
                                                      data.time ?? "",
                                                      style: TextStyle(
                                                        fontSize: 14,
                                                        color: appTheme.black.withOpacity(0.5),
                                                        fontFamily: "Onest",
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                SizedBox(height: 10),
                                                Text(
                                                  Utils.parseHtmlString(data.description ?? ""),
                                                  style: TextStyle(
                                                    fontSize: 18,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: "Onest",
                                                    overflow: TextOverflow.clip,
                                                  ),
                                                  maxLines: 2,
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.fromLTRB(10, 0, 0, 15),
                                            child: ClipRRect(
                                              borderRadius: BorderRadius.circular(10),
                                              child: CachedNetworkImage(
                                                imageUrl: data.image ?? '',
                                                height: 85,
                                                width: 85,
                                                fit: BoxFit.cover,
                                                placeholder: (context, url) => Center(
                                                  child: CircularProgressIndicator(
                                                    color: appTheme.backGroundColor,
                                                  ),
                                                ),
                                                errorWidget: (context, url, error) => Icon(Icons.error),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Divider(thickness: 1),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          case Status.error:
            return Center(
              child: Text(value.newsList.message.toString()),
            );
          default:
            return SizedBox.shrink();
        }
      },),
    );
  }
}
