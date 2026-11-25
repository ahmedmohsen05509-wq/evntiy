import 'package:flutter/material.dart';

enum EventCategory { sport, birthday, book, meeting, exhibition }

extension EventCategoryX on EventCategory {
  String get label => switch (this) {
        EventCategory.sport => 'Sport',
        EventCategory.birthday => 'Birthday',
        EventCategory.book => 'Book club',
        EventCategory.meeting => 'Meeting',
        EventCategory.exhibition => 'Exhibition',
      };

  IconData get icon => switch (this) {
        EventCategory.sport => Icons.emoji_events_outlined,
        EventCategory.birthday => Icons.cake_outlined,
        EventCategory.book => Icons.menu_book_outlined,
        EventCategory.meeting => Icons.groups_outlined,
        EventCategory.exhibition => Icons.image_outlined,
      };

  String image(bool dark) => 'assets/images/img_${name}_${dark ? 'd' : 'l'}.webp';
  String get illustration => 'assets/images/ill_$name.webp';
}

class Event {
  final String id;
  final EventCategory cat;
  final String title;
  final String desc;
  final String date;
  final String time;
  final String location;
  final bool fav;

  const Event({
    required this.id,
    required this.cat,
    required this.title,
    required this.desc,
    required this.date,
    required this.time,
    this.location = 'Cairo, Egypt',
    this.fav = false,
  });

  Event copyWith({
    EventCategory? cat,
    String? title,
    String? desc,
    String? date,
    String? time,
    String? location,
    bool? fav,
  }) =>
      Event(
        id: id,
        cat: cat ?? this.cat,
        title: title ?? this.title,
        desc: desc ?? this.desc,
        date: date ?? this.date,
        time: time ?? this.time,
        location: location ?? this.location,
        fav: fav ?? this.fav,
      );
}
