import 'package:flutter/material.dart';
import 'ScheduleAppointmentPage.dart';
import 'myslots.dart';
import 'notificationspage.dart';
import 'ProfilePage.dart';
 
void main() {
  runApp(const NutritionDashboardApp());
}
 
class NutritionDashboardApp extends StatelessWidget {
  const NutritionDashboardApp({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NutriNest Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Georgia',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B4332),
          brightness: Brightness.light,
        ),
      ),
      home: const DashboardHomePage(),
    );
  }
}
 
// ─── Data Model ──────────────────────────────────────────────────────────────
 
class DashboardData {
  final int totalClients;
  final int todaysAppointments;
  final int activeDietPlans;
  final int pendingApprovals;
  final double totalRevenue;
 
  const DashboardData({
    required this.totalClients,
    required this.todaysAppointments,
    required this.activeDietPlans,
    required this.pendingApprovals,
    required this.totalRevenue,
  });
}
// ─── Home Page ────────────────────────────────────────────────────────────────
class DashboardHomePage extends StatefulWidget {
  const DashboardHomePage({super.key});
 
  @override
  State<DashboardHomePage> createState() => _DashboardHomePageState();
}
 

 
class _DashboardHomePageState extends State<DashboardHomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _cardAnimations;
 
  // Mock data – replace with real API calls
  final DashboardData _data = const DashboardData(
    totalClients: 248,
    todaysAppointments: 7,
    activeDietPlans: 183,
    pendingApprovals: 12,
    totalRevenue: 54820.00,
  );
 
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
 
    _cardAnimations = List.generate(5, (i) {
      return CurvedAnimation(
        parent: _controller,
        curve: Interval(i * 0.12, 0.6 + i * 0.08, curve: Curves.easeOutBack),
      );
    });
 
    _controller.forward();
  }
 
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
 
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isWide = size.width > 700;
 
    return Scaffold(
      backgroundColor: const Color(0xFFF4F1EB),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGreeting(),
                  const SizedBox(height: 28),
                  _buildDateBadge(),
                  const SizedBox(height: 32),
                  _buildAppointement(),
                  // _buildSectionLabel('Overview'),
                  const SizedBox(height: 16),
                  // isWide
                  //     ? _buildWideGrid()
                  //     : _buildNarrowList(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  
 Widget _buildAppointement() {
  return Material(
    color: Colors.transparent,
    child: InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const ScheduleAppointmentPage(),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFE9F5EF),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xFF1B4332).withOpacity(0.2),
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1B4332).withOpacity(0.05),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFF1B4332),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.add,
                color: Colors.white,
                size: 15,
              ),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'Appointment Availability',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B4332),
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 18,
              color: Color(0xFF1B4332),
            ),
          ],
        ),
      ),
    ),
  );
}
 
  // ── App Bar ────────────────────────────────────────────────────────────────
 
  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 0,
      floating: true,
      snap: true,
      backgroundColor: const Color(0xFFF4F1EB),
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      title: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: const Color(0xFF1B4332),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.spa_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 10),
          const Text(
            'NutriNest',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Color(0xFF1B4332),
              letterSpacing: 0.5,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
  icon: const Icon(Icons.notifications_none_rounded),
  color: const Color(0xFF1B4332),
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const NotificationsPage(),
      ),
    );
  },
),
        Padding(
  padding: const EdgeInsets.only(right: 16),
  child: MouseRegion(
    onEnter: (_) {
      // This will open the popup automatically on hover (Flutter Web)
    },
    child: PopupMenuButton<String>(
      tooltip: '', // removes default tooltip
      offset: const Offset(0, 40), // moves popup below avatar
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: Colors.white,
      onSelected: (value) {
  if (value == 'profile') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProfilePage(),
      ),
    );

  }else if (value == 'slots') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const SlotsPage(),
      ),
    );

  } else if (value == 'signout') {
    print('Sign Out clicked');
  }
},
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(
          value: 'profile',
          child: Row(
            children: const [
              Icon(Icons.person, size: 18, color: Colors.black87),
              SizedBox(width: 10),
              Text('My Profile'),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'slots',
          child: Row(
            children: const [
              Icon(Icons.schedule, size: 18, color: Colors.black87),
              SizedBox(width: 10),
              Text('My Slots'),
            ],
          ),
        ),
        const PopupMenuDivider(),
        PopupMenuItem(
          value: 'signout',
          child: Row(
            children: const [
              Icon(Icons.logout, size: 18, color: Colors.red),
              SizedBox(width: 10),
              Text(
                'Sign Out',
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
        ),
      ],
      child: const CircleAvatar(
        radius: 18,
        backgroundColor: Color(0xFF52B788),
        child: Text(
          'Dr',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    ),
  ),
),
      ],
    );
  }
 
  // ── Greeting ───────────────────────────────────────────────────────────────
 
  Widget _buildGreeting() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _getGreeting(),
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF6B8F71),
            letterSpacing: 1.2,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Dr. Sarah Mitchell',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B4332),
            height: 1.1,
          ),
        ),
      ],
    );
  }
 
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'GOOD MORNING';
    if (hour < 17) return 'GOOD AFTERNOON';
    return 'GOOD EVENING';
  }
 
  // ── Date Badge ─────────────────────────────────────────────────────────────
 
  Widget _buildDateBadge() {
    final now = DateTime.now();
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    final months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
 
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF1B4332).withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF1B4332).withOpacity(0.12),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.calendar_today_rounded,
            size: 15,
            color: Color(0xFF1B4332),
          ),
          const SizedBox(width: 8),
          Text(
            '${days[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}, ${now.year}',
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF1B4332),
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
 
  // ── Section Label ──────────────────────────────────────────────────────────
 
  Widget _buildSectionLabel(String text) {
    return Row(
      children: [
        Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            letterSpacing: 2,
            fontWeight: FontWeight.w700,
            color: Color(0xFF6B8F71),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Container(
            height: 1,
            color: const Color(0xFF1B4332).withOpacity(0.1),
          ),
        ),
      ],
    );
  }
 
  // ── Card Grid ──────────────────────────────────────────────────────────────
 
  // Widget _buildWideGrid() {
  //   final cards = _buildCardList();
  //   return Column(
  //     children: [
  //       Row(
  //         children: [
  //           Expanded(child: cards[0]),
  //           const SizedBox(width: 14),
  //           Expanded(child: cards[1]),
  //           const SizedBox(width: 14),
  //           Expanded(child: cards[2]),
  //         ],
  //       ),
  //       const SizedBox(height: 14),
  //       Row(
  //         children: [
  //           Expanded(child: cards[3]),
  //           const SizedBox(width: 14),
  //           Expanded(child: cards[4]),
  //         ],
  //       ),
  //     ],
  //   );
  // }
 
  // Widget _buildNarrowList() {
  //   final cards = _buildCardList();
  //   return Column(
  //     children: [
  //       Row(
  //         children: [
  //           Expanded(child: cards[0]),
  //           const SizedBox(width: 14),
  //           Expanded(child: cards[1]),
  //         ],
  //       ),
  //       const SizedBox(height: 14),
  //       Row(
  //         children: [
  //           Expanded(child: cards[2]),
  //           const SizedBox(width: 14),
  //           Expanded(child: cards[3]),
  //         ],
  //       ),
  //       const SizedBox(height: 14),
  //       cards[4],
  //     ],
  //   );
  // }
 
  // List<Widget> _buildCardList() {
  //   final specs = [
  //     _CardSpec(
  //       index: 0,
  //       emoji: '👥',
  //       label: 'Total Clients',
  //       value: _data.totalClients.toString(),
  //       sub: '+14 this month',
  //       accentColor: const Color(0xFF1B4332),
  //       bgColor: const Color(0xFFD8F3DC),
  //     ),
  //     _CardSpec(
  //       index: 1,
  //       emoji: '📅',
  //       label: "Today's Appointments",
  //       value: _data.todaysAppointments.toString(),
  //       sub: '3 completed · 4 upcoming',
  //       accentColor: const Color(0xFF0077B6),
  //       bgColor: const Color(0xFFCAF0F8),
  //     ),
  //     _CardSpec(
  //       index: 2,
  //       emoji: '🥗',
  //       label: 'Active Diet Plans',
  //       value: _data.activeDietPlans.toString(),
  //       sub: '74% of clients',
  //       accentColor: const Color(0xFF6A0572),
  //       bgColor: const Color(0xFFF3D5F5),
  //     ),
  //     _CardSpec(
  //       index: 3,
  //       emoji: '⏳',
  //       label: 'Pending Approvals',
  //       value: _data.pendingApprovals.toString(),
  //       sub: 'Needs your review',
  //       accentColor: const Color(0xFFAA5500),
  //       bgColor: const Color(0xFFFFE8CC),
  //       highlight: _data.pendingApprovals > 0,
  //     ),
  //     _CardSpec(
  //       index: 4,
  //       emoji: '💰',
  //       label: 'Total Revenue Permonth',
  //       value: '₹${_formatRevenue(_data.totalRevenue)}',
  //       sub: 'Current billing cycle',
  //       accentColor: const Color(0xFF005F73),
  //       bgColor: const Color(0xFFD0EFEF),
  //       isWide: true,
  //     ),
  //   ];
 
  //   return specs
  //       .map((s) => _AnimatedSummaryCard(animation: _cardAnimations[s.index], spec: s))
  //       .toList();
  // }
 
  // String _formatRevenue(double value) {
  //   if (value >= 100000) return '${(value / 100000).toStringAsFixed(2)}L';
  //   if (value >= 1000) return '${(value / 1000).toStringAsFixed(1)}K';
  //   return value.toStringAsFixed(0);
  // }
}
 
