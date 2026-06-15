import 'dart:convert';

PersonPopular peoplePopularFromJson(String str) => PersonPopular.fromJson(json.decode(str));

class PersonPopular {
  final int page;
  final List<PersonItem> results;

  PersonPopular({required this.page, required this.results});

  factory PersonPopular.fromJson(Map<String, dynamic> json) => PersonPopular(
        page: json["page"] ?? 1,
        results: List<PersonItem>.from(
            (json["results"] as List? ?? []).map((x) => PersonItem.fromJson(x))),
      );
}

class PersonItem {
  final int id;
  final String name;
  final String profilePath;

  PersonItem({
    required this.id,
    required this.name,
    required this.profilePath,
  });

  factory PersonItem.fromJson(Map<String, dynamic> json) => PersonItem(
        id: json["id"] ?? 0,
        name: json["name"] ?? "",
        profilePath: json["profile_path"] ?? "", // FIXED: Maps the profile_path API response safely
      );
}
