import 'package:flutter/material.dart';

class RiderDashboard extends StatefulWidget {
  final String token;
  final dynamic user;

  const RiderDashboard({
    super.key,
    required this.token,
    required this.user,
  });

  @override
  State<RiderDashboard> createState() =>
      _RiderDashboardState();
}

class _RiderDashboardState extends State<RiderDashboard> {
  int selectedIndex = 0;

  bool isAvailable = true;

  // Temporary mock data.
  // Later these will come from your Laravel API.
  Map<String, dynamic>? currentDelivery = {
    'id': '#SD-1024',
    'business': 'Swift Mart',
    'pickup': 'Kilimani',
    'destination': 'Westlands',
    'recipient': 'John Kamau',
    'phone': '+254 712 345 678',
    'fee': 'KES 550',
    'distance': '8.4 km',
    'status': 'picked_up',
  };

  final List<Map<String, dynamic>> deliveryRequests = [
    {
      'id': '#SD-1030',
      'business': 'Kilimani Fresh Foods',
      'pickup': 'Kilimani',
      'destination': 'Lavington',
      'fee': 'KES 420',
      'distance': '5.7 km',
    },
    {
      'id': '#SD-1029',
      'business': 'Nairobi Electronics',
      'pickup': 'CBD',
      'destination': 'Kasarani',
      'fee': 'KES 680',
      'distance': '12.3 km',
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
            _buildRequests(),
            _buildEarnings(),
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
        widget.user['name'] ?? 'Rider';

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

                const Text(
                  'Good evening,',
                  style: TextStyle(
                    color: Color(0xFF738292),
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
                  'Ready for your next delivery?',
                  style: TextStyle(
                    color: Color(0xFF738292),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 24),

                _buildAvailabilityCard(),

                const SizedBox(height: 22),

                _buildStats(),

                const SizedBox(height: 30),

                _buildSectionHeader(
                  'Current delivery',
                  currentDelivery == null
                      ? ''
                      : 'View',
                  () {},
                ),

                const SizedBox(height: 13),

                if (currentDelivery != null)
                  _buildCurrentDelivery()
                else
                  _buildNoDelivery(),

                const SizedBox(height: 28),

                _buildSectionHeader(
                  'Nearby requests',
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
                  child: _buildRequestCard(
                    deliveryRequests[index],
                  ),
                );
              },
              childCount: deliveryRequests.length,
            ),
          ),
        ),

