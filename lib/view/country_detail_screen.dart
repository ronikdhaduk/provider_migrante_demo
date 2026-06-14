import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/model/country_detail_model_class.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/ShareData.dart';
import 'package:provider_migrante_demo/res/components/common_icon.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view/paises_detail_contact_screen.dart';
import 'package:provider_migrante_demo/view_model/second_bottom_view_model.dart';

class CountryDetailScreen extends StatefulWidget {
  final id;
  const CountryDetailScreen({super.key, required this.id});

  @override
  State<CountryDetailScreen> createState() => _CountryDetailScreenState();
}

class _CountryDetailScreenState extends State<CountryDetailScreen> {

  CarouselSliderController carouselController = CarouselSliderController();
  final FlutterTts flutterTts = FlutterTts();
  String? htmlContentLegal = '';
  var _current = 0;
  List<bool> isSpeakingDynamic = [];
  List<bool> isVisibilityDynamic = [];
  var textList = [];
  ScrollController _scrollController = ScrollController();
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

  Future<void> toggleSpeechDynamic(int index) async {
    if (isSpeakingDynamic[index]) {
      await flutterTts.stop();
      setState(() {
        isSpeakingDynamic[index] = false;
      });
      log("Speech stopped for index $index");
    } else {
      String plainText = Utils.parseHtmlString(textList[index]);
      await flutterTts.setLanguage("en-US");
      await flutterTts.setPitch(1.0);
      await flutterTts.setSpeechRate(0.5);
      await flutterTts.setVolume(1.0);
      await flutterTts.speak(plainText);
      setState(() {
        isSpeakingDynamic[index] = true;
      });
      log("Speech started for index $index: $plainText");

      flutterTts.setCompletionHandler(() {
        setState(() {
          isSpeakingDynamic[index] = false;
        });
        log("Speech completed for index $index");
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      countryDetails();
      _scrollController.addListener(_scrollListener);
    });
  }

  void countryDetails(){
    if (!mounted) return;

    Provider.of<SecondBottomViewModel>(context, listen: false).countryDetailsApi(
        id: widget.id,
      context: context,
      onSuccess: (CountryDetailModelClass model) {
        final titleDescriptions = model.data?.country?.titleDescriptions;

        if (titleDescriptions != null) {
          setState(() {
            textList.clear();
            isSpeakingDynamic.clear();
            isVisibilityDynamic.clear();
            textList.addAll(titleDescriptions.map((e) => e.description ?? ""));
            isSpeakingDynamic = List.generate(textList.length, (index) => false);
            isVisibilityDynamic = List.generate(textList.length, (index) => false);
          });
        }
      },

    );
  }


  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();

    flutterTts.stop();
  }



