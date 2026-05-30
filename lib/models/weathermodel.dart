class Weathermodel {
  final String cityname;
  final String date;
  final String? image;
  final double minitemp;
  final double maxtemp;
  final double temp;
  final String condition;
  Weathermodel({
    required this.cityname,
    required this.date,
    required this.temp,
    required this.minitemp,
    required this.maxtemp,
    this.image,
    required this.condition,
  });

  factory Weathermodel.fromjson(json) {
    return Weathermodel(
      cityname: json['location']['name'],
      date: json['current']['last_updated'],
      temp: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
      minitemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
      maxtemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
      image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
      condition: json['forecast']['forecastday'][0]['day']['condition']['text'],
    );
  }
}
