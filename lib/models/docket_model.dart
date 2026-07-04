class Docket {
  const Docket({
    required this.sv,
    required this.description,
    required this.tags,
    this.court = 'STF',
  });

  final int sv;
  final String description;
  final List<String> tags;
  final String court;

  factory Docket.fromJson(Map<String, dynamic> json) {
    final rawTags = json['tags'];

    return Docket(
      sv: json['sv'] is int ? json['sv'] as int : -1,
      description:
          json['description'] is String ? json['description'] as String : '',
      tags: rawTags is List ? rawTags.whereType<String>().toList() : const [],
      court: json['court'] is String ? json['court'] as String : 'STF',
    );
  }

  @override
  String toString() {
    return 'SV: $sv\n'
        'Description: $description\n'
        'court: $court\n'
        'tags: $tags\n';
  }
}
