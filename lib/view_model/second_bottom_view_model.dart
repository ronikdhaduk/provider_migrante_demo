import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:provider_migrante_demo/data/response/api_response.dart';
import 'package:provider_migrante_demo/model/add_to_favorite_model_class.dart';
import 'package:provider_migrante_demo/model/country_detail_model_class.dart';
import 'package:provider_migrante_demo/model/country_list_model_class.dart';
import 'package:provider_migrante_demo/repository/second_page_repository.dart';

class SecondBottomViewModel extends ChangeNotifier{
  final secondPageRepo = SecondPageRepository();
  ApiResponse<CountryListModelClass> countryList = ApiResponse.loading();
  ApiResponse<CountryDetailModelClass> countryDetailsList = ApiResponse.loading();
  ApiResponse<AddToFavoriteModelClass> addToFavoriteModelClass = ApiResponse.loading();
  List<bool> _contactInfoVisibilityList = [];
  List<bool> get contactInfoVisibilityList => _contactInfoVisibilityList;

  void initCountryContactList(int size) {
    _contactInfoVisibilityList = List<bool>.filled(size, false);
  }

  void toggleVisibility(int index) {
    _contactInfoVisibilityList[index] = !_contactInfoVisibilityList[index];
    notifyListeners();
  }

  void setVisibility(int index, bool value) {
    _contactInfoVisibilityList[index] = value;
    notifyListeners();
  }

  bool _isFavorite = false;
  bool get isFavorite => _isFavorite;

  bool _isLoadingCountry = false;
  bool get isLoadingCountry => _isLoadingCountry;


  void setFavorite(bool value){
    _isFavorite = value;
    notifyListeners();
  }

  void setLoadingCountry(bool value){
    _isLoadingCountry = value;
    notifyListeners();
  }

  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  void safeNotifyListeners() {
    if (!_disposed) notifyListeners();
  }


  Future<void> countryListApi({text,BuildContext? context})async{
    try{
      countryList = ApiResponse.loading();
      safeNotifyListeners();

      final response = await secondPageRepo.countryList(searchText: text);

      if (response.status == true) {
        countryList = ApiResponse.completed(response);
        log("Data loaded countryListApi: ${response.data?.countryList?.length} items");
        log("Data loaded countryListApi name==> : ${response.data?.countryList?.first.name} ");

      } else {
        safeNotifyListeners();
        if (context != null) {
          // SnackbarHelper.show(
          //   context: context,
          //   title: "No se han encontrado noticias",
          //   message: "Por favor vuelva a intentarlo más tarde",
          // );
        }
      }
      safeNotifyListeners();

    }catch(e){
      countryList = ApiResponse.loading();
      log("Error goalListApi()=> : $e");
      safeNotifyListeners();
    }
  }


  Future<void> countryDetailsApi({required int id, BuildContext? context, Function(CountryDetailModelClass)? onSuccess,}) async {
    try {
      countryDetailsList = ApiResponse.loading();
      safeNotifyListeners();

      final response = await secondPageRepo.countryDetail(id: id);

      if (response.status == true && response.data != null) {
        countryDetailsList = ApiResponse.completed(response);
        log("response.data?.country?.isFavorite===> ${response.data?.country?.isFavorite} ");

        if(response.data?.country?.isFavorite == 1){
          setFavorite(true);
        }else{
          setFavorite(false);
        }
        initCountryContactList(countryDetailsList.data?.data?.country?.countryContact?.length ?? 0);

        log("countryContact Data: ${countryDetailsList.data}");
        log("countryContact length: ${countryDetailsList.data?.data?.country?.countryContact?.length}");
        log("countryDetailsList: $countryDetailsList");
        log("Data loaded countryDetailsList: ${response.data?.country?.name}");
        onSuccess?.call(response);

      } else {
        if (context != null) {
          // SnackbarHelper.show(
          //   context: context,
          //   title: "No se han encontrado noticias",
          //   message: "Por favor vuelva a intentarlo más tarde",
          // );
        }
        countryDetailsList = ApiResponse.error("No data found");
      }
    } catch (e) {
      countryDetailsList = ApiResponse.error(e.toString());
      log("Error loading data: $e");
    }
    safeNotifyListeners();
  }


  Future<void> addToFavoriteDetails({id, module})async{
    try{
      addToFavoriteModelClass = ApiResponse.loading();
      safeNotifyListeners();
      final respone = await secondPageRepo.addToFavorite(id: id, module: module);
      log("addToFavoriteApi==> ${respone.status}");

      if(module == "country"){
        log("countryListApi() call...");
        countryListApi(text: '');
      }
    }catch(e){
      addToFavoriteModelClass = ApiResponse.loading();
      log("Error addToFavoriteApi : $e");
    }
  }



}