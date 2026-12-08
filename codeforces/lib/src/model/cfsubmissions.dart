class CFsubmission {
  final String id;
  final String name;
  final int? rating;
  final List<String>? tags;
  final String? verdict;

  CFsubmission(
    {
      required this.id,
      required this.name,
      this.rating,
      this.tags,
      this.verdict,
    }
  );

  factory CFsubmission.fromJson(Map<String, dynamic> json) {
    return CFsubmission(
      id: '${json["problem"]["contestId"] ?? json["problem"]["problemsetName"]}-${json["problem"]["index"]}',
      name: json["problem"]["name"] as String,
      rating: json["problem"]["rating"] as int?,
      verdict: json["verdict"] as String?,
      tags: (json["problem"]["tags"] != null) 
      ? List<String>.from(json["problem"]["tags"]) 
      : null,
    );
  }
}