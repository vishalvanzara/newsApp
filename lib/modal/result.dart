
class Result {
  final String id;
  final String webTitle;
  final String webUrl;
  final String apiUrl;

  Result({
    required this.id,
    required this.webTitle,
    required this.webUrl,
    required this.apiUrl,
  });

  factory Result.fromJson(Map<String, dynamic> json) => Result(
        id: json["id"],
        webTitle: json["webTitle"],
        webUrl: json["webUrl"],
        apiUrl: json["apiUrl"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "webTitle": webTitle,
        "webUrl": webUrl,
        "apiUrl": apiUrl,
      };
}