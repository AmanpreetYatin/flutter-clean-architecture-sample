import 'package:demo_application/core/config/app_config.dart';
import 'package:demo_application/core/network/api_response.dart';
import 'package:demo_application/data/models/weather_model.dart';
import 'package:retrofit/retrofit.dart';
import 'package:dio/dio.dart';
part 'api_service.g.dart';

@RestApi(baseUrl:AppConfig.BASE_URL)
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl,ParseErrorLogger? errorLogger}) = _ApiService;


  @GET(AppConfig.WETATHER_URL)
  Future<HttpResponse<WeatherModel>> getWeatherData({
      @Query("latitude")  required double latitude,
      @Query("longitude")required  double longitude,
      @Query("hourly") required String hourly
  });
}