// ─── Card Spec ────────────────────────────────────────────────────────────────
 
class _CardSpec {
  final int index;
  final String emoji;
  final String label;
  final String value;
  final String sub;
  final Color accentColor;
  final Color bgColor;
  final bool highlight;
  final bool isWide;
 
  const _CardSpec({
    required this.index,
    required this.emoji,
    required this.label,
    required this.value,
    required this.sub,
    required this.accentColor,
    required this.bgColor,
    this.highlight = false,
    this.isWide = false,
  });
}
 
// ─── Animated Card ────────────────────────────────────────────────────────────
 
class _AnimatedSummaryCard extends StatelessWidget {
  final Animation<double> animation;
  final _CardSpec spec;
 
  const _AnimatedSummaryCard({
    required this.animation,
    required this.spec,
  });
 
  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Opacity(
          opacity: animation.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 24 * (1 - animation.value)),
            child: child,
          ),
        );
      },
      child: _SummaryCard(spec: spec),
    );
  }
}
 
// ─── Summary Card ─────────────────────────────────────────────────────────────
 
class _SummaryCard extends StatefulWidget {
  final _CardSpec spec;
 
  const _SummaryCard({required this.spec});
 
  @override
  State<_SummaryCard> createState() => _SummaryCardState();
}
 
class _SummaryCardState extends State<_SummaryCard> {
  bool _pressed = false;
 
  @override
  Widget build(BuildContext context) {
    final s = widget.spec;
 
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) => setState(() => _pressed = false),
      onTapCancel: () => setState(() => _pressed = false),
      onTap: () {

},
      child: AnimatedScale(
        scale: _pressed ? 0.96 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: s.bgColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: s.highlight
                  ? s.accentColor.withOpacity(0.5)
                  : s.accentColor.withOpacity(0.15),
              width: s.highlight ? 1.5 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: s.accentColor.withOpacity(_pressed ? 0.08 : 0.05),
                blurRadius: _pressed ? 8 : 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(s.emoji, style: const TextStyle(fontSize: 26)),
                  if (s.highlight)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: s.accentColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'ACTION',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Text(
                s.value,
                style: TextStyle(
                  fontSize: s.isWide ? 34 : 30,
                  fontWeight: FontWeight.bold,
                  color: s.accentColor,
                  height: 1,
                  fontFamily: 'Georgia',
                ),
              ),
              const SizedBox(height: 6),
              Text(
                s.label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: s.accentColor.withOpacity(0.85),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                s.sub,
                style: TextStyle(
                  fontSize: 11,
                  color: s.accentColor.withOpacity(0.55),
                  letterSpacing: 0.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
 