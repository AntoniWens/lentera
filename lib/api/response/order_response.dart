import 'package:lentera/api/response/sch_response.dart';

class OrderResponse {
  bool error;
  String message;
  ResultOrder results;

  OrderResponse({
    required this.error,
    required this.message,
    required this.results
  });

  factory OrderResponse.fromJson(Map<String, dynamic> json) => OrderResponse(
    error: json["error"],
    message: json["message"], results: ResultOrder.fromJson(json['result']),
  );

  Map<String, dynamic> toJson() => {
    "error": error,
    "message": message,
    'result': results.toJson(),
  };
}

class ResultOrder {
  List<Sch> schedules;

  ResultOrder({required this.schedules});

  factory ResultOrder.fromJson(Map<String, dynamic> json) => ResultOrder(
    schedules: List<Sch>.from(json['schedules'].map((e) => Sch.fromJson(e))),
  );

  Map<String, dynamic> toJson() => {
    'schedules': List<dynamic>.from(schedules.map((e) => e.toJson())),
  };
}

