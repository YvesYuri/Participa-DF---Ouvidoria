class RegisterModel {
  final String id;
  final String description;
  final String subject;
  final String place;

  RegisterModel({
    required this.id,
    required this.description,
    required this.subject,
    required this.place,
  });

  factory RegisterModel.fromJson(Map<String, dynamic> json) {
    return RegisterModel(
      id: json['id'],
      description: json['description'],
      subject: json['subject'],
      place: json['place'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'description': description,
      'subject': subject,
      'place': place,
    };
  }
}
