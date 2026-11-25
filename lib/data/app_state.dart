import 'package:flutter/foundation.dart';
import '../models/event_model.dart';
import 'events_data.dart';

class AppState extends ChangeNotifier {
  bool dark = false;
  String lang = 'English';
  final List<Event> events = List.of(initialEvents);

  void setDark(bool v) { dark = v; notifyListeners(); }
  void setLang(String v) { lang = v; notifyListeners(); }
  void toggleFav(String id) {
    final i = events.indexWhere((e) => e.id == id);
    if (i >= 0) { events[i] = events[i].copyWith(fav: !events[i].fav); notifyListeners(); }
  }
  void add(Event e) { events.insert(0, e); notifyListeners(); }
  void update(Event e) {
    final i = events.indexWhere((x) => x.id == e.id);
    if (i >= 0) { events[i] = e; notifyListeners(); }
  }
  void remove(String id) { events.removeWhere((e) => e.id == id); notifyListeners(); }
}

final app = AppState();
