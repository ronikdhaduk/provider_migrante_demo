import '../data/network/base_api_services.dart';
import '../data/network/network_api_service.dart';
import '../res/app_url.dart';

class AuthRepository {
  BaseApiServices apiServices = NetworkApiService();


  Future<dynamic> loginApi(dynamic data)async{
    try {
      dynamic response = await apiServices.postApiResponse(AppUrl.login, data);
      return response;
    }catch(e){
      throw e;
    }
  }

  Future<dynamic> registerApi(dynamic data)async{
    try {
      dynamic response = await apiServices.postApiResponse(AppUrl.register, data);
      return response;
    }catch(e){
      throw e;
    }
  }



}