import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';

class EventCard extends StatelessWidget {
  final Event e;
  final VoidCallback onTap;
  const EventCard({super.key, required this.e, required this.onTap});
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: p.card,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18), side: BorderSide(color: p.bd)),
        child: InkWell(
          onTap: onTap,
          child: Column(children: [
            Stack(children: [
              AspectRatio(aspectRatio: 16 / 9, child: Image.asset(e.cat.image(context.isDark), fit: BoxFit.cover, width: double.infinity)),
              Positioned(
                top: 10,
                left: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                  decoration: BoxDecoration(color: p.card, borderRadius: BorderRadius.circular(8)),
                  child: Text(e.date, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                ),
              ),
            ]),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 4, 8),
              child: Row(children: [
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(e.title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(e.desc, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, color: p.mut)),
                    const SizedBox(height: 4),
                    Row(children: [
                      Icon(Icons.location_on_outlined, size: 14, color: p.pri),
                      const SizedBox(width: 4),
                      Expanded(child: Text(e.location, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: p.pri, fontWeight: FontWeight.w500))),
                    ]),
                  ]),
                ),
                IconButton(onPressed: () => app.toggleFav(e.id), icon: Icon(e.fav ? Icons.favorite : Icons.favorite_border, color: p.pri)),
              ]),
            ),
          ]),
        ),
      ),
    );
  }
}