  @override
  Widget build(BuildContext context) {
    final Brightness brightness = Theme.of(context).brightness;
    final bool isDarkMode = brightness == Brightness.dark;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light.copyWith(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDarkMode ? Brightness.light : Brightness.dark,
      ),
      child: Scaffold(
        body: SafeArea(
          child: Consumer<SecondBottomViewModel>(builder: (context, value, child) {
            switch(value.countryDetailsList.status) {
              case Status.loading:
                return Center(child: CircularProgressIndicator(),);
              case Status.completed:
                final list = value.countryDetailsList.data;
                final countryDetailsItems = list?.data?.country;
                final countryContact = list?.data?.country?.countryContact;

                return SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Stack(
                        children: [
                          CarouselSlider(
                            carouselController: carouselController,
                            options: CarouselOptions(
                              enableInfiniteScroll: false,
                              aspectRatio: Utils.aspectRatioOfImage,
                              viewportFraction: 1.0,
                              autoPlay: false,
                              onPageChanged: (ind, reason) {
                                setState(() {
                                  _current = ind;
                                });
                              },
                            ),
                            items: countryDetailsItems!.headerImageList!.map<Widget>((data) {
                              return CachedNetworkImage(
                                imageUrl: baseImageUrl + data,
                                fit: BoxFit.fill,
                                placeholder: (context, url) => Center(
                                  child: CircularProgressIndicator(color: appTheme.backGroundColor),
                                ),
                                errorWidget: (context, url, error) => Icon(Icons.error),
                              );
                            }).toList(),
                          ),

                          // Gradient Overlay
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Colors.black.withOpacity(0.1),
                                    Colors.black.withOpacity(0.2),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.only(top: 20.0, left: 16.0),
                            child: InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: Image.asset("assets/images/v3/back_details.png", scale: 2.7, height: 30),
                            ),
                          ),

                          Positioned(
                            left: 16,
                            right: 16,
                            bottom: 16,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                // Country Name (Safe Null Check)
                                Text(
                                  // _countryDetailControllerClass.countryDetailModelClass!.countryDetailModelClassdata!.country!.name ?? "Unknown Country",
                                  "",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 16,
                                    fontFamily: "Onest",
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                SizedBox(height: 18),
                                // Description & Buttons Row
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Row(
                                      children: [
                                        CommonIcon.shareIcon(
                                            onTap: () {
                                              String shareText = 'Title : ${countryDetailsItems.name},\n'
                                                  'description : ${Utils.parseHtmlString(countryDetailsItems.description ?? "")}\n';
                                              String? imagePath = "$baseImageUrl${countryDetailsItems.headerImage}";
                                              log("onShareButtonPress ==> $shareText");
                                              ShareData.shareFileAndText(shareText, imagePath);
                                              print('Share button clicked');
                                            },
                                            borderWidth: 1,
                                            icon: true),
                                        SizedBox(width: 16),
                                        CommonIcon.favIcon(
                                          onTap: () {
                                            value.addToFavoriteDetails(id: countryDetailsItems.id, module: 'country');
                                            if (value.isFavorite) {
                                              value.setFavorite(false);
                                            } else {
                                              value.setFavorite(true);
                                            }
                                          },
                                          borderWidth: 1,
                                          icon: value.isFavorite,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      ListView.builder(
                        itemCount: countryDetailsItems.titleDescriptions?.length ?? 0,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          if (index >= textList.length) return SizedBox();
                          var titleDescriptions = countryDetailsItems.titleDescriptions?[index];
                          return Column(
                            children: [
                              Container(
                                margin: EdgeInsets.symmetric(horizontal: 25, vertical: 5),
                                padding: EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  border: Border.all(color: appTheme.outLineBorderEditTextColor),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Text(
                                          Utils.parseHtmlString(titleDescriptions?.title ?? ""),
                                          style: TextStyle(
                                            fontFamily: "Onest",
                                            overflow: TextOverflow.clip,
                                          ),
                                          maxLines: 1,
                                        )),
                                    Row(
                                      children: [
                                        InkWell(
                                            onTap: () {
                                              toggleSpeechDynamic(index);
                                            },
                                            child: Image.asset(
                                              isSpeakingDynamic[index] ? "assets/images/v3/audio_on.png" : "assets/images/v3/audio_off.png",
                                              scale: 2,
                                              height: 30,
                                            )),
                                        SizedBox(
                                          width: 5,
                                        ),
                                        InkWell(
                                            onTap: () {
                                              setState(() {
                                                isVisibilityDynamic[index] = !isVisibilityDynamic[index];
                                                log("isVisibilityDynamic==> ${isVisibilityDynamic[index]}");
                                              });
                                            },
                                            child: Image.asset(
                                              isVisibilityDynamic[index] ? "assets/images/v3/remove_des.png" : "assets/images/v3/add_des.png",
                                              scale: 2,
                                              height: 30,
                                            )),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                              AnimatedSize(
                                duration: Duration(milliseconds: 300),
                                alignment: Alignment.topCenter,
                                child: Container(
                                  margin: const EdgeInsets.fromLTRB(25, 0, 20, 0),
                                  padding: EdgeInsets.only(left: 8),
                                  height: isVisibilityDynamic[index] ? null : 0,
                                  child: Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        Utils.parseHtmlString(titleDescriptions?.description ?? ""),
                                        style: TextStyle(fontFamily: "Onest"),
                                      )),
                                ),
                              ),
                              SizedBox(height: 10),

                              Visibility(
                                  visible: isVisibilityDynamic[index],
                                  child: Divider(
                                    thickness: 1,
                                  )),
                            ],
                          );
                        },
                      ),

                      if(_current == 0)...[
                        Scrollbar(
                          child: SingleChildScrollView(
                            physics: NeverScrollableScrollPhysics(),
                            // physics: AlwaysScrollableScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(25, 1, 20, 0),
                              child: HtmlWidget(countryDetailsItems.legalInfo ?? ""),
                            ),
                          ),
                        )
                      ],

                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 1),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                "Organizaciones de apoyo relacionadas",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(fontFamily: "Onest", fontSize: 14, fontWeight: FontWeight.w600, color: appTheme.textColor2),
                              ),
                            ),
                            Row(
                              children: [
                                InkWell(
                                    onTap: isAtStart ? null : scrollLeft,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(
                                        "assets/images/v3/left_arrow.png",
                                        height: 15,
                                        scale: 3,
                                        color: isAtStart ? Colors.grey : Colors.black,
                                      ),
                                    )),
                                SizedBox(
                                  width: 5,
                                ),
                                InkWell(
                                    onTap: isAtEnd ? null : scrollRight,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Image.asset(
                                        "assets/images/v3/right_arrow.png",
                                        height: 15,
                                        scale: 3,
                                        color: isAtEnd ? Colors.grey : Colors.black,
                                      ),
                                    )),
                              ],
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 185,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 20, right: 20),
                          child: value.isLoadingCountry
                              ? Center(
                            child: CircularProgressIndicator(color: appTheme.backGroundColor),
                          )
                              : countryDetailsItems.countryContact == null
                              ? Center(child: Text("No se encontraron datos"),)
                              : ListView.builder(
                            controller: _scrollController,
                            scrollDirection: Axis.horizontal,
                            physics: BouncingScrollPhysics(),
                            itemCount: countryDetailsItems.countryContact!.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () {
                                  value.contactInfoVisibilityList[index] = false;
                                  Navigator.push(context, MaterialPageRoute(builder: (context) => PaisesDetailContactScreen(id: index,)));
                                  log("country ===> $index");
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
                                              imageUrl: countryDetailsItems.countryContact?[index].logo ?? "",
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
                                            countryDetailsItems.countryContact?[index].name ?? "",
                                            style: TextStyle(color: appTheme.active, fontFamily: "Onest", fontWeight: FontWeight.bold, fontSize: 14, overflow: TextOverflow.ellipsis),
                                            maxLines: 3,
                                          ),
                                        ),
                                        Spacer(),
                                        Align(
                                          alignment: Alignment.bottomRight,
                                          child: Padding(
                                            padding: EdgeInsets.fromLTRB(0, 0, 15, 15),
                                            child: InkWell(
                                                onTap: () {},
                                                child: Image.asset(
                                                  "assets/images/v3/right_arrow.png",
                                                  height: 15,
                                                  scale: 3,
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

                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                );
              case Status.error:
                return Center(child: Text(value.countryDetailsList.message ?? "Error al cargar datos"),);
              default:
                return SizedBox.shrink();
            }
          },),
        ),

      ),
    );
  }
}
