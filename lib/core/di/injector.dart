import 'package:demo_application/exports.dart';


final getIt = GetIt.instance;


Future<void> init() async {

// Dio + ApiService
  getIt.registerLazySingleton<Dio>(() => DioClient.create());
  // ✅ API Service
  getIt.registerLazySingleton<ApiService>(() => ApiService(getIt<Dio>()));
  // HomeRepository ✅
  getIt.registerLazySingleton<HomeRepository>(
        () => HomeRepository( getIt<Dio>(), getIt<ApiService>()),
  );
}