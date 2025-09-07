import 'package:flutter/material.dart';

enum DeductionStatus {
  pending,
  uploaded,
  completed,
}

class DeductionItem {
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final DeductionStatus status;
  final String? uploadedFileName;
  final DateTime? uploadDate;

  DeductionItem({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.status,
    this.uploadedFileName,
    this.uploadDate,
  });
}
