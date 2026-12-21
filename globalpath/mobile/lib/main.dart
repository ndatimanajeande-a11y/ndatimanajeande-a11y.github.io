import 'package:flutter/material.dart';

void main() {
  runApp(const GlobalPathApp());
}

class GlobalPathApp extends StatelessWidget {
  const GlobalPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF173B67);
    return MaterialApp(
      title: 'GlobalPath',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: navy,
          surface: const Color(0xFFF7F9FC),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F9FC),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F9FC),
          foregroundColor: Color(0xFF14243A),
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFE6EBF2)),
          ),
        ),
      ),
      home: const GlobalPathHome(),
    );
  }
}

class Opportunity {
  const Opportunity({
    required this.id,
    required this.title,
    required this.provider,
    required this.category,
    required this.location,
    required this.summary,
    required this.deadline,
  });

  final String id;
  final String title;
  final String provider;
  final String category;
  final String location;
  final String summary;
  final String deadline;
}

// These are illustrative records for interface testing, not live opportunities.
const demoOpportunities = <Opportunity>[
  Opportunity(
    id: 'demo-education-01',
    title: 'Undergraduate study pathway',
    provider: 'Illustrative demo listing',
    category: 'Education',
    location: 'International',
    summary: 'A sample listing used to demonstrate how students will explore study options.',
    deadline: 'Demo deadline: not a real date',
  ),
  Opportunity(
    id: 'demo-skills-01',
    title: 'Digital skills learning pathway',
    provider: 'Illustrative demo listing',
    category: 'Skills',
    location: 'Online',
    summary: 'A sample learning opportunity. Real provider details will be verified before publishing.',
    deadline: 'No application deadline',
  ),
  Opportunity(
    id: 'demo-leadership-01',
    title: 'Youth leadership experience',
    provider: 'Illustrative demo listing',
    category: 'Leadership',
    location: 'Global',
    summary: 'A sample card showing how fellowships and leadership programmes may appear.',
    deadline: 'Demo listing only',
  ),
];

class GlobalPathHome extends StatefulWidget {
  const GlobalPathHome({super.key});

  @override
  State<GlobalPathHome> createState() => _GlobalPathHomeState();
}

class _GlobalPathHomeState extends State<GlobalPathHome> {
  int _selectedIndex = 0;
  final Set<String> _savedIds = <String>{};

  void _toggleSaved(String id) {
    setState(() {
      if (!_savedIds.add(id)) {
        _savedIds.remove(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      DiscoverPage(
        savedIds: _savedIds,
        onToggleSaved: _toggleSaved,
      ),
      SavedPage(
        savedIds: _savedIds,
        onToggleSaved: _toggleSaved,
      ),
      const ApplicationsPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      body: SafeArea(child: pages[_selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmark_border),
            selectedIcon: Icon(Icons.bookmark),
            label: 'Saved',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined),
            selectedIcon: Icon(Icons.assignment),
            label: 'Applications',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class DiscoverPage extends StatefulWidget {
  const DiscoverPage({
    required this.savedIds,
    required this.onToggleSaved,
    super.key,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSaved;

  @override
  State<DiscoverPage> createState() => _DiscoverPageState();
}

class _DiscoverPageState extends State<DiscoverPage> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = demoOpportunities.where((opportunity) {
      final searchText =
          '${opportunity.title} ${opportunity.category} ${opportunity.location}'
              .toLowerCase();
      return searchText.contains(_query.toLowerCase());
    }).toList();

    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7EEF8),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(Icons.public, color: Color(0xFF173B67)),
                    ),
                    const SizedBox(width: 12),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'GLOBALPATH',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.4,
                            color: Color(0xFF173B67),
                          ),
                        ),
                        Text(
                          'Your next opportunity starts here',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text(
                  'Find your next\npossibility.',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontWeight: FontWeight.w800,
                        height: 1.08,
                        color: const Color(0xFF14243A),
                      ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Explore education, skills, work and leadership opportunities around the world.',
                  style: TextStyle(fontSize: 15, height: 1.45, color: Colors.black54),
                ),
                const SizedBox(height: 20),
                TextField(
                  onChanged: (value) => setState(() => _query = value.trim()),
                  decoration: InputDecoration(
                    hintText: 'Search opportunities or categories',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE6EBF2)),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: const BorderSide(color: Color(0xFFE6EBF2)),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF4DE),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF8A5A00), size: 20),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Preview mode: listings below are sample content, not verified or open opportunities.',
                          style: TextStyle(
                            color: Color(0xFF704A0A),
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  'Explore opportunities',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${filtered.length} sample listings',
                  style: const TextStyle(color: Colors.black54, fontSize: 13),
                ),
              ],
            ),
          ),
        ),
        if (filtered.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No sample listings match that search.')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final opportunity = filtered[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: OpportunityCard(
                      opportunity: opportunity,
                      isSaved: widget.savedIds.contains(opportunity.id),
                      onToggleSaved: () => widget.onToggleSaved(opportunity.id),
                    ),
                  );
                },
                childCount: filtered.length,
              ),
            ),
          ),
      ],
    );
  }
}

