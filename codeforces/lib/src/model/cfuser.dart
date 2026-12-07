class CFUser {
  final String handle;
  final int? rating;
  final String? rank; 
  final int? maxRating;
  final String? maxRank;

  CFUser({
    required this.handle,
    this.rating,
    this.rank,
    this.maxRating,
    this.maxRank,
  });

  factory CFUser.fromJson(Map<String, dynamic> json) {
    return CFUser(
      handle: json["handle"] as String,
      rating: json["rating"] as int?,
      rank: json["rank"] as String?,
      maxRating: json["maxRating"] as int?,
      maxRank: json["maxRank"] as String?,
    );
  }

  @override
  String toString() {
    final rankDisplay = rank ?? "Unrated";
    final ratingDisplay = rating ?? "Unrated";
    final maxRatingDisplay = maxRating ?? "-";
    return "[$rankDisplay] $handle | Rating: $ratingDisplay (Max: $maxRatingDisplay)";
  }
}
