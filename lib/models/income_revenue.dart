import 'package:flutter/material.dart';

enum IncomeStatus {
  completed,
  inProgress,
  pending,
}

class IncomeRevenue {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final IncomeStatus status;
  final int? progress; // Only for inProgress status

  IncomeRevenue({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.status,
    this.progress,
  });

  factory IncomeRevenue.fromJson(Map<String, dynamic> json) {
    return IncomeRevenue(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      icon: json['icon'] != null ? IconData(json['icon'], fontFamily: 'MaterialIcons') : Icons.business,
      status: IncomeStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => IncomeStatus.pending,
      ),
      progress: json['progress'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'icon': icon.codePoint,
      'status': status.name,
      'progress': progress,
    };
  }
}
