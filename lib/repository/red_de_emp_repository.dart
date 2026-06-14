
import 'dart:developer';

import 'package:provider_migrante_demo/data/network/base_api_services.dart';
import 'package:provider_migrante_demo/data/network/network_api_service.dart';
import 'package:provider_migrante_demo/model/job_country_by_id_model_class.dart';
import 'package:provider_migrante_demo/model/job_country_model_class.dart';
import 'package:provider_migrante_demo/res/app_url.dart';

class RedDeEmpRepository {
  BaseApiServices apiServices = NetworkApiService();

  Future<JobCountryModelClass> jobCountry() async {
    try{
      Map<String, dynamic> fromBody = {};
      dynamic response = await apiServices.postApiResponse(AppUrl.jobsCountry, fromBody);
      return JobCountryModelClass?.fromJson(response);
    }catch(e){
      log("RedDeEmpRepository jobCountry()=> $e");
      throw e;
    }
  }

  Future<JobCountryByIdModelClass> jobCountryDetailsByID({countryId}) async {
    try{
      Map<String, dynamic> fromBody = {};
      dynamic response = await apiServices.postApiResponse("${AppUrl.jobsByCountry}/$countryId", fromBody);
      return JobCountryByIdModelClass?.fromJson(response);
    }catch(e){
      log("RedDeEmpRepository jobCountryDetailsByID()=> $e");
      throw e;
    }
  }

}