class OpportunityCard extends StatelessWidget {
  const OpportunityCard({
    required this.opportunity,
    required this.isSaved,
    required this.onToggleSaved,
    super.key,
  });

  final Opportunity opportunity;
  final bool isSaved;
  final VoidCallback onToggleSaved;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF0F8),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    opportunity.category,
                    style: const TextStyle(
                      color: Color(0xFF173B67),
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  tooltip: isSaved ? 'Remove saved listing' : 'Save listing',
                  onPressed: onToggleSaved,
                  icon: Icon(
                    isSaved ? Icons.bookmark : Icons.bookmark_border,
                    color: const Color(0xFF173B67),
                  ),
                ),
              ],
            ),
            Text(
              opportunity.title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 5),
            Text(opportunity.provider, style: const TextStyle(color: Colors.black54)),
            const SizedBox(height: 10),
            Text(opportunity.summary, style: const TextStyle(height: 1.4)),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.location_on_outlined, size: 16, color: Colors.black54),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    opportunity.location,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              opportunity.deadline,
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}

class SavedPage extends StatelessWidget {
  const SavedPage({
    required this.savedIds,
    required this.onToggleSaved,
    super.key,
  });

  final Set<String> savedIds;
  final ValueChanged<String> onToggleSaved;

  @override
  Widget build(BuildContext context) {
    final saved = demoOpportunities
        .where((opportunity) => savedIds.contains(opportunity.id))
        .toList();

    return _SimplePage(
      title: 'Saved opportunities',
      subtitle: 'Keep useful opportunities together while you explore.',
      child: saved.isEmpty
          ? const _EmptyState(
              icon: Icons.bookmark_border,
              title: 'Nothing saved yet',
              message: 'Save a listing from Discover and it will appear here on this device.',
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: saved.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final opportunity = saved[index];
                return OpportunityCard(
                  opportunity: opportunity,
                  isSaved: true,
                  onToggleSaved: () => onToggleSaved(opportunity.id),
                );
              },
            ),
    );
  }
}

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Application tracker',
      subtitle: 'A clear place to organize your applications and next steps.',
      child: _EmptyState(
        icon: Icons.assignment_outlined,
        title: 'Your tracker is ready for its next stage',
        message: 'Application records will be added after the profile and local data workflow is implemented.',
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _SimplePage(
      title: 'Your profile',
      subtitle: 'Build a profile to help organize opportunities that fit your goals.',
      child: _EmptyState(
        icon: Icons.person_outline,
        title: 'Your journey, in one place',
        message: 'Profile creation and secure account sign-in are planned for a later milestone.',
      ),
    );
  }
}

class _SimplePage extends StatelessWidget {
  const _SimplePage({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 28, 20, 16),
          sliver: SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                ),
                const SizedBox(height: 8),
                Text(subtitle, style: const TextStyle(color: Colors.black54, height: 1.4)),
              ],
            ),
          ),
        ),
        SliverFillRemaining(hasScrollBody: false, child: child),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({
    required this.icon,
    required this.title,
    required this.message,
  });

  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: const Color(0xFF6E85A3)),
            const SizedBox(height: 16),
            Text(
              title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.black54, height: 1.45),
            ),
          ],
        ),
      ),
    );
  }
}
