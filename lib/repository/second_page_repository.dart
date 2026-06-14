
import 'dart:developer';

import 'package:provider_migrante_demo/data/network/base_api_services.dart';
import 'package:provider_migrante_demo/data/network/network_api_service.dart';
import 'package:provider_migrante_demo/model/add_to_favorite_model_class.dart';
import 'package:provider_migrante_demo/model/country_detail_model_class.dart';
import 'package:provider_migrante_demo/model/country_list_model_class.dart';
import 'package:provider_migrante_demo/res/app_url.dart';

class SecondPageRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<CountryListModelClass> countryList({searchText}) async {
    try{
      Map<String, dynamic> fromBody = {
        "searchValue" : "$searchText",
      };
      dynamic response = await apiServices.postApiResponse(AppUrl.countryList, fromBody);
      return CountryListModelClass?.fromJson(response);
    }catch(e){
      log("SecondPageRepository countryList()=> $e");
      throw e;
    }
  }

  Future<CountryDetailModelClass> countryDetail({id}) async {
    try{
      Map<String, dynamic> fromBody = {};
      dynamic response = await apiServices.postApiResponse("${AppUrl.country}/$id", fromBody);
      return CountryDetailModelClass?.fromJson(response);
    }catch(e){
      log("SecondPageRepository countryDetail()=> $e");
      throw e;
    }
  }

  Future<AddToFavoriteModelClass> addToFavorite({id, module})async{
    try{
      Map<String, dynamic> fromBody = {
        "id" : "$id",
        "module_name" : "$module"
      };
      dynamic response = await apiServices.postApiResponse(AppUrl.isFavorite, fromBody);
      return AddToFavoriteModelClass?.fromJson(response);
    }catch(e){
      log("FirstPageRepository addToFavorite()=> $e");
      throw e;
    }
  }




}