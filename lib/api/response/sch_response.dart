

class SchResponse {
  bool error;
  String message;
  List<Sch> results;

  SchResponse({
    required this.error,
    required this.message,
    required this.results
  });

  factory SchResponse.fromJson(Map<String, dynamic> json) => SchResponse(
      error: json["error"],
      message: json["message"],
    results:  List<Sch>.from(json['result'].map((e) => Sch.fromJson(e))),
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    'result':List<dynamic>.from(results.map((e) => e.toJson())),
  };
}

class Sch {

  int id;
  int dayOfWeek;
  String time;

  Sch({ required this.id, required this.dayOfWeek, required this.time});

  factory Sch.fromJson(Map<String, dynamic> json) => Sch(
    dayOfWeek: json['day_of_week'],
      time: json['time'], id: json['id']
  );

  Map<String,dynamic> toJson() => {
    'day_of_week': dayOfWeek,
    'time': time,
    'id': id
  };
}
