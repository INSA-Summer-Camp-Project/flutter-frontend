import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Brand Colors from Image
    const bgColor = Color(0xFFFCFAF5);
    const navBarColor = Color(0xFFFFFFFF);
    const primaryTerracotta = Color(0xFFBA6436);
    const selectedNavBg = Color(0xFFF5E6DB);

    return Scaffold(
      backgroundColor: bgColor,
      body: IndexedStack(
        index: _currentIndex,
        children: [
          const _MarketplaceTab(),
          const Center(child: Text('My Jobs - Under Construction')),
          const Center(child: Text('Inbox - Under Construction')),
          const _ProfileDevTab(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        backgroundColor: navBarColor,
        elevation: 10,
        indicatorColor: selectedNavBg,
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined, color: Colors.black87), selectedIcon: Icon(Icons.explore, color: primaryTerracotta), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.work_outline, color: Colors.black87), selectedIcon: Icon(Icons.work, color: primaryTerracotta), label: 'My Jobs'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline, color: Colors.black87), selectedIcon: Icon(Icons.chat_bubble, color: primaryTerracotta), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.person_outline, color: Colors.black87), selectedIcon: Icon(Icons.person, color: primaryTerracotta), label: 'Profile'),
        ],
      ),
    );
  }
}

class _MarketplaceTab extends StatelessWidget {
  const _MarketplaceTab();

  @override
  Widget build(BuildContext context) {
    const primaryTerracotta = Color(0xFFBA6436);
    const textDark = Color(0xFF2D231E);
    const lightBeige = Color(0xFFF5E6DB);

    return SafeArea(
      child: CustomScrollView(
        slivers: [
          // Header & Search
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Current Location', style: TextStyle(fontSize: 12, color: Colors.brown[400])),
                          const Row(
                            children: [
                              Icon(Icons.location_on, size: 16, color: primaryTerracotta),
                              SizedBox(width: 4),
                              Text('Addis Ababa, ET', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textDark)),
                              Icon(Icons.keyboard_arrow_down, size: 20, color: textDark),
                            ],
                          ),
                        ],
                      ),
                      const CircleAvatar(
                        backgroundColor: lightBeige,
                        child: Icon(Icons.notifications_none, color: primaryTerracotta),
                      )
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text('What do you need\nhelp with today?', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, height: 1.2, color: textDark)),
                  const SizedBox(height: 20),
                  // Search Bar
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE8E0D5)),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search for services...',
                        hintStyle: TextStyle(color: Colors.brown[300]),
                        prefixIcon: const Icon(Icons.search, color: primaryTerracotta),
                        suffixIcon: Container(
                          margin: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: primaryTerracotta, borderRadius: BorderRadius.circular(10)),
                          child: const Icon(Icons.tune, color: Colors.white, size: 20),
                        ),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          
          // Hero Banner
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFBA6436), Color(0xFF8B4513)], // Terracotta to Dark Brown
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('20% OFF', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
                          SizedBox(height: 4),
                          Text('On your first home cleaning service!', style: TextStyle(color: Color(0xFFF5E6DB), fontSize: 14)),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), shape: BoxShape.circle),
                      child: const Icon(Icons.cleaning_services, color: Colors.white, size: 32),
                    )
                  ],
                ),
              ),
            ),
          ),

          // Categories Horizontal List
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.only(top: 32.0, bottom: 16.0),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Categories', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textDark)),
                        TextButton(
                          onPressed: () => context.push('/categories'),
                          child: const Text('See All', style: TextStyle(color: primaryTerracotta, fontWeight: FontWeight.bold)),
                        )
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 110,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      children: const [
                        // Earthy chart tones from the image
                        _CategoryItem(icon: Icons.plumbing, label: 'Plumbing', colorHex: 0xFFD79B7D),
                        _CategoryItem(icon: Icons.electrical_services, label: 'Electrician', colorHex: 0xFFC27E5A),
                        _CategoryItem(icon: Icons.cleaning_services, label: 'Cleaning', colorHex: 0xFFBA6436),
                        _CategoryItem(icon: Icons.format_paint, label: 'Painting', colorHex: 0xFF9E5020),
                        _CategoryItem(icon: Icons.carpenter, label: 'Carpentry', colorHex: 0xFF763610),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Popular Services Vertical List
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Text('Popular Services', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: textDark)),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const _ServiceCard(title: 'Deep Home Cleaning', price: '\$50/hr', rating: '4.8', icon: Icons.clean_hands),
                const SizedBox(height: 16),
                const _ServiceCard(title: 'AC Maintenance & Repair', price: '\$80/hr', rating: '4.9', icon: Icons.ac_unit),
                const SizedBox(height: 16),
                const _ServiceCard(title: 'Furniture Assembly', price: '\$40/hr', rating: '4.7', icon: Icons.chair),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

// Sub-components
class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final int colorHex;

  const _CategoryItem({required this.icon, required this.label, required this.colorHex});

  @override
  Widget build(BuildContext context) {
    final catColor = Color(colorHex);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: catColor.withOpacity(0.15), borderRadius: BorderRadius.circular(16)),
            child: Icon(icon, color: catColor, size: 32),
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF2D231E))),
        ],
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final String title;
  final String price;
  final String rating;
  final IconData icon;

  const _ServiceCard({required this.title, required this.price, required this.rating, required this.icon});

  @override
  Widget build(BuildContext context) {
    const textDark = Color(0xFF2D231E);
    const primaryTerracotta = Color(0xFFBA6436);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE8E0D5)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.01), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: const Color(0xFFF5E6DB), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: primaryTerracotta),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: textDark)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFD79B7D), size: 16),
                    const SizedBox(width: 4),
                    Text(rating, style: const TextStyle(fontWeight: FontWeight.bold, color: textDark)),
                    const SizedBox(width: 8),
                    Text('• 120 reviews', style: TextStyle(color: Colors.brown[300], fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: primaryTerracotta, fontSize: 16)),
        ],
      ),
    );
  }
}

class _ProfileDevTab extends StatelessWidget {
  const _ProfileDevTab();

  @override
  Widget build(BuildContext context) {
    const primaryTerracotta = Color(0xFFBA6436);
    
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Profile', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Color(0xFF2D231E))),
            const SizedBox(height: 32),
            ListTile(
              leading: const CircleAvatar(backgroundColor: primaryTerracotta, child: Icon(Icons.person, color: Colors.white)),
              title: const Text('Guest User', style: TextStyle(fontWeight: FontWeight.bold)),
              subtitle: const Text('Not logged in'),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => context.push('/login'),
            ),
            const SizedBox(height: 32),
            const Text('Developer Links', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
            const SizedBox(height: 8),
            Card(
              elevation: 0,
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade200)),
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.admin_panel_settings, color: primaryTerracotta),
                    title: const Text('Admin Dashboard'),
                    trailing: const Icon(Icons.open_in_new, size: 16),
                    onTap: () => context.push('/admin'),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.app_registration, color: primaryTerracotta),
                    title: const Text('Test Registration Flow'),
                    trailing: const Icon(Icons.open_in_new, size: 16),
                    onTap: () => context.push('/signup'),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
