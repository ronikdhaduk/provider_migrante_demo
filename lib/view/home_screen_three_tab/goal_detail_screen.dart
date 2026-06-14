import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/common_icon.dart';

import '../../model/goal_detail_model_class.dart';
import '../../res/components/ShareData.dart';
import '../../res/theme/base_theme.dart';
import '../../utils/utils.dart';
import '../../view_model/first_bottom_view_model.dart';

class GoalDetailScreen extends StatefulWidget {
  const GoalDetailScreen({super.key, this.id});
  final id;

  @override
  State<GoalDetailScreen> createState() => _GoalDetailScreenState();
}

class _GoalDetailScreenState extends State<GoalDetailScreen> {

  final FlutterTts flutterTts = FlutterTts();
  List<bool> isSpeakingDynamic = [];
  List<bool> isVisibilityDynamic = [];
  var textList = [];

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


  void loadGoalDetail() {
    if (!mounted) return;

    Provider.of<FirstBottomViewModel>(context, listen: false).goalDetailsApi(
      id: widget.id,
      context: context,
      onSuccess: (GoalDetailModelClass model) {
        final titleDescriptions = model.goalDetailModelClassDataData?.goal?.titleDescriptions;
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
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      loadGoalDetail();
    });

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
          child: Consumer<FirstBottomViewModel>(builder: (context, value, child) {
            switch(value.goalDetailsList.status) {
              case Status.loading:
                return CommonIcon.loadingWidget();
              case Status.completed:
                final obj = value.goalDetailsList.data;
                if (obj == null) {
                  return Center(child: Text("Datos no encontrados"));
                }
                return Stack(
                  children: [
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            // height: 350,
                            child: AspectRatio(
                              aspectRatio: Utils.aspectRatioOfImage,
                              child: Stack(
                                children: [
                                  // Background Image
                                  SizedBox(
                                    // height: 350,
                                    // width: double.infinity,
                                    child: CachedNetworkImage(
                                      imageUrl: "${AppUrl.baseUrlImage}${obj.goalDetailModelClassDataData?.goal?.featureImage}",
                                      width: double.maxFinite,
                                      height: double.maxFinite,
                                      fit: BoxFit.fill,
                                      placeholder: (context, url) => Center(
                                        child: CircularProgressIndicator(color: appTheme.backGroundColor),
                                      ),
                                      errorWidget: (context, url, error) => Icon(Icons.error),
                                    ),
                                  ),

                                  // Gradient Overlay with same height
                                  Container(
                                    // height: 350,
                                    // width: double.infinity,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.black.withOpacity(0.1),
                                          Colors.black.withOpacity(0.4),
                                        ],
                                      ),
                                    ),
                                  ),
                                  // Content Overlay
                                  SafeArea(
                                    child: Padding(
                                      padding: const EdgeInsets.all(16.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          InkWell(
                                              onTap: () {
                                                Navigator.pop(context);
                                              },
                                              child: Image.asset(
                                                "assets/images/v3/back_details.png",
                                                scale: 2.7,
                                                height: 30,
                                              )),
                                          Spacer(),

                                          // Spain Title
                                          Text(
                                            "",
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 16,
                                              fontFamily: "Onest",
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          SizedBox(height: 3),

                                          SizedBox(height: 3),
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              // Subtitle
                                              Expanded(
                                                child: Text(Utils.parseHtmlString(""),
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontFamily: "Onest",
                                                      fontSize: 18,
                                                    ),
                                                    maxLines: 2,
                                                    overflow: TextOverflow.ellipsis),
                                              ),
                                              Row(
                                                children: [
                                                  CommonIcon.shareIcon(
                                                      onTap: () {
                                                        String shareText = 'Title : ${obj.goalDetailModelClassDataData?.goal?.title},\n'
                                                            'description : ${Utils.parseHtmlString(obj.goalDetailModelClassDataData?.goal?.description ?? "")}\n';
                                                        String? imagePath = obj.goalDetailModelClassDataData?.goal?.image;
                                                        log("onShareButtonPress ==> $shareText");
                                                        ShareData.shareFileAndText(shareText, imagePath!);
                                                        print('Share button clicked');
                                                      },
                                                      borderWidth: 1,
                                                      icon: true),
                                                  SizedBox(width: 16),
                                                  CommonIcon.favIcon(
                                                      onTap: () {
                                                        value.addToFavoriteApi(id: obj.goalDetailModelClassDataData?.goal?.id,
                                                          module: 'goal',type: "",
                                                          isFavorite: obj.goalDetailModelClassDataData?.goal?.is_favorite,
                                                        );

                                                        if (value.isFavorite) {
                                                          value.setFavorite(false);
                                                        } else {
                                                          value.setFavorite(true);
                                                        }
                                                      },
                                                      borderWidth: 1,
                                                      icon: value.isFavorite)
                                                ],
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 20),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          /// text to speech

                          SizedBox(height: 10),
                          ListView.builder(
                            itemCount: obj.goalDetailModelClassDataData?.goal?.titleDescriptions?.length ?? 0,
                            shrinkWrap: true,
                            physics: NeverScrollableScrollPhysics(),
                            itemBuilder: (context, index) {
                              var titleDescriptions = obj.goalDetailModelClassDataData?.goal?.titleDescriptions?[index];
                              return Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(25, 5, 20, 5),
                                    padding: EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(50),
                                      border: Border.all(color: appTheme.outLineBorderEditTextColor),
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                            child: Text(Utils.parseHtmlString(titleDescriptions?.title ?? ""),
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
                                  Container(
                                    margin: const EdgeInsets.fromLTRB(25, 5, 20, 5),
                                    padding: EdgeInsets.only(left: 8),
                                    child: Visibility(
                                        visible: isVisibilityDynamic[index],
                                        child: Align(
                                            alignment: Alignment.topLeft,
                                            child: Column(
                                              children: [
                                                Text(
                                                  Utils.parseHtmlString(titleDescriptions?.description ?? ""),
                                                  style: TextStyle(fontFamily: "Onest"),
                                                ),
                                                SizedBox(height: 10),
                                                Divider(thickness: 1,),
                                              ],
                                            ))),
                                  ),

                                ],
                              );
                            },
                          ),

                          Padding(
                            padding: EdgeInsets.fromLTRB(25, 25, 20, 25),
                            child: HtmlWidget(obj.goalDetailModelClassDataData?.goal?.description.toString() ?? 'No description available'),
                          ),
                          // SizedBox(height: 15.0),
                        ],
                      ),
                    )
                  ],
                );
              case Status.error:
                return Center(child: Text(value.newsList.message.toString()),);
              default:
                return SizedBox.shrink();
            }
          },),
        ),
      ),
    );
  }
}
