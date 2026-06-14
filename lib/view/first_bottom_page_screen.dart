import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/view/country_detail_screen.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/goal_list_screen.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/goal_screen_recent.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/goals_screen_destacado.dart';
import 'package:provider_migrante_demo/view/home_screen_three_tab/goals_screen_para_ti.dart';
import 'package:provider_migrante_demo/view_model/second_bottom_view_model.dart';
import 'package:shimmer_effect/shimmer_effect.dart';

import '../view_model/first_bottom_view_model.dart';

class FirstBottomPageScreen extends StatefulWidget {
  const FirstBottomPageScreen({super.key});

  @override
  State<FirstBottomPageScreen> createState() => _FirstBottomPageScreenState();
}

class _FirstBottomPageScreenState extends State<FirstBottomPageScreen> with TickerProviderStateMixin, WidgetsBindingObserver {
  late ScrollController _scrollController;
  late TabController _tabController;
  bool isAtStart = true;
  bool isAtEnd = false;

  void _scrollListener() {
    setState(() {
      isAtStart = _scrollController.offset <= 0;
      isAtEnd = _scrollController.offset >= _scrollController.position.maxScrollExtent;
    });
  }

  void scrollLeft() {
    _scrollController.animateTo(
      _scrollController.offset - 280,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void scrollRight() {
    _scrollController.animateTo(
      _scrollController.offset + 280,
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   if (!mounted) return;
    //   Provider.of<SecondBottomViewModel>(context, listen: false).countryListApi(text: "");
    // });

    _scrollController = ScrollController()..addListener(_scrollListener);
    _tabController = TabController(length: 3, vsync: this);
    _tabController.addListener(() {
      setState(() {}); // Update UI when tab changes
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: appTheme.active2,
        statusBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        appBar: customAppBar(title: "Migrante app", backgroundColor: appTheme.active2, showBack: false, context: context),
        body: ChangeNotifierProvider<FirstBottomViewModel>(
          create: (context) => FirstBottomViewModel()..getCountryApi(),
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),
                      Consumer<FirstBottomViewModel>(
                        builder: (context, value, child) {
                          switch (value.imgList.status) {
                            case Status.loading:
                              return Center(child: CircularProgressIndicator());
                            case Status.completed:
                              return CarouselSlider(
                                options: CarouselOptions(
                                  height: 350.0,
                                  aspectRatio: 0.5,
                                  viewportFraction: 0.65,
                                  // autoPlay: true,
                                ),
                                items: (value.imgList.data['data'] as List<dynamic>).map((item) {
                                  return InkWell(
                                    onTap: () {
                                      log("CarouselSlider item====>${item.toString()} ");
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => GoalListScreen()));
                                    },
                                    child: Container(
                                      margin: EdgeInsets.symmetric(horizontal: 5.0),
                                      // Ensures proper spacing
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20.0), // Rounded corners
                                      ),
                                      clipBehavior: Clip.none,
                                      // Prevents next item from being clipped
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(20.0),
                                        child: Stack(
                                          children: [
                                            // Image with Proper Width & Height
                                            SizedBox(
                                              width: MediaQuery.of(context).size.width * 0.65,
                                              // 80% of screen width
                                              // height: MediaQuery.of(context).size.height * 0.4,
                                              height: 350.0,
                                              child: CachedNetworkImage(
                                                imageUrl: item['image'],
                                                fit: BoxFit.cover,
                                                placeholder: (context, url) => ShimmerEffect(
                                                  baseColor: Colors.grey.shade400,
                                                  highlightColor: Colors.white,
                                                  way: ShimmerEffectway.ltr,
                                                  child: Container(
                                                    width: MediaQuery.of(context).size.width * 0.65,
                                                    height: 350,
                                                    decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(20.0), border: Border.all()),
                                                    child: ClipRRect(
                                                      borderRadius: BorderRadius.circular(20.0),
                                                      child: Column(
                                                        children: [
                                                          Text("Loading..."),
                                                          Spacer(),
                                                          Align(
                                                            alignment: Alignment.bottomLeft,
                                                            child: Container(
                                                              margin: EdgeInsets.all(10),
                                                              height: 10,
                                                              width: MediaQuery.of(context).size.width * 0.4,
                                                              color: Colors.red,
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height: 80,
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                errorWidget: (context, url, error) => Icon(Icons.error),
                                              ),
                                            ),

                                            // Arrow Positioned to Top Right
                                            Positioned(
                                              top: 25,
                                              right: 25,
                                              child: Image.asset(
                                                "assets/images/v3/arrow_outward.png",
                                                height: 15,
                                                width: 15,
                                                fit: BoxFit.scaleDown,
                                              ),
                                            ),

                                            //Title Positioned
                                            Positioned(
                                              top: 280,
                                              // top: 235,
                                              left: 15,
                                              right: 10,
                                              child: Text(
                                                item['title'],
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: "Onest",
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 18,
                                                ),
                                              ),
                                            ),

                                            //News Positioned
                                            Positioned(
                                              // top: 210,
                                              top: 255,
                                              left: 15,
                                              right: 10,
                                              child: Text(
                                                item['header_news'],
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                  color: Colors.white,
                                                  fontFamily: "Onest",
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                                maxLines: 3,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                }).toList(),
                              );
                            case Status.error:
                              return Center(
                                child: Text(value.imgList.message.toString()),
                              );
                            default:
                              return SizedBox.shrink();
                          }
                        },
                      ),

                      SizedBox(height: 30),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          "Noticias",
                          style: TextStyle(
                              color: appTheme.textColor1,
                              fontSize: 20,
                              fontFamily: "Onest",
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                      SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10.0),
                        child: Container(
                          // height: 45,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(25.0),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(5.0),
                            child: TabBar(
                              controller: _tabController,
                              indicator: BoxDecoration(),
                              dividerHeight: 0,
                              labelPadding:
                              EdgeInsets.fromLTRB(7, 0, 7, 0),
                              unselectedLabelStyle: TextStyle(
                                  fontWeight: FontWeight.normal),
                              labelStyle: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold),
                              tabs: [
                                Tab(
                                  child: Container(
                                    padding: EdgeInsets.fromLTRB(
                                        5, 10, 5, 10),
                                    width: MediaQuery.of(context)
                                        .size
                                        .width,
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(25.0),
                                      border: Border.all(color: _tabController.index == 0 ? Colors.transparent : Colors.grey, width: 0.5),
                                      color: _tabController.index == 0
                                          ? appTheme.backGroundColor
                                          : Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Recientes",
                                          style: TextStyle(
                                              height: 1.5,
                                              fontFamily: "Onest",
                                              color: _tabController.index == 0
                                                  ? Colors.white
                                                  : Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Tab(
                                  child: Container(
                                    padding: EdgeInsets.fromLTRB(
                                        3, 10, 3, 10),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(25.0),
                                      border: Border.all(color: _tabController.index == 1 ? Colors.transparent : Colors.grey, width: 0.5),
                                      color: _tabController.index == 1
                                          ? appTheme.backGroundColor
                                          : Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Destacadas",
                                          style: TextStyle(
                                              height: 1.5,
                                              fontFamily: "Onest",
                                              color: _tabController
                                                  .index ==
                                                  1
                                                  ? Colors.white
                                                  : Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Tab(
                                  child: Container(
                                    padding: EdgeInsets.fromLTRB(
                                        5, 10, 5, 10),
                                    decoration: BoxDecoration(
                                      borderRadius:
                                      BorderRadius.circular(25.0),
                                      border: Border.all(
                                          color: _tabController.index == 2 ? Colors.transparent : Colors.grey, width: 0.5),
                                      color: _tabController.index == 2
                                          ? appTheme.backGroundColor
                                          : Colors.transparent,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Guardadas",
                                          style: TextStyle(
                                              height: 1.5,
                                              fontFamily: "Onest",
                                              color: _tabController
                                                  .index ==
                                                  2
                                                  ? Colors.white
                                                  : Colors.grey),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TabBarView(
                          controller: _tabController,
                          children: [
                            GoalScreenRecent(
                                goalsScreensData: "reciente"),
                            GoalsScreenDestacado(
                                goalsScreensData: "destacado"),
                            GoalsScreenParaTi(
                                goalsScreensData: "paraTi"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Países de interés",
                        style: TextStyle(
                            fontFamily: "Onest",
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: appTheme.textColor2),
                      ),
                      Row(
                        children: [
                          InkWell(
                              onTap: isAtStart ? null : scrollLeft,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  "assets/images/v3/left_arrow.png",
                                  height: 15, scale: 3, color: isAtStart ? Colors.grey : Colors.black,
                                ),
                              )
                          ),
                          SizedBox(
                            width: 5,
                          ),
                          InkWell(
                              onTap: isAtEnd ? null : scrollRight,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Image.asset(
                                  "assets/images/v3/right_arrow.png",
                                  height: 15,scale: 3,
                                  color: isAtEnd ? Colors.grey : Colors.black,
                                ),
                              )
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 5,
                ),
                Consumer<SecondBottomViewModel>(builder: (context, value, child) {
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
                            height: 170,
                            child: Padding(
                              padding: const EdgeInsets.only(left: 20, right: 20),
                              child: ListView.builder(
                                controller: _scrollController,
                                scrollDirection: Axis.horizontal,
                                physics: BouncingScrollPhysics(),
                                itemCount: countryItems.length,
                                itemBuilder: (context, index) {
                                  List<String> imageUrlList = countryItems[index].headerImage!.split(',');
                                  return InkWell(
                                    onTap: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => CountryDetailScreen(id: countryItems[index].id),));
                                    },
                                    child: Container(
                                      width: 130,
                                      margin: EdgeInsets.symmetric(horizontal: 5, vertical: 5),
                                      decoration: BoxDecoration(
                                        color: Color(0xff84D8C7).withOpacity(0.2),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.only(right: 8.0),
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.fromLTRB(15, 15, 0, 0),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(50),
                                                child: CachedNetworkImage(
                                                  height: 50,
                                                  width: 50,
                                                  imageUrl: "$baseImageUrl${imageUrlList[0]}",
                                                  imageBuilder: (context, imageProvider) => Container(
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        image: imageProvider,
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ),
                                                  placeholder: (context, url) => Center(child: CircularProgressIndicator(color: appTheme.backGroundColor)),
                                                  errorWidget: (context, url, error) => Center(child: Icon(Icons.error)),
                                                ),
                                              ),
                                            ),
                                            SizedBox(height: 15.0),
                                            Padding(
                                              padding: EdgeInsets.only(left: 15),
                                              child: Text(
                                                "${countryItems[index].name}",
                                                style: TextStyle(color: appTheme.active, fontFamily: "Onest", fontWeight: FontWeight.bold, fontSize: 14),
                                              ),
                                            ),
                                            Spacer(),
                                            Align(
                                              alignment: Alignment.bottomRight,
                                              child: Padding(
                                                padding: EdgeInsets.fromLTRB(0, 0, 15, 15),
                                                child: InkWell(
                                                    onTap: () {
                                                      // _countryScreenController.selectedCountryIndex.value = index;
                                                      // Perform the country detail action
                                                      // _countryDetailControllerClass.countryDetail(_countryScreenController.countryList[index].id);
                                                    },
                                                    child: Image.asset(
                                                      "assets/images/v3/right_arrow.png",
                                                      scale: 3,
                                                      height: 15,
                                                    )),
                                              ),
                                            ),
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

                SizedBox(
                  height: 10,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
