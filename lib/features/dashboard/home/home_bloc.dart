import 'package:demo_application/exports.dart';
import 'package:intl/intl.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final HomeRepository homeRepository;


  HomeBloc(this.homeRepository) : super(HomeLoading()) {
    on<HomeStartedEvent>(_onStarted);
  }

  Future<void> _onStarted(
      HomeStartedEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(HomeLoading());
    AppLog.printConsole("Fetching weather data for lat: ${event.lat}, lon: ${event.lon}, hourly: ${event.hourly}");
    try {
      final dto  =  WeatherDto(latitude: event.lat, longitude: event.lon, hourly: event.hourly);
      final  response = await homeRepository.getWeatherData(dto);
      AppLog.printConsole("Weather data fetched: ${response}");
      final todayTimes = response.data!.hourly!.time!
          .map(DateTime.parse)
          .where((dt) {
        final now = DateTime.now();
        return dt.year == now.year &&
            dt.month == now.month &&
            dt.day == now.day;
      }).toList();

      final formattedHours = todayTimes
          .map((dt) => DateFormat('h a').format(dt))
          .toList();

      final temperatures = response.data!.hourly!.temperature2m?.sublist(0, formattedHours.length);

      // Update hourly inside WeatherModel
      final updatedHourly = response.data?.hourly?.copyWith(time: formattedHours,temperature2m:temperatures);
      final updatedWeather = response.data?.copyWith(hourly: updatedHourly);

      emit(HomeLoaded(ApiResponse.success(updatedWeather)));
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  // Future<ApiResponse<WeatherModel>> _fetchWeatherData(HomeStartedEvent event) async {
  //   try {
  //
  //     final dto  =  WeatherDto(latitude: event.lat, longitude: event.lon, hourly: event.hourly);
  //     final response = await homeRepository.getWeatherData(dto);
  //     return response;
  //   } catch (e) {
  //     AppLog.logE("Error fetching weather data: $e");
  //     return ApiResponse<WeatherModel>(
  //       success: false,
  //       message: "Failed to fetch weather data",
  //     );
  //   }
  // }
}

/// -------- EVENTS --------
abstract class HomeEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeStartedEvent extends HomeEvent {
  final double lat;
  final double lon;
  final String hourly;

  HomeStartedEvent({required this.lat, required this.lon, required this.hourly});
  @override
  List<Object?> get props => [lat, lon, hourly];
}

/// -------- STATES --------
abstract class HomeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class HomeLoading extends HomeState {}

class HomeLoaded<T> extends HomeState {
  final ApiResponse<T> response;
  HomeLoaded(this.response);
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);

  @override
  List<Object?> get props => [message];
}

