import 'package:equatable/equatable.dart';

/// Immutable Partner Profile model.
class PartnerProfileModel extends Equatable {
  final String id;
  final String name;
  final String email;
  final double rating;
  final int completedOrders;
  final String avatarUrl;

  const PartnerProfileModel({
    required this.id,
    required this.name,
    required this.email,
    required this.rating,
    required this.completedOrders,
    required this.avatarUrl,
  });

  factory PartnerProfileModel.fromJson(Map<String, dynamic> json) {
    return PartnerProfileModel(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? 'Partner',
      email: json['email'] as String? ?? '',
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      completedOrders: json['completed_orders'] as int? ?? 0,
      avatarUrl: json['avatar_url'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'rating': rating,
        'completed_orders': completedOrders,
        'avatar_url': avatarUrl,
      };

  @override
  List<Object?> get props =>
      [id, name, email, rating, completedOrders, avatarUrl];
}
