import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const FaikogApp());
}

class FaikogApp extends StatelessWidget {
  const FaikogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FAIKOG EA LIMITED',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0A2540),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0A2540),
          primary: const Color(0xFF0A2540),
          secondary: const Color(0xFF00A896),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    HomePage(),
    AboutPage(),
    ServicesPage(),
    PortfolioPage(),
    ContactPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) {
          setState(() => _currentIndex = index);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.info_outline), label: 'About'),
          NavigationDestination(icon: Icon(Icons.engineering), label: 'Services'),
          NavigationDestination(icon: Icon(Icons.work_outline), label: 'Portfolio'),
          NavigationDestination(icon: Icon(Icons.contact_mail), label: 'Contact'),
        ],
      ),
    );
  }
}

// ==================== HOME ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: const Color(0xFF0A2540),
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                'FAIKOG EA',
                style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF0A2540), Color(0xFF163B5F)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: const Center(
                  child: Padding(
                    padding: EdgeInsets.all(24),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.apartment, size: 64, color: Colors.white70),
                        SizedBox(height: 16),
                        Text(
                          'Engineering Excellence\n& Infrastructure',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Building sustainable legacy & smart infrastructure across Kenya',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Faikog East Africa is a specialized infrastructure design and construction firm. '
                    'We integrate advanced engineering technology with proven field practices to deliver '
                    'long-term value for clients, partners, and communities.',
                    style: TextStyle(fontSize: 15, color: Colors.grey[700], height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  _InfoCard(
                    icon: Icons.architecture,
                    title: 'Integrated Engineering',
                    subtitle: 'Civil, structural and geotechnical design under one roof',
                  ),
                  _InfoCard(
                    icon: Icons.manage_accounts,
                    title: 'Project Management',
                    subtitle: 'Cost control, valuation, tendering & quality oversight',
                  ),
                  _InfoCard(
                    icon: Icons.verified,
                    title: 'NCA Accredited',
                    subtitle: 'Fully certified with the National Construction Authority',
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Schedule Technical Consultation'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF00A896),
                      foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _InfoCard({required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFF0A2540).withOpacity(0.1),
          child: Icon(icon, color: const Color(0xFF0A2540)),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(subtitle),
      ),
    );
  }
}

// ==================== ABOUT ====================
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About FAIKOG EA'),
        backgroundColor: const Color(0xFF0A2540),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Corporate Profile & Engineering Excellence',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            'Incorporated on April 25, 2021 (PVT-EYU7LQ8), Faikog East Africa Limited was founded '
            'to deliver modern civil, structural, project management, and contract administration '
            'services across Kenya.\n\n'
            'From our head offices in Eldoret, we operate across more than 12 counties. '
            'We integrate technical expertise, Building Information Modeling (BIM), and sustainable '
            'construction practices.',
            style: TextStyle(fontSize: 15, height: 1.5, color: Colors.grey[800]),
          ),
          const SizedBox(height: 24),
          const Text('Our Vision', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            'To redefine Africa’s built environment through specialized engineering design excellence, '
            'creating resilient, intelligent, and sustainable infrastructure for generations to come.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          const Text('Our Mission', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
            'Deliver innovative civil and structural engineering solutions that merge technology '
            'with sustainable practices, ensuring safety, budget accuracy, and smart constructibility.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 28),
          const Text('Six Pillars of Excellence', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ..._pillars.map((p) => ListTile(
                leading: const Icon(Icons.check_circle, color: Color(0xFF00A896)),
                title: Text(p, style: const TextStyle(fontWeight: FontWeight.w500)),
                dense: true,
              )),
          const SizedBox(height: 20),
          Card(
            color: const Color(0xFF0A2540),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Statutory Compliance', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(height: 8),
                  Text('• NCA Accredited Building & Civil Engineering Enterprise', style: TextStyle(color: Colors.white70)),
                  Text('• KRA Tax Compliance: KRAELD1453988925', style: TextStyle(color: Colors.white70)),
                  Text('• Operative across Eldoret, Kisumu, Nairobi, Kitale & 8+ counties', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const List<String> _pillars = [
    '1. Sustainability',
    '2. Measurability',
    '3. Attainability',
    '4. Reliability',
    '5. Teamwork',
    '6. Compliance & Governance',
  ];
}

// ==================== SERVICES ====================
class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Services'),
        backgroundColor: const Color(0xFF0A2540),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'End-to-End Civil & Structural Solutions',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Professional engineering designed for efficiency, structural integrity, and regulatory compliance.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          ..._services.map((s) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                child: ExpansionTile(
                  leading: Icon(s.icon, color: const Color(0xFF0A2540)),
                  title: Text(s.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      child: Text(s.description, style: TextStyle(color: Colors.grey[700])),
                    ),
                  ],
                ),
              )),
          const SizedBox(height: 24),
          const Text('How We Deliver Projects', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          ..._workflow.asMap().entries.map((e) {
            final i = e.key + 1;
            final step = e.value;
            return ListTile(
              leading: CircleAvatar(
                backgroundColor: const Color(0xFF00A896),
                child: Text('$i', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              title: Text(step.title, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(step.desc),
            );
          }),
        ],
      ),
    );
  }

  static final List<_Service> _services = [
    _Service(Icons.architecture, 'Civil Engineering Design',
        'Full civil works design including roads, drainage, earthworks and site development.'),
    _Service(Icons.apartment, 'Structural Engineering',
        'Reinforced concrete, steel and composite structural design with seismic considerations.'),
    _Service(Icons.terrain, 'Geotechnical Services',
        'Site investigation, foundation design and ground improvement recommendations.'),
    _Service(Icons.manage_history, 'Project Management & Contract Administration',
        'Cost control, tendering, valuation, quality assurance and site supervision.'),
    _Service(Icons.assignment, 'Building Information Modeling (BIM)',
        '3D modeling, clash detection and coordinated construction documentation.'),
  ];

  static final List<_Step> _workflow = [
    _Step('Discovery & Scope', 'Risk assessment, site parameters and client goals defined early.'),
    _Step('Detailed Design', 'Calculations, structural modeling and approval documentation.'),
    _Step('Procurement', 'Cost modeling, tendering support and contractor evaluation.'),
    _Step('Site Supervision', 'Quality checks, material testing and milestone valuation.'),
    _Step('Close-Out', 'As-built documentation, handover compliance and final audit.'),
  ];
}

