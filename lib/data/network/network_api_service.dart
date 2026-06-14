import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:provider_migrante_demo/model/login_model_class.dart';
import 'package:provider_migrante_demo/view_model/login_view_model.dart';

import '../app_exceptions.dart';
import 'base_api_services.dart';

class NetworkApiService extends BaseApiServices{

  Future<LoginModelClass?> getUserData() => LoginViewModel().getUser();

  Future<Map<String, String>> getAuthHeaders() async {
    final value = await LoginViewModel().getUser();
    final token = value?.data?.accessToken;

    return {
      "Authorization": "Bearer $token",
    };
  }


  @override
  Future getApiResponse(String url) async {

    dynamic responseJson;

    try{
      final headers = await getAuthHeaders();

      final response = await http.get(Uri.parse(url), headers: headers);
      responseJson = returnResponse(response);


    }on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }

  @override
  Future postApiResponse(String url, dynamic data) async {
    dynamic responseJson;

    try{

      final headers = await getAuthHeaders();

      final response = await http.post(Uri.parse(url), headers: headers, body: data);
      responseJson = returnResponse(response);

    }on SocketException{
      throw FetchDataException("No Internet Connection");
    }
    return responseJson;
  }

  dynamic returnResponse(http.Response response){
    switch(response.statusCode){
      case 200:
        dynamic responseJson = jsonDecode(response.body);
        return responseJson;
      case 400:
        throw BadRequestException(response.body.toString());
      case 500:
        throw InternalServerException("Internal Server Error");
      case 404:
        throw UnauthorisedException(response.body.toString());
      default:
        throw FetchDataException("Error accured while communicating with server with status code ${response.statusCode}");
    }
  }
}