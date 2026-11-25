import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'event_form_screen.dart';

class EventDetailsScreen extends StatelessWidget {
  final String eventId;
  const EventDetailsScreen({super.key, required this.eventId});

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return ListenableBuilder(
      listenable: app,
      builder: (_, __) {
        final i = app.events.indexWhere((x) => x.id == eventId);
        if (i < 0) return const Scaffold();
        final e = app.events[i];
        return Scaffold(
          appBar: AppBar(
            title: const Text('Event details', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            centerTitle: true,
            backgroundColor: Colors.transparent,
            actions: [
              IconButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => EventFormScreen(event: e))), icon: Icon(Icons.edit_outlined, color: p.pri)),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                  app.remove(e.id);
                },
                icon: const Icon(Icons.delete_outline, color: Color(0xFFE5484D)),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              ClipRRect(borderRadius: BorderRadius.circular(18), child: AspectRatio(aspectRatio: 16 / 9, child: Image.asset(e.cat.image(context.isDark), fit: BoxFit.cover, width: double.infinity))),
              const SizedBox(height: 12),
              Text(e.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              SettingRow(label: '${e.date}  •  ${e.time}', trailing: Icon(Icons.calendar_month_outlined, color: p.pri)),
              SettingRow(label: e.location, trailing: Icon(Icons.location_on_outlined, color: p.pri)),
              const SizedBox(height: 12),
              const Text('Description', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
              const SizedBox(height: 6),
              Text(e.desc.isNotEmpty ? e.desc : 'No description provided.', style: TextStyle(fontSize: 12, height: 1.7, color: p.mut)),
            ]),
          ),
        );
      },
    );
  }
}
