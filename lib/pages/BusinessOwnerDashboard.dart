import 'package:flutter/material.dart';

class BusinessOwnerDashboard extends StatefulWidget {
  final String token;
  final dynamic user;

  const BusinessOwnerDashboard({
    super.key,
    required this.token,
    required this.user,
  });

  @override
  State<BusinessOwnerDashboard> createState() =>
      _BusinessOwnerDashboardState();
}

class _BusinessOwnerDashboardState
    extends State<BusinessOwnerDashboard> {
  int selectedIndex = 0;

  // Temporary data.
  // Later this will come from your Laravel API.
  final List<Map<String, dynamic>> recentOrders = [
    {
      'id': '#SD-1024',
      'recipient': 'John Kamau',
      'destination': 'Westlands',
      'status': 'in_transit',
      'fee': 'KES 450',
    },
    {
      'id': '#SD-1023',
      'recipient': 'Mary Wanjiku',
      'destination': 'Kilimani',
      'status': 'delivered',
      'fee': 'KES 300',
    },
    {
      'id': '#SD-1022',
      'recipient': 'Brian Otieno',
      'destination': 'Kasarani',
      'status': 'pending',
      'fee': 'KES 550',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071017),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _buildHome(),
            _buildDeliveries(),
            _buildOffers(),
            _buildProfile(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ============================================================
  // HOME
  // ============================================================

  Widget _buildHome() {
    final String userName =
        widget.user['name'] ?? 'Business Owner';

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              22,
              22,
              22,
              0,
            ),
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _buildTopBar(),

                const SizedBox(height: 28),

                // Greeting
                Text(
                  'Good evening,',
                  style: TextStyle(
                    color: const Color(0xFF738292),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  userName,
                  style: const TextStyle(
                    color: Color(0xFFF4F7FA),
                    fontSize: 29,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Ready to get your products moving?',
                  style: TextStyle(
                    color: Color(0xFF738292),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 24),

                _buildCreateDeliveryButton(),

                const SizedBox(height: 28),

                _buildStats(),

                const SizedBox(height: 30),

                _buildSectionHeader(
                  'Active deliveries',
                  'View all',
                  () {
                    setState(() {
                      selectedIndex = 1;
                    });
                  },
                ),

                const SizedBox(height: 13),
              ],
            ),
          ),
        ),

        SliverPadding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                return Padding(
                  padding:
                      const EdgeInsets.only(bottom: 10),
                  child: _buildOrderCard(
                    recentOrders[index],
                  ),
                );
              },
              childCount: recentOrders.length,
            ),
          ),
        ),

        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(
              22,
              20,
              22,
              30,
            ),
            child: _buildFleetOfferCard(),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // TOP BAR
  // ============================================================

  Widget _buildTopBar() {
    return Row(
      children: [
        // Logo
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFB8FF00),
            borderRadius:
                BorderRadius.circular(11),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFB8FF00)
                    .withOpacity(0.25),
                blurRadius: 18,
              ),
            ],
          ),
          child: const Icon(
            Icons.near_me,
            color: Color(0xFF071017),
            size: 22,
          ),
        ),

        const SizedBox(width: 10),

        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.7,
            ),
            children: [
              TextSpan(
                text: 'swift',
                style: TextStyle(
                  color: Color(0xFFEAF0F4),
                ),
              ),
              TextSpan(
                text: 'drop',
                style: TextStyle(
                  color: Color(0xFFB8FF00),
                ),
              ),
            ],
          ),
        ),

        const Spacer(),

        // Notification
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF101B19),
              borderRadius:
                  BorderRadius.circular(13),
              border: Border.all(
                color: const Color(0xFF26352F),
              ),
            ),
            child: Stack(
              children: [
                const Center(
                  child: Icon(
                    Icons.notifications_none_rounded,
                    color: Color(0xFFB9C5C5),
                    size: 21,
                  ),
                ),

                Positioned(
                  top: 9,
                  right: 10,
                  child: Container(
                    width: 7,
                    height: 7,
                    decoration:
                        const BoxDecoration(
                      color: Color(0xFFB8FF00),
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(width: 9),

        // Profile
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: const Color(0xFF19271F),
            borderRadius:
                BorderRadius.circular(13),
            border: Border.all(
              color: const Color(0xFF334139),
            ),
          ),
          child: const Icon(
            Icons.person_outline,
            color: Color(0xFFB8FF00),
            size: 21,
          ),
        ),
      ],
    );
  }

  // ============================================================
  // CREATE DELIVERY
  // ============================================================

  Widget _buildCreateDeliveryButton() {
    return GestureDetector(
      onTap: () {
        // TODO:
        // Navigate to Create Delivery Order page.
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(19),
        decoration: BoxDecoration(
          color: const Color(0xFFB8FF00),
          borderRadius:
              BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFB8FF00)
                  .withOpacity(0.20),
              blurRadius: 25,
              spreadRadius: 1,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 43,
              height: 43,
              decoration: BoxDecoration(
                color: Colors.black
                    .withOpacity(0.12),
                borderRadius:
                    BorderRadius.circular(13),
              ),
              child: const Icon(
                Icons.add_rounded,
                color: Colors.black,
                size: 25,
              ),
            ),

            const SizedBox(width: 14),

            const Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    'Create a delivery',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 15,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Send a new delivery request',
                    style: TextStyle(
                      color: Color(0xFF405000),
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_rounded,
              color: Colors.black,
              size: 22,
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // STATS
  // ============================================================

  Widget _buildStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            'Active',
            '3',
            Icons.local_shipping_outlined,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Delivered',
            '28',
            Icons.check_circle_outline,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Spent',
            'KES 12.4K',
            Icons.payments_outlined,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFFB8FF00),
            size: 19,
          ),

          const SizedBox(height: 13),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF687872),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // SECTION HEADER
  // ============================================================

  Widget _buildSectionHeader(
    String title,
    String action,
    VoidCallback onTap,
  ) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFFEAF0F4),
            fontSize: 17,
            fontWeight: FontWeight.w900,
          ),
        ),

        const Spacer(),

        GestureDetector(
          onTap: onTap,
          child: Text(
            action,
            style: const TextStyle(
              color: Color(0xFFB8FF00),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // ORDER CARD
  // ============================================================

  Widget _buildOrderCard(
    Map<String, dynamic> order,
  ) {
    final String status = order['status'];

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: _statusColor(status)
                  .withOpacity(0.10),
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.local_shipping_outlined,
              color: _statusColor(status),
              size: 21,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      order['id'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(width: 8),

                    _buildStatusBadge(status),
                  ],
                ),

                const SizedBox(height: 6),

                Text(
                  order['recipient'],
                  style: const TextStyle(
                    color: Color(0xFFB9C5C5),
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 3),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF65736F),
                      size: 12,
                    ),
                    const SizedBox(width: 3),
                    Text(
                      order['destination'],
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Text(
            order['fee'],
            style: const TextStyle(
              color: Color(0xFFB8FF00),
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(String status) {
    String label;

    switch (status) {
      case 'in_transit':
        label = 'In transit';
        break;
      case 'delivered':
        label = 'Delivered';
        break;
      case 'pending':
        label = 'Pending';
        break;
      case 'accepted':
        label = 'Accepted';
        break;
      default:
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: _statusColor(status)
            .withOpacity(0.10),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: _statusColor(status),
          fontSize: 8,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'delivered':
        return const Color(0xFFB8FF00);

      case 'in_transit':
        return const Color(0xFF4DD8FF);

      case 'pending':
        return const Color(0xFFFFB84D);

      case 'accepted':
        return const Color(0xFFB8FF00);

      default:
        return const Color(0xFF9AA7A5);
    }
  }

  // ============================================================
  // FLEET OFFER
  // ============================================================

  Widget _buildFleetOfferCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFF151F1B),
        borderRadius:
            BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFF344139),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFB8FF00)
                  .withOpacity(0.10),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.groups_outlined,
              color: Color(0xFFB8FF00),
              size: 23,
            ),
          ),

          const SizedBox(width: 13),

          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Fleet offer waiting',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 5),

                Text(
                  'A delivery fleet has responded to your request.',
                  style: TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 10,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Color(0xFF65736F),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DELIVERIES PAGE
  // ============================================================

  Widget _buildDeliveries() {
    return Column(
      children: [
        _buildPageHeader(
          'My deliveries',
          'Track and manage your orders',
        ),

        Expanded(
          child: ListView.builder(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(22),
            itemCount: recentOrders.length,
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.only(bottom: 10),
                child: _buildOrderCard(
                  recentOrders[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============================================================
  // OFFERS PAGE
  // ============================================================

  Widget _buildOffers() {
    return Column(
      children: [
        _buildPageHeader(
          'Fleet offers',
          'Responses to your delivery requests',
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              _buildOffer(
                'Swift Riders',
                '3 riders available',
                'KES 420',
              ),

              const SizedBox(height: 12),

              _buildOffer(
                'Nairobi Express Fleet',
                '8 riders available',
                'KES 480',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildOffer(
    String fleetName,
    String riders,
    String price,
  ) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFFB8FF00)
                  .withOpacity(0.10),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.groups_outlined,
              color: Color(0xFFB8FF00),
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  fleetName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  riders,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                price,
                style: const TextStyle(
                  color: Color(0xFFB8FF00),
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'View offer',
                style: TextStyle(
                  color: Color(0xFF687872),
                  fontSize: 9,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROFILE
  // ============================================================

  Widget _buildProfile() {
    final String name =
        widget.user['name'] ?? 'Business Owner';

    final String email =
        widget.user['email'] ?? '';

    return Column(
      children: [
        _buildPageHeader(
          'Profile',
          'Manage your account',
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(22),
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF101B19),
                  borderRadius:
                      BorderRadius.circular(17),
                  border: Border.all(
                    color: const Color(0xFF26352F),
                  ),
                ),
                child: Column(
                  children: [
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color:
                            const Color(0xFF19271F),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color:
                              const Color(0xFFB8FF00),
                        ),
                      ),
                      child: const Icon(
                        Icons.person_outline,
                        color:
                            Color(0xFFB8FF00),
                        size: 34,
                      ),
                    ),

                    const SizedBox(height: 14),

                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      email,
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFB8FF00)
                            .withOpacity(0.08),
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'BUSINESS OWNER',
                        style: TextStyle(
                          color:
                              Color(0xFFB8FF00),
                          fontSize: 9,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              _profileOption(
                Icons.business_outlined,
                'Business profile',
              ),

              _profileOption(
                Icons.location_on_outlined,
                'Business locations',
              ),

              _profileOption(
                Icons.settings_outlined,
                'Settings',
              ),

              _profileOption(
                Icons.logout_rounded,
                'Log out',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _profileOption(
    IconData icon,
    String title,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 9),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF7F8D89),
          size: 21,
        ),
        title: Text(
          title,
          style: const TextStyle(
            color: Color(0xFFDCE3E7),
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        trailing: const Icon(
          Icons.chevron_right,
          color: Color(0xFF52615C),
          size: 19,
        ),
        onTap: () {},
      ),
    );
  }

  // ============================================================
  // PAGE HEADER
  // ============================================================

  Widget _buildPageHeader(
    String title,
    String subtitle,
  ) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        22,
        22,
        22,
        10,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF101B19),
              borderRadius:
                  BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF26352F),
              ),
            ),
            child: const Icon(
              Icons.notifications_none,
              color: Color(0xFFB8C3C0),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BOTTOM NAVIGATION
  // ============================================================

  Widget _buildBottomNavigation() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0B1514),
        border: Border(
          top: BorderSide(
            color: Color(0xFF26352F),
          ),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        backgroundColor:
            const Color(0xFF0B1514),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor:
            const Color(0xFFB8FF00),
        unselectedItemColor:
            const Color(0xFF53615D),
        selectedFontSize: 10,
        unselectedFontSize: 10,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.home_outlined,
            ),
            activeIcon: Icon(
              Icons.home_rounded,
            ),
            label: 'Home',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.local_shipping_outlined,
            ),
            activeIcon: Icon(
              Icons.local_shipping_rounded,
            ),
            label: 'Deliveries',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.groups_outlined,
            ),
            activeIcon: Icon(
              Icons.groups_rounded,
            ),
            label: 'Offers',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.person_outline,
            ),
            activeIcon: Icon(
              Icons.person,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}