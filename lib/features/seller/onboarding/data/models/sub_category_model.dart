import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SubCategoryModel extends Equatable {
  final String id;
  final String title;
  final IconData icon;

  const SubCategoryModel({
    required this.id,
    required this.title,
    required this.icon,
  });

  @override
  List<Object?> get props => [id, title, icon];
}








