class Post {
  final int id;
  final String title;
  final String body;

  Post({required this.id, required this.title, required this.body});

  // factory constructor untuk parsing JSON (dari API ke Objek Post)
  factory Post.fromJson(Map<String, dynamic> json) {
    return Post(
      id: json['id'], 
      title: json['title'], 
      body: json['body']
    );
  }

  // Method untuk konversi ke JSON (dari Objek Post ke JSON untuk dikirim ke API)
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'title': title,
      'body': body,
    };
    
    // id disertakan jika bukan 0 (untuk operasi update)
    if (id != 0) { 
      data['id'] = id;
    }
    return data;
  }
}