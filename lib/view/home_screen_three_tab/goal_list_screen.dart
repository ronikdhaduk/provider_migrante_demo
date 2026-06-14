import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/common_icon.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/goal_detail_screen.dart';
import 'package:provider_migrante_demo/view_model/first_bottom_view_model.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class GoalListScreen extends StatefulWidget {
  const GoalListScreen({super.key});

  @override
  State<GoalListScreen> createState() => _GoalListScreenState();
}

class _GoalListScreenState extends State<GoalListScreen> {

  RefreshController refreshController = RefreshController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      Provider.of<FirstBottomViewModel>(context, listen: false).goalListApi(text: "");
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Guía legal", backgroundColor: appTheme.active2, context: context,),
        body: Consumer<FirstBottomViewModel>(
          builder: (context, value, child) {
            switch (value.goalList.status) {
              case Status.loading:
                return Center(child: CircularProgressIndicator());

              case Status.completed:
                final list = value.goalList.data;
                final goalItems = list?.data?.goalList;

                if (goalItems == null || goalItems.isEmpty) {
                  return Center(child: Text("No se encontraron datos"));
                }

                return SafeArea(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 20),
                      Expanded(
                        child: SmartRefresher(
                          controller: refreshController,
                          onRefresh: () {
                            value.goalListApi(text: "");
                          },
                          enablePullDown: true,
                          child: ListView.builder(
                            itemCount: goalItems.length,
                            itemBuilder: (BuildContext context, int index) {
                              final goal = goalItems[index];
                              final imageUrl =
                                  '${AppUrl.baseUrlImage}${goal.featureImage}';

                              return Column(
                                children: [
                                  InkWell(
                                    onTap: (){
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => GoalDetailScreen(id: goal.id,)));
                                    },
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Padding(
                                            padding: const EdgeInsets.only(left: 30.0),
                                            child: Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  goal.title ?? "Sin título",
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.bold,
                                                    fontFamily: "Onest",
                                                    color: appTheme.active,
                                                  ),
                                                  maxLines: 2,
                                                  overflow: TextOverflow.ellipsis,
                                                ),
                                                SizedBox(height: 10),
                                                Text(Utils.parseHtmlString(goal.description ?? "") , maxLines: 2, overflow: TextOverflow.clip,
                                                  style: TextStyle(fontFamily: "Onest",fontSize: 14, color: Colors.black.withOpacity(0.5)),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 5),
                                        Padding(
                                          padding:
                                          const EdgeInsets.fromLTRB(10, 15, 30, 15),
                                          child: ClipRRect(
                                            borderRadius: BorderRadius.circular(18),
                                            child: CachedNetworkImage(
                                              imageUrl: imageUrl,
                                              height: 110,
                                              width: 110,
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) => Center(
                                                child: CircularProgressIndicator(
                                                    color: appTheme.backGroundColor),
                                              ),
                                              errorWidget: (context, url, error) =>
                                                  Icon(Icons.error),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Divider(
                                    color: Color(0xFFECECEC).withOpacity(0.6),
                                    thickness: 2,
                                  )
                                ],
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                );

              case Status.error:
                return Center(
                  child: Text(value.goalList.message ?? "Error al cargar datos"),
                );

              default:
                return SizedBox.shrink();
            }
          },
        )
    );
  }
}
