import 'package:flutter/foundation.dart';

class Note {
  final int? id;
  final String text;
  final DateTime createdAt;

  Note({
    this.id,
    required this.text,
    required this.createdAt,
  });

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'] as int?,
      text: map['text'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
    );
  }

  Map<String, dynamic> toMap() {
    final map = <String, dynamic>{
      'text': text,
      'createdAt': createdAt.millisecondsSinceEpoch,
    };
    if (id != null) map['id'] = id;
    return map;
  }
}