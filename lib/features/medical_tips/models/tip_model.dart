import 'package:intl/intl.dart';

class TipModel {
  final String id;
  final String title;
  final String content;
  final String category;
  final String author;
  final String image;
  final String readTime;
  final String date;

  const TipModel({
    required this.id,
    required this.title,
    required this.content,
    required this.category,
    required this.author,
    required this.image,
    required this.readTime,
    required this.date,
  });

  factory TipModel.fromJson(Map<String, dynamic> json) {
    // Format created_at to a readable date
    String formattedDate = 'Recent';
    if (json['created_at'] != null) {
      try {
        DateTime dt = DateTime.parse(json['created_at']);
        formattedDate = DateFormat('MMM dd, yyyy').format(dt);
      } catch (_) {}
    }

    return TipModel(
      id: json['id']?.toString() ?? '',
      title: json['title'] ?? 'No Title',
      content: json['content'] ?? '',
      category: json['category'] ?? 'General',
      author: json['author'] ?? 'Medical Team',
      image: json['image_url'] ?? 'https://images.unsplash.com/photo-1576091160550-2173dba999ef?q=80&w=2070&auto=format&fit=crop',
      readTime: json['read_time'] ?? '5 min',
      date: formattedDate,
    );
  }
}
