class WeatherDto{
    final double latitude;
    final double longitude;
    final String hourly;

    WeatherDto({
        required this.latitude,
        required this.longitude,
        required this.hourly,
    });
    Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
        "temperature": hourly,
    };
}