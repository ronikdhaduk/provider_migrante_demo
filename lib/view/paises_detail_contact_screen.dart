import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_migrante_demo/res/components/ShareData.dart';
import 'package:provider_migrante_demo/res/components/common_icon.dart';
import 'package:provider_migrante_demo/res/components/custom_app_bar.dart';
import 'package:provider_migrante_demo/res/theme/base_theme.dart';
import 'package:provider_migrante_demo/utils/utils.dart';
import 'package:provider_migrante_demo/view_model/second_bottom_view_model.dart';

class PaisesDetailContactScreen extends StatefulWidget {
  final int id;
  const PaisesDetailContactScreen({super.key, required this.id});

  @override
  State<PaisesDetailContactScreen> createState() => _PaisesDetailContactScreenState();
}

class _PaisesDetailContactScreenState extends State<PaisesDetailContactScreen> {

  final SecondBottomViewModel secondBottomViewModel = SecondBottomViewModel();
  bool popUp = true;
  bool isChecked = false;
  late SecondBottomViewModel _viewModel;

  void _toggleContactInfoVisibility(int index) {
    Provider.of<SecondBottomViewModel>(context, listen: false).toggleVisibility(index);
  }


  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.setVisibility(widget.id, true);
    });

  }

  @override
  void dispose() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _viewModel.setVisibility(widget.id, false);
    });
    super.dispose();
  }


  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewModel = Provider.of<SecondBottomViewModel>(context, listen: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: "Organizaciones", backgroundColor: appTheme.active2,context: context),
      body: Container(
        color: Colors.white,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Visibility(
              visible: popUp,
              child: Container(
                height: 170,
                width: double.infinity,
                color: Color(0XFF00BA93),
                child: Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Align(
                        alignment: Alignment.topRight,
                        child: InkWell(
                            onTap: (){
                              setState(() {
                                popUp = false;
                              });
                            },
                            child: Image.asset("assets/images/v3/close.png", height: 25, scale: 3,)),
                      ),

                      Text("Encuentra ayuda cerca de ti",
                        style: TextStyle(fontWeight: FontWeight.w600, color: appTheme.white, fontSize: 16, fontFamily: "Onest"),
                      ),
                      SizedBox(height: 5,),
                      Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: Text("Accede a organizaciones de apoyo humanitario y legal. Contacta y ubica fácilmente las entidades que pueden asistirte.",
                          overflow: TextOverflow.ellipsis,maxLines: 3,
                          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 14,color: appTheme.white, fontFamily: "Onest"),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            Consumer<SecondBottomViewModel>(builder: (context, value, child) {
              final countryDetailItem = value.countryDetailsList.data?.data?.country;
              return Expanded(
                flex: 1,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
                  child: value.isLoadingCountry
                      ? Center(
                    child: CircularProgressIndicator(
                        color: appTheme.backGroundColor),
                  )
                      : countryDetailItem?.countryContact == null
                      ? Center(child: Text("Datos no encontrados "))
                      : ListView.builder(
                    itemCount: countryDetailItem?.countryContact!.length,
                    itemBuilder: (context, index) {
                      final contact = countryDetailItem?.countryContact![index];
                      final isVisible = value.contactInfoVisibilityList[index];

                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 5),
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(25),
                            border: isVisible != true ? Border.all(color: Colors.grey.shade300) : Border.all(color: Colors.transparent)
                        ),
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 15),
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                                child: Row(
                                  children: [
                                    CachedNetworkImage(
                                        width: 40,
                                        height: 40,
                                        imageUrl:
                                        contact?.logo.toString() ?? "",
                                        fit: BoxFit.fill,
                                        // fit: BoxFit.fill,
                                        placeholder: (context, url) =>
                                            Center(
                                              child: CircularProgressIndicator(
                                                  color: appTheme
                                                      .backGroundColor),
                                            ),
                                        errorWidget: (context, url,
                                            error) =>
                                            Icon(Icons.error)),
                                    SizedBox(width: 10,),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            contact?.name.toString() ?? "",
                                            maxLines: 1,
                                            overflow: TextOverflow.clip,
                                            style: TextStyle(
                                                fontSize: 16,
                                                fontFamily: "Onest",
                                                fontWeight: FontWeight.bold,
                                                color: appTheme.active2),
                                          ),
                                          SizedBox(height: 5,),
                                          Text(
                                            "Ayuda humanitaria / Apoyo legal ",
                                            maxLines: 1,
                                            overflow: TextOverflow.clip,
                                            style: TextStyle(
                                                fontSize: 14,
                                                fontFamily: "Onest",
                                                fontWeight: FontWeight.w600,
                                                color: Colors.black.withOpacity(0.5)),
                                          ),
                                        ],
                                      ),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        _toggleContactInfoVisibility(index);
                                      },
                                      child: isVisible
                                          ? Image.asset("assets/images/v3/remove.png", scale: 3,)
                                          : Image.asset("assets/images/v3/add.png", scale: 3,),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 3,
                              ),
                              Padding(
                                padding: const EdgeInsets.only(right: 15.0),
                                child: Divider(thickness: 1, color: Colors.grey.shade300,),
                              ),
                              !isVisible ? Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 15,),
                                child: Text(
                                    contact?.otherInfo.toString() ?? "",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontFamily: "Onest",
                                        fontWeight: FontWeight.w400,
                                        color: appTheme.active
                                    )),
                              ) : Container(),
                              if (isVisible)...[
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 15,),
                                  child: Text(
                                      contact?.otherInfo.toString() ?? "",
                                      style: TextStyle(
                                          fontSize: 14,
                                          fontFamily: "Onest",
                                          fontWeight: FontWeight.w400,
                                          color: appTheme.active
                                      )),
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
                                                String shareText =
                                                    'Title : ${contact?.name.toString() ?? ""},\n'
                                                    'description : ${contact?.otherInfo.toString() ?? ""}\n';
                                                String? imagePath = contact?.logo.toString() ?? "";
                                                log("onShareButtonPress ==> $shareText");
                                                ShareData.shareFileAndText(shareText, imagePath);
                                                print('Share button clicked');
                                              }),
                                              icon: true,
                                              borderWidth: 1,
                                              color: appTheme.active2
                                          ),

                                          SizedBox(width: 20,),
                                          CommonIcon.eMailIcon(
                                              onTap: (() {
                                                Utils.makeEmail(contact?.emailList![0].toString() ?? "");
                                              }),
                                              borderWidth: 1,
                                              color: appTheme.active2
                                          ),
                                          SizedBox(width: 20,),
                                          CommonIcon.callIcon(
                                              onTap: (() {
                                                Utils.makePhoneCall(contact?.phoneList![0].toString() ?? "");

                                              }),
                                              borderWidth: 1,
                                              color: appTheme.active2
                                          ),
                                        ],
                                      ),
                                      ElevatedButton(
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: appTheme.backGroundColor,
                                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50.0)),
                                            // fixedSize: Size(MediaQuery.of(context).size.width * 0.10, 40),
                                          ),
                                          onPressed: () {
                                            if(contact?.latitude != null && contact?.longitude != null){
                                              Utils.openGoogleMapsApp(contact!.latitude.toString(), contact.longitude.toString());
                                              log("lat ${contact.latitude}");
                                              log("long ${contact.longitude}");
                                            }else{
                                              log("lat-long null");
                                              showDialog(
                                                context: context,
                                                builder: (context) {
                                                  bool isCheckedLocal = isChecked; // Local variable to maintain state

                                                  return Center(
                                                    child: Material(
                                                      borderRadius: BorderRadius.circular(25),
                                                      color: Colors.white,
                                                      child: Container(
                                                        height: 350,
                                                        width: 300,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(25),
                                                          color: Colors.white,
                                                        ),
                                                        child: Padding(
                                                          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 28.0),
                                                          child: StatefulBuilder(
                                                            builder: (context, setStateDialog) {
                                                              return Column(
                                                                mainAxisAlignment: MainAxisAlignment.center,
                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                children: [
                                                                  Image.asset("assets/images/v3/direction.png", height: 60),
                                                                  Text(
                                                                    "Tu ubicación está segura",
                                                                    style: TextStyle(
                                                                      fontFamily: "Onest",
                                                                      fontWeight: FontWeight.w600,
                                                                      fontSize: 13,
                                                                      color: appTheme.active,
                                                                      height: 3.0,
                                                                    ),
                                                                  ),
                                                                  Text(
                                                                    "No necesitas compartir tu ubicación para ver las organizaciones cercanas. Tu privacidad está protegida",
                                                                    textAlign: TextAlign.center,
                                                                    style: TextStyle(
                                                                      fontFamily: "Onest",
                                                                      fontWeight: FontWeight.w600,
                                                                      fontSize: 13,
                                                                      color: appTheme.black.withOpacity(0.4),
                                                                      height: 2,
                                                                    ),
                                                                  ),
                                                                  // SizedBox(height: 20),
                                                                  Row(
                                                                    children: [
                                                                      Checkbox(
                                                                        value: isCheckedLocal,
                                                                        onChanged: (bool? value) {
                                                                          setStateDialog(() {
                                                                            isCheckedLocal = value!;
                                                                          });
                                                                        },
                                                                        activeColor: appTheme.backGroundColor,
                                                                      ),
                                                                      SizedBox(width: 10),
                                                                      Expanded(
                                                                        child: Text(
                                                                          "No volver a mostrar este mensaje",
                                                                          maxLines: 1,
                                                                          overflow: TextOverflow.ellipsis,
                                                                          style: TextStyle(
                                                                            fontFamily: "Onest",
                                                                            fontWeight: FontWeight.w500,
                                                                            fontSize: 12,
                                                                            color: appTheme.black.withOpacity(0.5),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                  SizedBox(height: 10),
                                                                  ElevatedButton(
                                                                    style: ElevatedButton.styleFrom(
                                                                      backgroundColor: appTheme.backGroundColor,
                                                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50.0)),
                                                                      fixedSize: Size(MediaQuery.of(context).size.width * 0.60, 50),
                                                                    ),
                                                                    onPressed: () {
                                                                      setState(() {
                                                                        isChecked = isCheckedLocal;

                                                                        log("isChecked $isChecked");
                                                                      });
                                                                      Navigator.pop(context);
                                                                    },
                                                                    child: Text(
                                                                      "Entendido",
                                                                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w400, fontFamily: "Onest"),
                                                                    ),
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                                },
                                              );
                                            }

                                          },
                                          child: Text("Ver ubicación")
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },)


          ],
        ),
      ),
    );
  }
}