        const SliverToBoxAdapter(
          child: SizedBox(height: 30),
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

        _notificationButton(),

        const SizedBox(width: 9),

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
            Icons.two_wheeler_outlined,
            color: Color(0xFFB8FF00),
            size: 21,
          ),
        ),
      ],
    );
  }

  Widget _notificationButton() {
    return Container(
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
    );
  }

  // ============================================================
  // AVAILABILITY
  // ============================================================

  Widget _buildAvailabilityCard() {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(17),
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
              color: isAvailable
                  ? const Color(0xFFB8FF00)
                      .withOpacity(0.10)
                  : const Color(0xFFFFB84D)
                      .withOpacity(0.10),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: Icon(
              isAvailable
                  ? Icons.radio_button_checked
                  : Icons.pause_circle_outline,
              color: isAvailable
                  ? const Color(0xFFB8FF00)
                  : const Color(0xFFFFB84D),
              size: 22,
            ),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  isAvailable
                      ? 'You are available'
                      : 'You are offline',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  isAvailable
                      ? 'You can receive delivery requests.'
                      : 'You will not receive new requests.',
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: isAvailable,
            onChanged: (value) {
              setState(() {
                isAvailable = value;
              });
            },
            activeColor:
                const Color(0xFFB8FF00),
            activeTrackColor:
                const Color(0xFF405000),
          ),
        ],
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
            'Today',
            '8',
            Icons.local_shipping_outlined,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Earnings',
            'KES 2.4K',
            Icons.payments_outlined,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Rating',
            '4.9',
            Icons.star_outline,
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
              fontSize: 15,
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
  // CURRENT DELIVERY
  // ============================================================

  Widget _buildCurrentDelivery() {
    final delivery = currentDelivery!;

    return Container(
      padding: const EdgeInsets.all(16),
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
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFB8FF00)
                      .withOpacity(0.10),
                  borderRadius:
                      BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_shipping_outlined,
                  color: Color(0xFFB8FF00),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      delivery['id'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      delivery['business'],
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              _statusBadge(
                delivery['status'],
              ),
            ],
          ),

          const SizedBox(height: 18),

          _deliveryRoute(
            delivery['pickup'],
            delivery['destination'],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(
                Icons.person_outline,
                color: Color(0xFF687872),
                size: 15,
              ),

              const SizedBox(width: 6),

              Text(
                delivery['recipient'],
                style: const TextStyle(
                  color: Color(0xFFC5CECC),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),

              const Spacer(),

              Text(
                delivery['fee'],
                style: const TextStyle(
                  color: Color(0xFFB8FF00),
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          SizedBox(
            width: double.infinity,
            child: GestureDetector(
              onTap: () {
                _updateDeliveryStatus();
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color:
                      const Color(0xFFB8FF00),
                  borderRadius:
                      BorderRadius.circular(11),
                ),
                child: Center(
                  child: Text(
                    _nextActionText(
                      delivery['status'],
                    ),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _nextActionText(String status) {
    switch (status) {
      case 'accepted':
        return 'Arrived at pickup';

      case 'arrived_pickup':
        return 'Mark as picked up';

      case 'picked_up':
        return 'Start delivery';

      case 'in_transit':
        return 'Mark as delivered';

      default:
        return 'Update delivery';
    }
  }

  void _updateDeliveryStatus() {
    if (currentDelivery == null) return;

    setState(() {
      switch (currentDelivery!['status']) {
        case 'accepted':
          currentDelivery!['status'] =
              'arrived_pickup';
          break;

        case 'arrived_pickup':
          currentDelivery!['status'] =
              'picked_up';
          break;

        case 'picked_up':
          currentDelivery!['status'] =
              'in_transit';
          break;

        case 'in_transit':
          currentDelivery!['status'] =
              'delivered';
          break;

        case 'delivered':
          currentDelivery = null;
          break;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Delivery status updated.',
        ),
        backgroundColor:
            Color(0xFF19271F),
      ),
    );
  }

  Widget _deliveryRoute(
    String pickup,
    String destination,
  ) {
    return Row(
      children: [
        Expanded(
          child: _locationBox(
            Icons.radio_button_checked,
            'PICKUP',
            pickup,
          ),
        ),

        const SizedBox(width: 10),

        const Icon(
          Icons.arrow_forward,
          color: Color(0xFF485650),
          size: 17,
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _locationBox(
            Icons.location_on_outlined,
            'DELIVER TO',
            destination,
          ),
        ),
      ],
    );
  }

  Widget _locationBox(
    IconData icon,
    String label,
    String location,
  ) {
    return Container(
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: const Color(0xFF0B1514),
        borderRadius:
            BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: const Color(0xFFB8FF00),
            size: 14,
          ),

          const SizedBox(height: 7),

          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF52615C),
              fontSize: 7,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            location,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFFD7DEDC),
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNoDelivery() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(17),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.two_wheeler_outlined,
            color: Color(0xFF52615C),
            size: 35,
          ),

          SizedBox(height: 10),

          Text(
            'No active delivery',
            style: TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w800,
            ),
          ),

          SizedBox(height: 5),

          Text(
            'New delivery requests will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF687872),
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // REQUESTS
  // ============================================================

  Widget _buildRequests() {
    return Column(
      children: [
        _buildPageHeader(
          'Delivery requests',
          'Available deliveries near you',
        ),

        Expanded(
          child: ListView.builder(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(22),
            itemCount: deliveryRequests.length,
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.only(bottom: 12),
                child: _buildRequestCard(
                  deliveryRequests[index],
                  large: true,
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRequestCard(
    Map<String, dynamic> request, {
    bool large = false,
  }) {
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
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: const Color(0xFFB8FF00)
                      .withOpacity(0.10),
                  borderRadius:
                      BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.inventory_2_outlined,
                  color: Color(0xFFB8FF00),
                  size: 21,
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      request['id'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      request['business'],
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                request['fee'],
                style: const TextStyle(
                  color: Color(0xFFB8FF00),
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          _deliveryRoute(
            request['pickup'],
            request['destination'],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.route_outlined,
                color: Color(0xFF687872),
                size: 14,
              ),

              const SizedBox(width: 5),

              Text(
                request['distance'],
                style: const TextStyle(
                  color: Color(0xFF687872),
                  fontSize: 10,
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () {
                  _acceptRequest(request);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 9,
                  ),
                  decoration: BoxDecoration(
                    color:
                        const Color(0xFFB8FF00),
                    borderRadius:
                        BorderRadius.circular(9),
                  ),
                  child: const Text(
                    'Accept',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _acceptRequest(
    Map<String, dynamic> request,
  ) {
    setState(() {
      currentDelivery = {
        'id': request['id'],
        'business': request['business'],
        'pickup': request['pickup'],
        'destination': request['destination'],
        'recipient': 'Recipient',
        'phone': '+254 700 000 000',
        'fee': request['fee'],
        'distance': request['distance'],
        'status': 'accepted',
      };

      selectedIndex = 0;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${request['id']} accepted.',
        ),
        backgroundColor:
            const Color(0xFF19271F),
      ),
    );
  }

  // ============================================================
  // EARNINGS
  // ============================================================

  Widget _buildEarnings() {
    return Column(
      children: [
        _buildPageHeader(
          'Earnings',
          'Track your delivery income',
        ),

        Expanded(
          child: ListView(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(22),
            children: [
              Container(
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: const Color(0xFF101B19),
                  borderRadius:
                      BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF26352F),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'This month',
                      style: TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'KES 38,450',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        const Icon(
                          Icons.trending_up,
                          color:
                              Color(0xFFB8FF00),
                          size: 15,
                        ),

                        const SizedBox(width: 4),

                        const Text(
                          '+12.5%',
                          style: TextStyle(
                            color:
                                Color(0xFFB8FF00),
                            fontSize: 10,
                            fontWeight:
                                FontWeight.w800,
                          ),
                        ),

                        const SizedBox(width: 5),

                        const Text(
                          'from last month',
                          style: TextStyle(
                            color:
                                Color(0xFF687872),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              _earningsRow(
                'Today',
                'KES 2,450',
                '8 deliveries',
              ),

              _earningsRow(
                'This week',
                'KES 12,850',
                '36 deliveries',
              ),

              _earningsRow(
                'This month',
                'KES 38,450',
                '112 deliveries',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _earningsRow(
    String period,
    String amount,
    String deliveries,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.payments_outlined,
            color: Color(0xFFB8FF00),
            size: 21,
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  period,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  deliveries,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          Text(
            amount,
            style: const TextStyle(
              color: Color(0xFFB8FF00),
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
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
        widget.user['name'] ?? 'Rider';

    final String email =
        widget.user['email'] ?? '';

    return Column(
      children: [
        _buildPageHeader(
          'My profile',
          'Manage your rider account',
        ),

        Expanded(
          child: ListView(
            physics:
                const BouncingScrollPhysics(),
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
                      width: 75,
                      height: 75,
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
                        size: 37,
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
                        color:
                            const Color(0xFFB8FF00)
                                .withOpacity(0.08),
                        borderRadius:
                            BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'RIDER',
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
                Icons.two_wheeler_outlined,
                'Vehicle information',
              ),

              _profileOption(
                Icons.badge_outlined,
                'License information',
              ),

              _profileOption(
                Icons.groups_outlined,
                'My fleet',
              ),

              _profileOption(
                Icons.star_outline,
                'My ratings',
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

          _notificationButton(),
        ],
      ),
    );
  }

  // ============================================================
  // STATUS
  // ============================================================

  Widget _statusBadge(String status) {
    String text;

    switch (status) {
      case 'accepted':
        text = 'Accepted';
        break;

      case 'arrived_pickup':
        text = 'At pickup';
        break;

      case 'picked_up':
        text = 'Picked up';
        break;

      case 'in_transit':
        text = 'In transit';
        break;

      case 'delivered':
        text = 'Delivered';
        break;

      default:
        text = status;
    }

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFB8FF00)
            .withOpacity(0.08),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFFB8FF00),
          fontSize: 7,
          fontWeight: FontWeight.w900,
        ),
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
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w900,
          ),
        ),

        const Spacer(),

        if (action.isNotEmpty)
          GestureDetector(
            onTap: onTap,
            child: Text(
              action,
              style: const TextStyle(
                color: Color(0xFFB8FF00),
                fontSize: 10,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
      ],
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
            label: 'Requests',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.payments_outlined,
            ),
            activeIcon: Icon(
              Icons.payments_rounded,
            ),
            label: 'Earnings',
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