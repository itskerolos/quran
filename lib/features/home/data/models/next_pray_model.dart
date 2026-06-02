class NextPrayModel {
  final Map<String, dynamic> nextPray;
  final String month;
  final String year;
  final String day;

  NextPrayModel({
    required this.nextPray,
    required this.month,
    required this.year,
    required this.day,
  });

  factory NextPrayModel.fromJson(Map<String, dynamic> json) {
    return NextPrayModel(
      nextPray: json["data"]["timings"],
      month: json["data"]["date"]["hijri"]["month"]["en"],
      year: json["data"]["date"]["hijri"]["year"],
      day: json["data"]["date"]["hijri"]["day"], 
    );
  }
}
