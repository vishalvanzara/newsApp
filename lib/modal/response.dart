
import 'package:newsapi/modal/result.dart';

class Response {
  final List<Result> results;

  Response({
    required this.results,
  });

  factory Response.fromJson(Map<String, dynamic> json) => Response(
        results:
            List<Result>.from(json["results"].map((x) => Result.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "results": List<dynamic>.from(results.map((x) => x.toJson())),
      };
}