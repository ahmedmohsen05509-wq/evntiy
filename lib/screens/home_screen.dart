import 'package:flutter/material.dart';
import '../data/app_state.dart';
import '../models/event_model.dart';
import '../theme/app_theme.dart';
import '../widgets/category_chip.dart';
import '../widgets/common.dart';
import '../widgets/event_card.dart';
import 'auth_screen.dart';
import 'event_details_screen.dart';
import 'event_form_screen.dart';
import 'map_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: [
          const _HomeTab(),
          const MapScreen(),
          const _FavTab(),
          const _ProfileTab(),
        ][_tab],
      ),
      floatingActionButton: _tab == 0
          ? FloatingActionButton(
              backgroundColor: context.pal.pri,
              foregroundColor: Colors.white,
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EventFormScreen())),
              child: const Icon(Icons.add),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.map_outlined), selectedIcon: Icon(Icons.map), label: 'Map'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Favourite'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

void _openDetails(BuildContext c, Event e) => Navigator.push(c, MaterialPageRoute(builder: (_) => EventDetailsScreen(eventId: e.id)));

class _HomeTab extends StatefulWidget {
  const _HomeTab();
  @override
  State<_HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<_HomeTab> {
  EventCategory? _cat;
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return ListenableBuilder(
      listenable: app,
      builder: (_, __) {
        final list = app.events.where((e) => _cat == null || e.cat == _cat).toList();
        return ListView(padding: const EdgeInsets.all(18), children: [
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Welcome Back ✨', style: TextStyle(fontSize: 12, color: p.mut)),
              const Text('Youssef Medhat', style: TextStyle(fontWeight: FontWeight.w600)),
            ]),
            Row(children: [
              IconButton(onPressed: () => app.setDark(!app.dark), icon: Icon(context.isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined, color: p.pri)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: p.pri, borderRadius: BorderRadius.circular(8)),
                child: const Text('EN', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
            ]),
          ]),
          const SizedBox(height: 10),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(children: [
              CategoryChip(label: 'All', icon: Icons.grid_view, selected: _cat == null, onTap: () => setState(() => _cat = null)),
              for (final c in EventCategory.values)
                Padding(padding: const EdgeInsets.only(left: 8), child: CategoryChip(label: c.label, icon: c.icon, selected: _cat == c, onTap: () => setState(() => _cat = c))),
            ]),
          ),
          const SizedBox(height: 14),
          if (list.isEmpty) Padding(padding: const EdgeInsets.all(40), child: Center(child: Text('No events here yet. Tap + to add one.', style: TextStyle(fontSize: 12, color: p.mut)))),
          for (final e in list) EventCard(e: e, onTap: () => _openDetails(context, e)),
        ]);
      },
    );
  }
}

class _FavTab extends StatefulWidget {
  const _FavTab();
  @override
  State<_FavTab> createState() => _FavTabState();
}

class _FavTabState extends State<_FavTab> {
  String _q = '';
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    return ListenableBuilder(
      listenable: app,
      builder: (_, __) {
        final list = app.events.where((e) => e.fav && '${e.title} ${e.desc}'.toLowerCase().contains(_q.toLowerCase())).toList();
        return ListView(padding: const EdgeInsets.all(18), children: [
          AppField(hint: 'Search for event', icon: Icons.search, onChanged: (v) => setState(() => _q = v)),
          const SizedBox(height: 8),
          if (list.isEmpty) Padding(padding: const EdgeInsets.all(40), child: Center(child: Text('No favourites yet. Tap the heart on an event.', style: TextStyle(fontSize: 12, color: p.mut)))),
          for (final e in list) EventCard(e: e, onTap: () => _openDetails(context, e)),
        ]);
      },
    );
  }
}

class _ProfileTab extends StatelessWidget {
  const _ProfileTab();
  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    const red = Color(0xFFE5484D);
    return ListenableBuilder(
      listenable: app,
      builder: (_, __) => ListView(padding: const EdgeInsets.all(18), children: [
        const SizedBox(height: 20),
        Center(
          child: Container(
            width: 90,
            height: 90,
            alignment: Alignment.center,
            decoration: BoxDecoration(color: p.pri, shape: BoxShape.circle),
            child: const Text('ROUTE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800)),
          ),
        ),
        const SizedBox(height: 10),
        const Center(child: Text('Youssef Medhat', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
        Center(child: Text('youssefmedhat.route@gmail.com', style: TextStyle(fontSize: 12, color: p.mut))),
        const SizedBox(height: 20),
        SettingRow(label: 'Dark mode', onTap: () => app.setDark(!app.dark), trailing: Switch(value: app.dark, onChanged: app.setDark)),
        SettingRow(
          label: 'Language',
          onTap: () => app.setLang(app.lang == 'English' ? 'Arabic' : 'English'),
          trailing: Row(children: [Text(app.lang, style: TextStyle(fontSize: 12, color: p.mut)), Icon(Icons.chevron_right, color: p.mut)]),
        ),
        SettingRow(
          label: 'Logout',
          color: red,
          onTap: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const AuthScreen()), (_) => false),
          trailing: const Icon(Icons.logout, color: red, size: 20),
        ),
      ]),
    );
  }
}
