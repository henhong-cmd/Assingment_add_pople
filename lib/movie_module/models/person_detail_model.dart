import 'dart:convert';

// This is the top-level function your service file is looking for
PersonDetail personDetailFromJson(String str) => PersonDetail.fromJson(json.decode(str));

class PersonDetail {
  final int id;
  final String name;
  final String biography;
  final String profilePath;

  PersonDetail({
    required this.id,
    required this.name,
    required this.biography,
    required this.profilePath,
  });

  factory PersonDetail.fromJson(Map<String, dynamic> json) => PersonDetail(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        biography: json["biography"] ?? "",
        profilePath: json["profile_path"] ?? "",
      );

  get birthday => null;

  Null get placeOfBirth => null;

  Null get knownForDepartment => null;
}
