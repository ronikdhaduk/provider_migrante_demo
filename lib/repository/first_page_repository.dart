
import 'dart:developer';

import 'package:provider_migrante_demo/data/network/base_api_services.dart';
import 'package:provider_migrante_demo/data/network/network_api_service.dart';
import 'package:provider_migrante_demo/model/add_to_favorite_model_class.dart';
import 'package:provider_migrante_demo/model/news_screen_model_class.dart';
import 'package:provider_migrante_demo/res/app_url.dart';

import '../model/goal_detail_model_class.dart';
import '../model/goal_screen_model_class.dart';
import '../model/news_detail_model_class.dart';

class FirstPageRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future getCountry()async{
    try{
      Map data = {};
      dynamic response = await apiServices.postApiResponse(AppUrl.headerNewsList, data);
      return response;
    }catch(e){
      log("FirstPageRepository getCountry()=> $e");
    }
  }

  Future<NewsScreenModelClassNew> goalNewsList(text, str) async {
    try{
      Map<String, dynamic> fromBody = {
        "searchValue" : "$text",
        "filter" : "$str",
      };
      dynamic response = await apiServices.postApiResponse(AppUrl.newsList, fromBody);
      return NewsScreenModelClassNew?.fromJson(response);
    }catch(e){
      log("FirstPageRepository goalNewsList()=> $e");
      throw e;
    }
  }

  Future<GoalScreenModelClass> goalGoalList(text) async {
    try{
      Map<String, dynamic> fromBody = {
        "searchValue" : "$text",
      };
      dynamic response = await apiServices.postApiResponse(AppUrl.goalList, fromBody);
      return GoalScreenModelClass?.fromJson(response);
    }catch(e){
      log("FirstPageRepository goalGoalListList()=> $e");
      throw e;
    }
  }


  Future<NewsDetailModelClass> newsDetail({id}) async {
    try{
      Map<String, dynamic> fromBody = {};
      dynamic response = await apiServices.postApiResponse("${AppUrl.news}/$id", fromBody);
      return NewsDetailModelClass?.fromJson(response);
    }catch(e){
      log("FirstPageRepository goalDetail()=> $e");
      throw e;
    }
  }

  Future<GoalDetailModelClass> goalDetail({id}) async {
    try{
      Map<String, dynamic> fromBody = {};
      dynamic response = await apiServices.postApiResponse("${AppUrl.goal}/$id", fromBody);
      return GoalDetailModelClass?.fromJson(response);
    }catch(e){
      log("FirstPageRepository goalDetail()=> $e");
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