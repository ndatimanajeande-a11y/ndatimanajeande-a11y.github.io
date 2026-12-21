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
  final List<_ApplicationRecord> _applications = <_ApplicationRecord>[];
  final Map<String, String> _profile = <String, String>{
    'name': '', 'country': '', 'education': '', 'goal': '',
  };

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
      ApplicationsPage(
        records: _applications,
        onAdd: (title, provider) => setState(() => _applications.add(_ApplicationRecord(title, provider))),
        onStatus: (record, status) => setState(() => record.status = status),
        onDelete: (record) => setState(() => _applications.remove(record)),
      ),
      ProfilePage(
        profile: _profile,
        onSave: (values) => setState(() => _profile.addAll(values)),
      ),
      const GlobalPathwayPage(),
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
          NavigationDestination(
            icon: Icon(Icons.route_outlined),
            selectedIcon: Icon(Icons.route),
            label: 'Pathway',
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

class _ApplicationRecord {
  _ApplicationRecord(this.title, this.provider);
  final String title;
  final String provider;
  String status = 'Preparing';
}

class ApplicationsPage extends StatelessWidget {
  const ApplicationsPage({
    required this.records,
    required this.onAdd,
    required this.onStatus,
    required this.onDelete,
    super.key,
  });

  final List<_ApplicationRecord> records;
  final void Function(String, String) onAdd;
  final void Function(_ApplicationRecord, String) onStatus;
  final ValueChanged<_ApplicationRecord> onDelete;

  Future<void> _addDialog(BuildContext context) async {
    final title = TextEditingController();
    final provider = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final result = await showDialog<List<String>>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Add an application'),
        content: Form(
          key: formKey,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            TextFormField(
              controller: title,
              decoration: const InputDecoration(labelText: 'Programme or opportunity'),
              validator: (value) => value == null || value.trim().isEmpty ? 'Enter a name' : null,
            ),
            const SizedBox(height: 10),
            TextFormField(
              controller: provider,
              decoration: const InputDecoration(labelText: 'Provider or institution'),
              validator: (value) => value == null || value.trim().isEmpty ? 'Enter a provider' : null,
            ),
          ]),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              if (formKey.currentState!.validate()) {
                Navigator.pop(dialogContext, [title.text.trim(), provider.text.trim()]);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
    title.dispose();
    provider.dispose();
    if (result != null) onAdd(result[0], result[1]);
  }

  @override
  Widget build(BuildContext context) {
    return _SimplePage(
      title: 'Application workspace',
      subtitle: 'Organize your next steps from preparation to a final decision.',
      action: FilledButton.icon(
        onPressed: () => _addDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      child: records.isEmpty
          ? _EmptyState(
              icon: Icons.assignment_outlined,
              title: 'Your application journey starts here',
              message: 'Add a programme, scholarship, internship or fellowship to track your progress.',
              action: FilledButton.icon(
                onPressed: () => _addDialog(context),
                icon: const Icon(Icons.add),
                label: const Text('Add an application'),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
              itemCount: records.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final record = records[index];
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(children: [
                        Expanded(child: Text(record.title, style: const TextStyle(fontWeight: FontWeight.w800))),
                        PopupMenuButton<String>(
                          tooltip: 'Update status',
                          onSelected: (value) => onStatus(record, value),
                          itemBuilder: (_) => const [
                            PopupMenuItem(value: 'Interested', child: Text('Interested')),
                            PopupMenuItem(value: 'Preparing', child: Text('Preparing')),
                            PopupMenuItem(value: 'Ready to apply', child: Text('Ready to apply')),
                            PopupMenuItem(value: 'Submitted', child: Text('Submitted')),
                            PopupMenuItem(value: 'Interview / assessment', child: Text('Interview / assessment')),
                            PopupMenuItem(value: 'Offer received', child: Text('Offer received')),
                            PopupMenuItem(value: 'Not selected', child: Text('Not selected')),
                            PopupMenuItem(value: 'Withdrawn', child: Text('Withdrawn')),
                          ],
                        ),
                      ]),
                      const SizedBox(height: 4),
                      Text(record.provider, style: const TextStyle(color: Colors.black54)),
                      const SizedBox(height: 8),
                      Row(children: [
                        Chip(label: Text(record.status)),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: () => onDelete(record),
                          icon: const Icon(Icons.delete_outline, size: 17),
                          label: const Text('Remove'),
                        ),
                      ]),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({required this.profile, required this.onSave, super.key});
  final Map<String, String> profile;
  final ValueChanged<Map<String, String>> onSave;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late final TextEditingController _name;
  late final TextEditingController _country;
  late final TextEditingController _education;
  late final TextEditingController _goal;
  bool _editing = false;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.profile['name']);
    _country = TextEditingController(text: widget.profile['country']);
    _education = TextEditingController(text: widget.profile['education']);
    _goal = TextEditingController(text: widget.profile['goal']);
  }

  @override
  void dispose() {
    _name.dispose();
    _country.dispose();
    _education.dispose();
    _goal.dispose();
    super.dispose();
  }

  void _save() {
    widget.onSave({
      'name': _name.text.trim(),
      'country': _country.text.trim(),
      'education': _education.text.trim(),
      'goal': _goal.text.trim(),
    });
    setState(() => _editing = false);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved for this app session.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final completed = widget.profile.values.where((value) => value.trim().isNotEmpty).length;
    return _SimplePage(
      title: 'Student profile',
      subtitle: 'A portable starting point for your education and career journey.',
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('PROFILE COMPLETENESS', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 11, letterSpacing: 1)),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: completed / 4, minHeight: 8),
                const SizedBox(height: 8),
                Text('$completed of 4 profile details added'),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          if (_editing) ...[
            _profileField('Full name', _name, 'Your name'),
            _profileField('Country of residence', _country, 'Country'),
            _profileField('Education level', _education, 'e.g. Secondary school graduate'),
            _profileField('Current goal', _goal, 'e.g. Study computer science'),
            FilledButton(onPressed: _save, child: const Text('Save profile')),
          ] else ...[
            _profileValue('Full name', widget.profile['name']),
            _profileValue('Country of residence', widget.profile['country']),
            _profileValue('Education level', widget.profile['education']),
            _profileValue('Current goal', widget.profile['goal']),
            OutlinedButton.icon(
              onPressed: () => setState(() => _editing = true),
              icon: const Icon(Icons.edit_outlined),
              label: const Text('Edit profile'),
            ),
          ],
          const SizedBox(height: 12),
          const Text(
            'Prototype note: this profile is held in the current app session only. There is no account, secure cloud storage or cross-device sync yet.',
            style: TextStyle(color: Colors.black54, fontSize: 12, height: 1.4),
          ),
        ],
      ),
    );
  }

  Widget _profileField(String label, TextEditingController controller, String hint) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        TextField(controller: controller, decoration: InputDecoration(hintText: hint)),
      ]),
    );
  }

  Widget _profileValue(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        const SizedBox(height: 3),
        Text(value == null || value.isEmpty ? 'Not added yet' : value),
        const Divider(height: 18),
      ]),
    );
  }
}

