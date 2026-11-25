import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import '../widgets/event_card.dart';
import 'event_details_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  EventCategory? _selectedCategory;

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return ListenableBuilder(
      listenable: app,
      builder: (_, __) {
        final list = app.events
            .where((e) => _selectedCategory == null || e.cat == _selectedCategory)
            .toList();

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              color: p.card,
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.map_outlined, color: p.pri),
                      const SizedBox(width: 8),
                      Text(
                        'Event Locations',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: p.txt,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        CategoryChip(
                          label: 'All',
                          icon: Icons.grid_view,
                          selected: _selectedCategory == null,
                          onTap: () => setState(() => _selectedCategory = null),
                        ),
                        for (final c in EventCategory.values)
                          Padding(
                            padding: const EdgeInsets.only(left: 8),
                            child: CategoryChip(
                              label: c.label,
                              icon: c.icon,
                              selected: _selectedCategory == c,
                              onTap: () => setState(() => _selectedCategory = c),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Stack(
                children: [
                  // Simulated interactive map canvas background
                  Container(
                    width: double.infinity,
                    height: double.infinity,
                    color: context.isDark
                        ? const Color(0xFF19223D)
                        : const Color(0xFFE8EEF5),
                    child: CustomPaint(
                      painter: _MapGridPainter(isDark: context.isDark),
                    ),
                  ),
                  // Map Pin Cards ListView overlay
                  Positioned.fill(
                    child: list.isEmpty
                        ? Center(
                            child: Text(
                              'No events found for this category',
                              style: TextStyle(color: p.mut, fontSize: 13),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.all(16),
                            itemCount: list.length,
                            itemBuilder: (context, index) {
                              final event = list[index];
                              return EventCard(
                                e: event,
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => EventDetailsScreen(eventId: event.id),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MapGridPainter extends CustomPainter {
  final bool isDark;
  _MapGridPainter({required this.isDark});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = isDark
          ? const Color(0xFF2B385E).withValues(alpha: 0.4)
          : const Color(0xFFCBD5E1).withValues(alpha: 0.5)
      ..strokeWidth = 1.0;

    const step = 40.0;
    for (double x = 0; x < size.width; x += step) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
    for (double y = 0; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
