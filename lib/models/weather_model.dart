class Weather {
  final String cityName;
  final double temperature;
  final String description;
  final String iconCode;
  final int humidity;
  final String mainCondition;

  Weather({
    required this.cityName,
    required this.temperature,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.mainCondition,
  });

  // The Factory constructor to convert JSON into a Weather object
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      cityName: json['name'],
      // We use .toDouble() because the API sometimes returns an int
      temperature: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      // Weather description is inside a List called 'weather'
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
      mainCondition: json['weather'][0]['main'],
    );
  }
}