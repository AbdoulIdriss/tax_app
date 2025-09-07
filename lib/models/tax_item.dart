import 'package:flutter/material.dart';

enum TaxItemStatus {
  pending,
  inProgress,
  completed,
  overdue,
}

class TaxItem {
  final String id;
  final String title;
  final String deadline;
  final TaxItemStatus status;
  final int? progress; // Only for inProgress status
  final IconData? icon;
  final Color iconColor;
  final Color iconBgColor;
  final bool showArrow;

  TaxItem({
    required this.id,
    required this.title,
    required this.deadline,
    required this.status,
    this.progress,
    this.icon,
    required this.iconColor,
    required this.iconBgColor,
    this.showArrow = true,
  });

  factory TaxItem.fromJson(Map<String, dynamic> json) {
    return TaxItem(
      id: json['id'] ?? '',
      title: json['title'] ?? '',
      deadline: json['deadline'] ?? '',
      status: TaxItemStatus.values.firstWhere(
        (e) => e.name == json['status'],
        orElse: () => TaxItemStatus.pending,
      ),
      progress: json['progress'],
      icon: json['icon'] != null ? IconData(json['icon'], fontFamily: 'MaterialIcons') : null,
      iconColor: json['iconColor'] != null ? Color(json['iconColor']) : Colors.white,
      iconBgColor: json['iconBgColor'] != null ? Color(json['iconBgColor']) : Colors.transparent,
      showArrow: json['showArrow'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'deadline': deadline,
      'status': status.name,
      'progress': progress,
      'icon': icon?.codePoint,
      'iconColor': iconColor.value,
      'iconBgColor': iconBgColor.value,
      'showArrow': showArrow,
    };
  }
}