class _SimplePage extends StatelessWidget {
  const _SimplePage({
    required this.title,
    required this.subtitle,
    required this.child,
    this.action,
  });

  final String title;
  final String subtitle;
  final Widget child;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(20, 28, 12, 16),
          sliver: SliverToBoxAdapter(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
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
                if (action != null) action!,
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


class GlobalPathwayPage extends StatefulWidget {
  const GlobalPathwayPage({super.key});

  @override
  State<GlobalPathwayPage> createState() => _GlobalPathwayPageState();
}

class _GlobalPathwayPageState extends State<GlobalPathwayPage> {
  final _origin = TextEditingController();
  final _destination = TextEditingController();
  final _citizenship = TextEditingController();
  String _category = 'Study';
  String _stage = 'Secondary school graduate';
  String _funding = 'Full funding needed';
  bool _built = false;

  @override
  void dispose() {
    _origin.dispose();
    _destination.dispose();
    _citizenship.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isStudy = _category == 'Study' || _category == 'Scholarships' || _category == 'Research';
    final tasks = isStudy
        ? const [
            'Find recognised universities and programmes in your destination.',
            'Check entry qualifications, teaching language and application deadlines.',
            'Compare government, university and foundation scholarships. Confirm exactly what each award covers.',
            'Check the correct student visa, financial evidence, insurance and accommodation requirements.',
            'Verify student work-hour limits and post-study options under current official rules.',
          ]
        : _category == 'Work' || _category == 'Internships'
            ? const [
                'Find employers and opportunities that accept applicants from abroad.',
                'Check occupation, language, qualification and experience requirements.',
                'Confirm the correct work permit and whether employer sponsorship is required.',
                'Compare salary after tax, housing, insurance, relocation costs and worker protections.',
                'Check permit duration, renewal conditions and whether changing employers is allowed.',
              ]
            : const [
                'Find official programme providers and current calls in your destination.',
                'Check citizenship, residence, age, education and experience restrictions.',
                'Confirm stipend, grant, travel, accommodation and participation costs.',
                'Check visa or activity authorisation requirements before travelling.',
                'Prepare your CV, statement, references and a deadline checklist.',
              ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
      children: [
        const Text('GLOBAL EXPLORER',
            style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.4, color: Color(0xFF1769AA))),
        const SizedBox(height: 8),
        Text('Build your pathway across borders',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        const Text(
          'Choose any starting country and any destination. GlobalPath helps you map the questions and steps to investigate.',
          style: TextStyle(color: Colors.black54, height: 1.45),
        ),
        const SizedBox(height: 20),
        _pathField('Where are you living now?', _origin, 'e.g. Rwanda'),
        const SizedBox(height: 12),
        _pathField('Where do you want to go?', _destination, 'e.g. Burundi, Italy, Japan or worldwide'),
        const SizedBox(height: 12),
        _pathField('Citizenship / passport country', _citizenship, 'e.g. Rwanda'),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _category,
          decoration: const InputDecoration(labelText: 'What do you want to do?', border: OutlineInputBorder()),
          items: const ['Study', 'Scholarships', 'Work', 'Internships', 'Research', 'Skills', 'Leadership', 'Entrepreneurship']
              .map((value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
          onChanged: (value) => setState(() { _category = value ?? 'Study'; _built = false; }),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _stage,
          decoration: const InputDecoration(labelText: 'Your current stage', border: OutlineInputBorder()),
          items: const ['Secondary school graduate', 'Undergraduate student', 'Graduate / bachelor degree holder', 'Master degree holder', 'PhD / researcher', 'Early-career professional', 'Experienced professional', 'Entrepreneur']
              .map((value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
          onChanged: (value) => setState(() { _stage = value ?? _stage; _built = false; }),
        ),
        const SizedBox(height: 12),
        DropdownButtonFormField<String>(
          value: _funding,
          decoration: const InputDecoration(labelText: 'Funding situation', border: OutlineInputBorder()),
          items: const ['Full funding needed', 'Partial funding needed', 'Can self-fund some costs', 'Employer-sponsored / funded', 'Exploring options']
              .map((value) => DropdownMenuItem(value: value, child: Text(value))).toList(),
          onChanged: (value) => setState(() { _funding = value ?? _funding; _built = false; }),
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: () {
            if (_origin.text.trim().isEmpty || _destination.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Enter your current country and destination first.')),
              );
              return;
            }
            setState(() => _built = true);
          },
          icon: const Icon(Icons.route),
          label: const Text('Build my pathway'),
        ),
        if (_built) ...[
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${_origin.text.trim()} → ${_destination.text.trim()}',
                    style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 19, color: Color(0xFF173B67))),
                const SizedBox(height: 6),
                Text('$_category · $_stage · $_funding', style: const TextStyle(color: Colors.black54)),
                const Divider(height: 24),
                const Text('Your pathway checklist', style: TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 10),
                for (var i = 0; i < tasks.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      CircleAvatar(radius: 13, child: Text('${i + 1}', style: const TextStyle(fontSize: 12))),
                      const SizedBox(width: 10),
                      Expanded(child: Text(tasks[i], style: const TextStyle(height: 1.4))),
                    ]),
                  ),
              ]),
            ),
          ),
          const SizedBox(height: 12),
          const Card(
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Text(
                'Important: this is a planning prototype, not a live opportunity search or legal assessment. Check official government and provider sources. Visa and work rules can depend on citizenship, legal residence and destination.',
                style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.45),
              ),
            ),
          ),
        ],
        const SizedBox(height: 14),
        const Text(
          'Worldwide by design. Verified country data and live opportunity feeds will be added progressively; this prototype does not claim complete global coverage of current openings.',
          style: TextStyle(fontSize: 12, color: Colors.black54, height: 1.4),
        ),
      ],
    );
  }

  Widget _pathField(String label, TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      textCapitalization: TextCapitalization.words,
      decoration: InputDecoration(labelText: label, hintText: hint, border: const OutlineInputBorder()),
      onChanged: (_) { if (_built) setState(() => _built = false); },
    );
  }
}
