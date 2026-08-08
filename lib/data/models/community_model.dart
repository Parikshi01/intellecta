class CommunityModel {
  final String id;
  final String name;
  final String description;
  final String coverUrl;
  final String field;
  final int members;
  final int postsToday;
  final bool joined;

  const CommunityModel({
    required this.id,
    required this.name,
    required this.description,
    required this.coverUrl,
    required this.field,
    this.members = 0,
    this.postsToday = 0,
    this.joined = false,
  });
}
