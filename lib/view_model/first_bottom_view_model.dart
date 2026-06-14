import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:provider_migrante_demo/model/add_to_favorite_model_class.dart';
import 'package:provider_migrante_demo/model/news_screen_model_class.dart';
import 'package:provider_migrante_demo/repository/first_page_repository.dart';
import 'package:provider_migrante_demo/res/components/snackbar_helper.dart';

import '../data/response/api_response.dart';
import '../model/goal_detail_model_class.dart';
import '../model/news_detail_model_class.dart';
import '../model/goal_screen_model_class.dart';

class FirstBottomViewModel extends ChangeNotifier {
  final firstPageRepo = FirstPageRepository();
  ApiResponse<dynamic> imgList = ApiResponse.loading();

  ApiResponse<List<NewsScreenModelClassNewData>> newsList = ApiResponse.loading();
  ApiResponse<NewsDetailModelClass> newsDetailsList = ApiResponse.loading();
  ApiResponse<GoalDetailModelClass> goalDetailsList = ApiResponse.loading();
  ApiResponse<GoalScreenModelClass> goalList = ApiResponse.loading();
  ApiResponse<AddToFavoriteModelClass> addToFavoriteModelClass = ApiResponse.loading();

  bool _isFavorite = false;
  bool get isFavorite => _isFavorite;


  void setFavorite(bool value){
    _isFavorite = value;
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

  Future<void> getCountryApi() async {
    try {
      imgList = ApiResponse.loading();
      safeNotifyListeners();
      await firstPageRepo.getCountry().then((value){
        imgList = ApiResponse.completed(value);
        log("firstPageRepo imgList data==> ${imgList.data}");
        log("firstPageRepo imgList==> ${imgList}");
      }).onError((error, stackTrace){
        imgList = ApiResponse.error(error.toString());
      });
    } catch (e) {
      imgList = ApiResponse.error(e.toString());
    }
    safeNotifyListeners();
  }

  Future<void> goalNewsListApi({required String text, required String str, BuildContext? context,}) async {
    try {
      newsList = ApiResponse.loading();
      safeNotifyListeners();

      final response = await firstPageRepo.goalNewsList(text, str);

      if (response.status == true) {
        // Safely handle empty/null data
        final List<NewsScreenModelClassNewData> items = response.data ?? [];
        newsList = ApiResponse.completed(items);
        log("Data loaded NewsListApi: ${items.length} items");
      } else {
        if (context != null) {
          // SnackbarHelper.show(
          //   context: context,
          //   title: "No se han encontrado noticias",
          //   message: "Por favor vuelva a intentarlo más tarde",
          // );
        }
        // Set empty state (or error depending on your logic)
        newsList = ApiResponse.completed([]);
      }
    } catch (e) {
      newsList = ApiResponse.error(e.toString());
      log(" Error NewsListApi data loading: $e");
    }
    safeNotifyListeners();
  }

  Future<void> newsDetailsApi({
    required int id,
    BuildContext? context,
    Function(NewsDetailModelClass)? onSuccess,
  }) async {
    try {
      newsDetailsList = ApiResponse.loading();
      safeNotifyListeners();

      final rawResponse = await firstPageRepo.newsDetail(id: id);

      if (rawResponse.status == true && rawResponse.data != null) {
        newsDetailsList = ApiResponse.completed(rawResponse);
        log("rawResponse.data?.news?.is_favorite===> ${rawResponse.data?.news?.is_favorite} ");

        if(rawResponse.data?.news?.is_favorite == 1){
          setFavorite(true);
        }else{
          setFavorite(false);
        }

        log("goalDetailsList Data: ${newsDetailsList.data}");
        log("goalDetailsList: $newsDetailsList");
        log("Data loaded: ${rawResponse.data?.news?.title}");


        onSuccess?.call(rawResponse);
      } else {
        if (context != null) {
          SnackbarHelper.show(
            context: context,
            title: "No se han encontrado noticias",
            message: "Por favor vuelva a intentarlo más tarde",
          );
        }
        newsDetailsList = ApiResponse.error("No data found");
      }
    } catch (e) {
      newsDetailsList = ApiResponse.error(e.toString());
      log("Error loading data: $e");
    }
    safeNotifyListeners();
  }


  Future<void> goalDetailsApi({required int id, BuildContext? context, Function(GoalDetailModelClass)? onSuccess,}) async {
    try {
      goalDetailsList = ApiResponse.loading();
      safeNotifyListeners();

      final response = await firstPageRepo.goalDetail(id: id);

      if (response.status == true && response.goalDetailModelClassDataData != null) {
        goalDetailsList = ApiResponse.completed(response);
        log("rawResponse.data?.news?.is_favorite===> ${response.goalDetailModelClassDataData?.goal?.is_favorite} ");

        if(response.goalDetailModelClassDataData?.goal?.is_favorite == 1){
          setFavorite(true);
        }else{
          setFavorite(false);
        }

        log("goalDetailsList Data: ${goalDetailsList.data}");
        log("goalDetailsList: $goalDetailsList");
        log("Data loaded goalDetailsApi: ${response.goalDetailModelClassDataData?.goal?.title}");
        onSuccess?.call(response);

      } else {
        if (context != null) {
          SnackbarHelper.show(
            context: context,
            title: "No se han encontrado noticias",
            message: "Por favor vuelva a intentarlo más tarde",
          );
        }
        goalDetailsList = ApiResponse.error("No data found");
      }
    } catch (e) {
      goalDetailsList = ApiResponse.error(e.toString());
      log("Error loading data: $e");
    }
    safeNotifyListeners();
  }

  Future<void> goalListApi({text,BuildContext? context})async{
    try{
      goalList = ApiResponse.loading();
      safeNotifyListeners();

      final response = await firstPageRepo.goalGoalList(text);

      if (response.status == true) {
        goalList = ApiResponse.completed(response);
        log("Data loaded goalListApi: ${response.data?.goalList?.length} items");
        log("Data loaded goalListApi title==> : ${response.data?.goalList?.first.title} ");
      } else {
        safeNotifyListeners();
        if (context != null) {
          SnackbarHelper.show(
            context: context,
            title: "No se han encontrado noticias",
            message: "Por favor vuelva a intentarlo más tarde",
          );
        }
      }
      safeNotifyListeners();

    }catch(e){
      goalList = ApiResponse.loading();
      log("Error goalListApi()=> : $e");
      safeNotifyListeners();
    }
  }

  Future<void> addToFavoriteApi({id, module , type,  isFavorite, BuildContext? context,})async{
    log("addToFavoriteApi() call...");
    try{
      addToFavoriteModelClass = ApiResponse.loading();
      safeNotifyListeners();
      final respone = await firstPageRepo.addToFavorite(id: id, module: module);
      log("addToFavoriteApi==> ${respone.status}");
      if(respone.status == true){
        isFavorite = 1;
        if(module == "news"){
          log("goalNewsListApi() call...");
          goalNewsListApi(text: '', str: type);
        }else{
          log("goalListApi() call...");
          goalListApi(text: "");
        }

      }else{
        isFavorite = 0;
        if (context != null) {
          SnackbarHelper.show(
            context: context,
            title: "Algo salió mal",
            message: "Por favor, inténtelo de nuevo más tarde",
          );
        }
      }

    }catch(e){
      addToFavoriteModelClass = ApiResponse.loading();
      log("Error addToFavoriteApi : $e");
    }
  }







}