class _Service {
  final IconData icon;
  final String title;
  final String description;
  _Service(this.icon, this.title, this.description);
}

class _Step {
  final String title;
  final String desc;
  _Step(this.title, this.desc);
}

// ==================== PORTFOLIO ====================
class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Portfolio'),
        backgroundColor: const Color(0xFF0A2540),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Featured Infrastructure Projects',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Landmark commercial, residential, industrial and civic assignments delivered across Kenya.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 16),
          ..._projects.map((p) => Card(
                margin: const EdgeInsets.only(bottom: 16),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      height: 140,
                      width: double.infinity,
                      color: const Color(0xFF0A2540).withOpacity(0.85),
                      child: Center(
                        child: Icon(p.icon, size: 56, color: Colors.white70),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(p.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                          const SizedBox(height: 4),
                          Text(p.category, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
                          const SizedBox(height: 8),
                          Text(p.description),
                          const SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            children: [
                              Chip(label: Text(p.location), visualDensity: VisualDensity.compact),
                              Chip(label: Text(p.status), visualDensity: VisualDensity.compact),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }

  static final List<_Project> _projects = [
    _Project(
      Icons.business,
      'Commercial Complex – Eldoret',
      'Commercial',
      'Full structural framing design, seismic validation and NCA compliance for a multi-storey commercial development.',
      'Eldoret',
      'Completed',
    ),
    _Project(
      Icons.home_work,
      'Residential Estate Development',
      'Residential',
      'Civil works, road network, drainage and structural design for a large housing scheme.',
      'Uasin Gishu',
      'Completed',
    ),
    _Project(
      Icons.warehouse,
      'Industrial Warehouse & Logistics Hub',
      'Industrial',
      'Steel structure design, foundation engineering and site supervision for a modern warehouse facility.',
      'Nairobi / Athi River',
      'Completed',
    ),
    _Project(
      Icons.sports_soccer,
      'Sports & Institutional Facility',
      'Sports & Institutional',
      'Structural and civil design for educational and sports infrastructure projects.',
      'Western Kenya',
      'Completed',
    ),
  ];
}

class _Project {
  final IconData icon;
  final String title;
  final String category;
  final String description;
  final String location;
  final String status;
  _Project(this.icon, this.title, this.category, this.description, this.location, this.status);
}

// ==================== CONTACT ====================
class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contact Us'),
        backgroundColor: const Color(0xFF0A2540),
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Let’s Discuss Your Next Development',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Reach out to our engineering team for technical proposals, site visits or contract inquiries.',
            style: TextStyle(color: Colors.grey[700]),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  const ListTile(
                    leading: Icon(Icons.location_on, color: Color(0xFF0A2540)),
                    title: Text('Eldoret Headquarters'),
                    subtitle: Text('P.O. BOX 8781-30100\nEldoret, Kenya'),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.email, color: Color(0xFF0A2540)),
                    title: const Text('Email'),
                    subtitle: const Text('info@faikogea.co.ke'),
                    onTap: () => _launch('mailto:info@faikogea.co.ke'),
                  ),
                  const Divider(),
                  ListTile(
                    leading: const Icon(Icons.phone, color: Color(0xFF0A2540)),
                    title: const Text('Phone'),
                    subtitle: const Text('+254 711 755 229'),
                    onTap: () => _launch('tel:+254711755229'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: const Color(0xFF0A2540),
            child: const Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Company Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Certificate of Incorporation: PVT-EYU7LQ8', style: TextStyle(color: Colors.white70)),
                  Text('Registered: April 25, 2021', style: TextStyle(color: Colors.white70)),
                  Text('NCA Accredited', style: TextStyle(color: Colors.white70)),
                  Text('KRA: KRAELD1453988925', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () => _launch('mailto:info@faikogea.co.ke?subject=Technical Consultation Request'),
            icon: const Icon(Icons.send),
            label: const Text('Send Proposal Request'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF00A896),
              foregroundColor: Colors.white,
              minimumSize: const Size(double.infinity, 52),
            ),
          ),
        ],
      ),
    );
  }
}
