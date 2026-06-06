class JobModel {
  final String slug;
  final String title;
  final String companyName;
  final String location;
  final String description;
  final String url;

  JobModel({
    required this.slug,
    required this.title,
    required this.companyName,
    required this.location,
    required this.description,
    required this.url,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      slug: json['slug'] ?? '',
      title: json['title'] ?? 'Unknown Title',
      companyName: json['company_name'] ?? 'Unknown Company',
      location: json['location'] ?? 'Remote',
      description: json['description'] ?? 'No description provided.',
      url: json['url'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'slug': slug,
      'title': title,
      'company_name': companyName,
      'location': location,
      'description': description,
      'url': url,
    };
  }
}
