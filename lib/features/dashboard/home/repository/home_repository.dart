import 'package:demo_application/exports.dart';


class HomeRepository extends BaseRepository {
  HomeRepository(super.dio, super.apiSevice);

  Future<ApiResponse<WeatherModel>> getWeatherData(WeatherDto  dto) async {

    return await super.safeApiCall<WeatherModel, WeatherModel>(
          () => apiSevice.getWeatherData(latitude: dto.latitude, longitude: dto.longitude, hourly: dto.hourly),
      mapper: (responseData) {
        AppLog.printConsole("weather  response data: ${responseData.elevation}");
        // Save token automatically here if you want
        // authBox.put('token', loginModel.token);

        return responseData; // only return token
      },
    );
  }
}