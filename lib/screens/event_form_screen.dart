import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import '../widgets/common.dart';

const _months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];

class EventFormScreen extends StatefulWidget {
  final Event? event;
  const EventFormScreen({super.key, this.event});
  @override
  State<EventFormScreen> createState() => _EventFormScreenState();
}

class _EventFormScreenState extends State<EventFormScreen> {
  late EventCategory _cat = widget.event?.cat ?? EventCategory.book;
  late final _title = TextEditingController(text: widget.event?.title);
  late final _desc = TextEditingController(text: widget.event?.desc);
  late final _location = TextEditingController(text: widget.event?.location ?? 'Cairo, Egypt');
  late String _date = widget.event?.date ?? 'Choose date';
  late String _time = widget.event?.time ?? 'Choose time';

  @override
  void dispose() {
    _title.dispose();
    _desc.dispose();
    _location.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final d = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime(2020), lastDate: DateTime(2100));
    if (d != null) setState(() => _date = '${d.day} ${_months[d.month - 1]}');
  }

  Future<void> _pickTime() async {
    final t = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (t != null && mounted) setState(() => _time = t.format(context));
  }

  void _save() {
    final title = _title.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter an event title')));
      return;
    }
    final loc = _location.text.trim().isEmpty ? 'Cairo, Egypt' : _location.text.trim();
    final old = widget.event;
    if (old != null) {
      app.update(old.copyWith(cat: _cat, title: title, desc: _desc.text.trim(), location: loc, date: _date, time: _time));
    } else {
      app.add(Event(id: DateTime.now().microsecondsSinceEpoch.toString(), cat: _cat, title: title, desc: _desc.text.trim(), location: loc, date: _date, time: _time));
    }
    Navigator.pop(context);
  }

  Widget _pickRow(IconData icon, String label, String value, VoidCallback onTap) {
    final p = context.pal;
    return SettingRow(label: label, onTap: onTap, trailing: Row(children: [Icon(icon, size: 18, color: p.pri), const SizedBox(width: 8), Text(value, style: TextStyle(fontSize: 12, color: p.pri))]));
  }

  @override
  Widget build(BuildContext context) {
    final editing = widget.event != null;
    return Scaffold(
      appBar: AppBar(title: Text(editing ? 'Edit event' : 'Add event', style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)), centerTitle: true, backgroundColor: Colors.transparent),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          ClipRRect(borderRadius: BorderRadius.circular(16), child: AspectRatio(aspectRatio: 16 / 9, child: Image.asset(_cat.image(context.isDark), fit: BoxFit.cover, width: double.infinity))),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              for (final c in EventCategory.values)
                Padding(padding: const EdgeInsets.only(right: 8), child: CategoryChip(label: c.label, icon: c.icon, selected: _cat == c, onTap: () => setState(() => _cat = c))),
            ]),
          ),
          const SizedBox(height: 10),
          const Text('Title', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          AppField(hint: 'Event title', controller: _title),
          const Text('Description', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          AppField(hint: 'Event description...', controller: _desc, lines: 3),
          const Text('Location', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          AppField(hint: 'Event location', icon: Icons.location_on_outlined, controller: _location),
          _pickRow(Icons.calendar_month_outlined, 'Event date', _date, _pickDate),
          _pickRow(Icons.schedule, 'Event time', _time, _pickTime),
          const SizedBox(height: 10),
          PrimaryButton(label: editing ? 'Update event' : 'Add event', onPressed: _save),
        ]),
      ),
    );
  }
}
