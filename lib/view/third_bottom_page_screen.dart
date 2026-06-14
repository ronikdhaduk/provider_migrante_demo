import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/data/response/status.dart';
import 'package:provider_migrante_demo/res/app_url.dart';
import 'package:provider_migrante_demo/res/components/ShareData.dart';
import 'package:provider_migrante_demo/res/components/common_icon.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view_model/third_bottom_view_model.dart';

class ThirdBottomPageScreen extends StatefulWidget {
  const ThirdBottomPageScreen({super.key});

  @override
  State<ThirdBottomPageScreen> createState() => _ThirdBottomPageScreenState();
}

class _ThirdBottomPageScreenState extends State<ThirdBottomPageScreen> {
  void _toggleContactInfoVisibility(int index) {
    Provider.of<ThirdBottomViewModel>(context, listen: false).toggleVisibility(index);
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Organizaciones", backgroundColor: appTheme.active2, showBack: false, context: context),
      body: Consumer<ThirdBottomViewModel>(
        builder: (context, value, child) {
          switch (value.countryList.status) {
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
                    height: 20,
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                    child: DropdownButtonHideUnderline(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: appTheme.white,
                          borderRadius: BorderRadius.circular(50), // Rounded corners
                          border: Border.all(color: Color(0xffECECEC)), // Border color
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 2),
                          child: DropdownButton<int>(
                            value: value.selectedCountryIndex,
                            onChanged: (int? newIndex) {
                              if (newIndex != null) {
                                value.setSelectedCountryIndex(newIndex);
                                value.countryDetailsApi(id: countryItems[newIndex].id ?? 0,);
                              }
                            },
                            borderRadius: BorderRadius.circular(17),
                            isExpanded: true,
                            icon: Padding(
                              padding: const EdgeInsets.only(right: 10), // Moves dropdown icon left
                              child: Icon(Icons.arrow_drop_down, color: Colors.black),
                            ),
                            items: countryItems.asMap().entries.map<DropdownMenuItem<int>>((entry) {
                              int index = entry.key;
                              var country = entry.value;
                              List<String> imageUrlList = countryItems[index].headerImage!.split(',');
                              return DropdownMenuItem<int>(
                                value: index,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Row(
                                    children: [
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(50),
                                        child: CachedNetworkImage(
                                          height: 30,
                                          width: 30,
                                          imageUrl: "$baseImageUrl${imageUrlList[0]}",
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) => CircularProgressIndicator(color: appTheme.backGroundColor),
                                          errorWidget: (context, url, error) => Icon(Icons.error),
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Text(
                                        country.name ?? "",
                                        style: TextStyle(fontFamily: "Onest", fontWeight: FontWeight.w500, color: appTheme.active, fontSize: 14),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                      child: Consumer<ThirdBottomViewModel>(
                        builder: (context, value, child) {
                          switch (value.countryDetailsList.status) {
                            case Status.loading:
                              return Center(child: CircularProgressIndicator());
                            case Status.completed:
                              final list = value.countryDetailsList.data;
                              final countryDetailsItems = list?.data?.country;

                              if (countryDetailsItems?.countryContact == null) {
                                return Center(child: Text("No se encontraron datos"));
                              }
                              return ListView.builder(
                                itemCount: countryDetailsItems?.countryContact!.length,
                                itemBuilder: (context, index) {
                                  final contact = countryDetailsItems!.countryContact![index];
                                  final isVisible = value.contactInfoVisibilityList[index];

                                  return Container(
                                    margin: EdgeInsets.symmetric(vertical: 5),
                                    decoration: BoxDecoration(
                                        color: Colors.grey.shade100.withOpacity(0.8),
                                        borderRadius: BorderRadius.circular(25),
                                        border: isVisible != true ? Border.all(color: Colors.grey.shade300) : Border.all(color: Colors.transparent)),
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 15),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(horizontal: 15.0),
                                            child: Row(
                                              children: [
                                                CachedNetworkImage(
                                                    width: 40,
                                                    height: 40,
                                                    imageUrl: contact.logo.toString(),
                                                    fit: BoxFit.fill,
                                                    // fit: BoxFit.fill,
                                                    placeholder: (context, url) => Center(
                                                          child: CircularProgressIndicator(color: appTheme.backGroundColor),
                                                        ),
                                                    errorWidget: (context, url, error) => Icon(Icons.error)),
                                                SizedBox(
                                                  width: 10,
                                                ),
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(
                                                        contact.name ?? "",
                                                        maxLines: 1,
                                                        overflow: TextOverflow.clip,
                                                        style: TextStyle(fontSize: 16, fontFamily: "Onest", fontWeight: FontWeight.bold, color: appTheme.active2),
                                                      ),
                                                      SizedBox(
                                                        height: 5,
                                                      ),
                                                      Text(
                                                        contact.otherInfo ?? "",
                                                        maxLines: 1,
                                                        overflow: TextOverflow.clip,
                                                        style: TextStyle(fontSize: 14, fontFamily: "Onest", fontWeight: FontWeight.w600, color: Colors.black.withOpacity(0.5)),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    _toggleContactInfoVisibility(index);
                                                  },
                                                  child: isVisible
                                                      ? Image.asset(
                                                          "assets/images/v3/remove.png",
                                                          scale: 3,
                                                        )
                                                      : Image.asset(
                                                          "assets/images/v3/add.png",
                                                          scale: 3,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(right: 15.0),
                                            child: Divider(
                                              thickness: 1,
                                              color: Colors.grey.shade300,
                                            ),
                                          ),
                                          !isVisible
                                              ? Padding(
                                                  padding: const EdgeInsets.symmetric(
                                                    horizontal: 15,
                                                  ),
                                                  child: Text(contact.otherInfo.toString(),
                                                      maxLines: 2,
                                                      overflow: TextOverflow.ellipsis,
                                                      style: TextStyle(fontSize: 14, fontFamily: "Onest", fontWeight: FontWeight.w400, color: appTheme.active)),
                                                )
                                              : Container(),
                                          if (isVisible) ...[
                                            Padding(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 15,
                                              ),
                                              child: Text(contact.otherInfo.toString(), style: TextStyle(fontSize: 14, fontFamily: "Onest", fontWeight: FontWeight.w400, color: appTheme.active)),
                                            ),
                                            SizedBox(
                                              height: 15,
                                            ),
                                            Padding(
                                              padding: const EdgeInsets.symmetric(horizontal: 15),
                                              child: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  Row(
                                                    children: [
                                                      CommonIcon.shareIcon(
                                                          onTap: (() {
                                                            String shareText = 'Title : ${contact.name.toString()},\n'
                                                                'description : ${contact.otherInfo.toString()}\n';
                                                            String? imagePath = contact.logo.toString();
                                                            log("onShareButtonPress ==> $shareText");
                                                            ShareData.shareFileAndText(shareText, imagePath);
                                                            print('Share button clicked');
                                                          }),
                                                          icon: true,
                                                          borderWidth: 1,
                                                          color: appTheme.active2),
                                                      SizedBox(
                                                        width: 20,
                                                      ),
                                                      CommonIcon.eMailIcon(
                                                          onTap: (() {
                                                            Utils.makeEmail(contact.emailList![0].toString());
                                                          }),
                                                          borderWidth: 1,
                                                          color: appTheme.active2),
                                                      SizedBox(
                                                        width: 20,
                                                      ),
                                                      CommonIcon.callIcon(
                                                          onTap: (() {
                                                            Utils.makePhoneCall(contact.phoneList![0].toString());
                                                          }),
                                                          borderWidth: 1,
                                                          color: appTheme.active2),
                                                    ],
                                                  ),
                                                  ElevatedButton(
                                                      style: ElevatedButton.styleFrom(
                                                        backgroundColor: appTheme.backGroundColor,
                                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50.0)),
                                                        // fixedSize: Size(MediaQuery.of(context).size.width * 0.10, 40),
                                                      ),
                                                      onPressed: () {
                                                        // if(contact.latitude != null && contact.longitude != null){
                                                        // openGoogleMapsApp(contact.latitude.toString(), contact.longitude.toString());
                                                        // log("lat ${contact.latitude}");
                                                        // log("long ${contact.longitude}");
                                                        // }else{
                                                        // log("lat-long null");
                                                        // }
                                                      },
                                                      child: Text("Ver ubicación"))
                                                ],
                                              ),
                                            ),
                                            // SizedBox(height: 3),
                                          ],
                                        ],
                                      ),
                                    ),
                                  );
                                },
                              );
                            case Status.error:
                              return Center(
                                child: Text(value.countryList.message ?? "Error al cargar datos"),
                              );
                            default:
                              return SizedBox.shrink();
                          }
                        },
                      ),
                    ),
                  )
                ],
              );
            case Status.error:
              return Center(
                child: Text(value.countryList.message ?? "Error al cargar datos"),
              );
            default:
              return SizedBox.shrink();
          }
        },
      ),
    );
  }
}
