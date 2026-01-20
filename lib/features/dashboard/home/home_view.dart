import 'package:demo_application/exports.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  @override
  void initState() {
    context.read<HomeBloc>().add(HomeStartedEvent(lat: 1.29, lon: 103.85, hourly: "temperature_2m"));
    super.initState();

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6FA),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Today Weather',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<HomeBloc,HomeState>(
        builder: (context, state){
    if (state is HomeLoading) {
    return const Center(child: CircularProgressIndicator());
    }

      if (state is HomeLoaded<WeatherModel>) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _currentWeatherCard(state.response.data?.elevation ?? 10.2),
              const SizedBox(height: 24),
              const Text(
                'Hourly Forecast',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _hourlyWeatherList(state.response.data?.hourly),
            ],
          ),
        );
      }
      if(state is HomeError){
        return Center(child: Text(state.message));
      }
      return SizedBox();

    }

      ),
    );
  }

  Widget _currentWeatherCard(double currentTemp) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF4FACFE), Color(0xFF00F2FE)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text('Default',
                  style: TextStyle(color: Colors.white, fontSize: 20)),
              SizedBox(height: 8),
              Text('Sunny',
                  style: TextStyle(color: Colors.white70, fontSize: 16)),
            ],
          ),
          Column(
            children:  [
              Icon(Icons.wb_sunny, color: Colors.white, size: 40),
              SizedBox(height: 8),
              Text('$currentTemp °C',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 26,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _hourlyWeatherList(Hourly? hourly) {
    if(hourly == null || hourly.time == null || hourly.temperature2m == null) {
      return const Center(child: Text('No hourly data available'));
    }

    final hourlyData = [
      {'time': '10 AM', 'temp': '30°', 'icon': Icons.wb_sunny},
      {'time': '11 AM', 'temp': '31°', 'icon': Icons.wb_sunny},
      {'time': '12 PM', 'temp': '32°', 'icon': Icons.wb_sunny},
      {'time': '1 PM', 'temp': '33°', 'icon': Icons.wb_cloudy},
      {'time': '2 PM', 'temp': '34°', 'icon': Icons.wb_cloudy},
    ];


    return SizedBox(
      height: 150,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: hourly.time!.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final time = hourly.time![index];
          final temp = hourly.temperature2m![index];
          return Container(
            width: 110,
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                )
              ],
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(time,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                Icon(Icons.wb_sunny,
                    color: Colors.orange, size: 28),
                Text(" $temp",
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
          );
        },
      ),
    );
  }
}