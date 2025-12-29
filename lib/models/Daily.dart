class Daily{
  String id;
  String name;
  String createdAt;
  String text;
  String image;

  Daily({required this.id,required this.name,required this.createdAt, required this.text, required this.image});

  factory Daily.fromJson(Map<String, dynamic> json){
    return Daily(
        id: json['id']?.toString() ?? '',
        name: json['name']?.toString() ?? 'No name',
        createdAt: json['createAt'].toString(),
        text: json['Text'] ?? 'No content',
        image: json['image'] ?? 'no image'
    );
  }

}