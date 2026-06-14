import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/view/country_detail_screen.dart';
import 'package:provider_migrante_demo/view_model/second_bottom_view_model.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

class SecondBottomPageScreen extends StatefulWidget {
  const SecondBottomPageScreen({super.key});

  @override
  State<SecondBottomPageScreen> createState() => _SecondBottomPageScreenState();
}

class _SecondBottomPageScreenState extends State<SecondBottomPageScreen> {

  RefreshController refreshController = RefreshController();



  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: appTheme.active2,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        appBar: customAppBar(title: "Países", backgroundColor: appTheme.active2, showBack: false, context: context),
        body: Consumer<SecondBottomViewModel>(builder: (context, value, child) {
          switch(value.countryList.status) {
            case Status.loading:
              return Center(child: CircularProgressIndicator());
            case Status.completed:
              final list = value.countryList.data;
              final countryItems = list?.data?.countryList;

              if (countryItems == null || countryItems.isEmpty) {
                return Center(child: Text("No se encontraron datos"));
              }
              return Column(
                children: [
                  SizedBox(
                    height: 40,
                  ),
                  Expanded(
                    child: SmartRefresher(
                      controller: refreshController,
                      enablePullDown: true,
                      onRefresh: () {
                        value.countryListApi(text: "");
                      },
                      child: ListView.builder(
                        scrollDirection: Axis.vertical,
                        itemCount: countryItems.length,
                        itemBuilder: (BuildContext context, int index) {
                          List<String> imageUrlList = countryItems[index].headerImage!.split(',');

                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 18),
                            child: Container(
                              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(100), border: Border.all(color: appTheme.outLineBorderEditTextColor)),
                              child: InkWell(
                                  borderRadius: BorderRadius.circular(100),
                                onTap: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => CountryDetailScreen(id: countryItems[index].id),));
                                },
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.fromLTRB(5, 5, 0, 5),
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.only(
                                          topLeft: Radius.circular(100),
                                          bottomLeft: Radius.circular(100),
                                          bottomRight: Radius.circular(100),
                                          topRight: Radius.circular(100),
                                        ),
                                        child: CachedNetworkImage(
                                          imageUrl: "$baseImageUrl${imageUrlList[0]}",
                                          width: 80,
                                          height: 80,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) => Container(
                                            color: Colors.grey.shade100,
                                            child: Center(child: CupertinoActivityIndicator(color: appTheme.backGroundColor)),
                                          ),
                                          errorWidget: (context, url, error) => Container(
                                              color: Colors.grey.shade100,
                                              child: Center(
                                                  child: Icon(
                                                    Icons.image_outlined,
                                                    color: Colors.grey.shade300,
                                                  ))),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 10),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${countryItems[index].name}",
                                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, fontFamily: "Onest", color: appTheme.active, overflow: TextOverflow.ellipsis),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),

                                    Container(
                                        height: 40,
                                        width: 40,
                                        margin: EdgeInsets.only(right: 15),
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(50), border: Border.all(color: Color(0xFFE9E9E9), width: 1)),
                                        child: Image.asset(
                                          "assets/images/v3/right_arrow.png",
                                          scale: 3.5,
                                          height: 30,
                                        )),

                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              );
            case Status.error:
              return Center(child: Text(value.countryList.message ?? "Error al cargar datos"),);
            default:
              return SizedBox.shrink();
          }
        },),
      ),
    );
  }
}
