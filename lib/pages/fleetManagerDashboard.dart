import 'package:flutter/material.dart';

class FleetManagerDashboard extends StatefulWidget {
  final String token;
  final dynamic user;

  const FleetManagerDashboard({
    super.key,
    required this.token,
    required this.user,
  });

  @override
  State<FleetManagerDashboard> createState() =>
      _FleetManagerDashboardState();
}

class _FleetManagerDashboardState
    extends State<FleetManagerDashboard> {
  int selectedIndex = 0;

  // Temporary data.
  // These will eventually come from your Laravel API.
  final List<Map<String, dynamic>> deliveryOffers = [
    {
      'id': '#SD-1027',
      'business': 'Kilimani Fresh Foods',
      'pickup': 'Kilimani',
      'destination': 'Westlands',
      'fee': 'KES 550',
      'distance': '8.4 km',
    },
    {
      'id': '#SD-1026',
      'business': 'Nairobi Electronics',
      'pickup': 'CBD',
      'destination': 'Kasarani',
      'fee': 'KES 650',
      'distance': '11.2 km',
    },
  ];

  final List<Map<String, dynamic>> riders = [
    {
      'name': 'Brian Otieno',
      'status': 'available',
      'deliveries': 42,
      'rating': '4.8',
    },
    {
      'name': 'Kevin Kiptoo',
      'status': 'on_delivery',
      'deliveries': 37,
      'rating': '4.7',
    },
    {
      'name': 'Samuel Kamau',
      'status': 'available',
      'deliveries': 29,
      'rating': '4.9',
    },
  ];

  final List<Map<String, dynamic>> activeDeliveries = [
    {
      'id': '#SD-1024',
      'rider': 'Kevin Kiptoo',
      'business': 'Swift Mart',
      'destination': 'Westlands',
      'status': 'in_transit',
    },
    {
      'id': '#SD-1021',
      'rider': 'Brian Otieno',
      'business': 'Mama Fresh',
      'destination': 'Kilimani',
      'status': 'picked_up',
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
            _buildOffers(),
            _buildRiders(),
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


  Widget _buildHome() {
    final String userName =
        widget.user['name'] ?? 'Fleet Manager';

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
                  'Keep your fleet moving.',
                  style: TextStyle(
                    color: Color(0xFF738292),
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 24),

                _buildFleetStatus(),

                const SizedBox(height: 24),

                _buildStats(),

                const SizedBox(height: 30),

                _buildSectionHeader(
                  'New delivery offers',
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
                  child: _buildDeliveryOffer(
                    deliveryOffers[index],
                  ),
                );
              },
              childCount: deliveryOffers.length,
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
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                _buildSectionHeader(
                  'Active deliveries',
                  'View all',
                  () {},
                ),

                const SizedBox(height: 13),

                ...activeDeliveries.map(
                  (delivery) => Padding(
                    padding:
                        const EdgeInsets.only(bottom: 10),
                    child: _buildActiveDelivery(
                      delivery,
                    ),
                  ),
                ),
              ],
            ),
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
            Icons.groups_outlined,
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
  // FLEET STATUS
  // ============================================================

  Widget _buildFleetStatus() {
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
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFFB8FF00)
                  .withOpacity(0.10),
              borderRadius:
                  BorderRadius.circular(13),
            ),
            child: const Icon(
              Icons.radio_button_checked,
              color: Color(0xFFB8FF00),
              size: 21,
            ),
          ),

          const SizedBox(width: 13),

          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Fleet is active',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'Your fleet is currently accepting delivery requests.',
                  style: TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),

          Switch(
            value: true,
            onChanged: (value) {},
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
            'Riders',
            '12',
            Icons.people_outline,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Active',
            '4',
            Icons.local_shipping_outlined,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: _buildStatCard(
            'Earnings',
            'KES 18.7K',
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
  // DELIVERY OFFERS
  // ============================================================

  Widget _buildDeliveryOffer(
    Map<String, dynamic> offer,
  ) {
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
                      offer['id'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      offer['business'],
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),

              Text(
                offer['fee'],
                style: const TextStyle(
                  color: Color(0xFFB8FF00),
                  fontSize: 13,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: _locationInfo(
                  Icons.radio_button_checked,
                  'Pickup',
                  offer['pickup'],
                ),
              ),

              const Icon(
                Icons.arrow_forward,
                color: Color(0xFF485650),
                size: 16,
              ),

              Expanded(
                child: _locationInfo(
                  Icons.location_on_outlined,
                  'Deliver',
                  offer['destination'],
                ),
              ),
            ],
          ),

          const SizedBox(height: 13),

          Row(
            children: [
              const Icon(
                Icons.route_outlined,
                color: Color(0xFF687872),
                size: 14,
              ),

              const SizedBox(width: 5),

              Text(
                offer['distance'],
                style: const TextStyle(
                  color: Color(0xFF687872),
                  fontSize: 10,
                ),
              ),

              const Spacer(),

              _smallButton(
                'Decline',
                false,
                () {},
              ),

              const SizedBox(width: 8),

              _smallButton(
                'Accept',
                true,
                () {
                  _acceptOffer(offer);
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _locationInfo(
    IconData icon,
    String label,
    String location,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF687872),
          size: 13,
        ),

        const SizedBox(width: 6),

        Expanded(
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  color: Color(0xFF52615C),
                  fontSize: 8,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                location,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFC5CECC),
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _smallButton(
    String text,
    bool primary,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: primary
              ? const Color(0xFFB8FF00)
              : const Color(0xFF19231F),
          borderRadius:
              BorderRadius.circular(9),
          border: Border.all(
            color: primary
                ? const Color(0xFFB8FF00)
                : const Color(0xFF334139),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: primary
                ? Colors.black
                : const Color(0xFF889691),
            fontSize: 9,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }

  void _acceptOffer(
    Map<String, dynamic> offer,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${offer['id']} accepted.',
        ),
        backgroundColor:
            const Color(0xFF19271F),
      ),
    );
  }

  // ============================================================
  // ACTIVE DELIVERIES
  // ============================================================

  Widget _buildActiveDelivery(
    Map<String, dynamic> delivery,
  ) {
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
              color: const Color(0xFF4DD8FF)
                  .withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.local_shipping_outlined,
              color: Color(0xFF4DD8FF),
              size: 21,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      delivery['id'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),

                    const SizedBox(width: 7),

                    _statusBadge(
                      delivery['status'],
                    ),
                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  '${delivery['rider']} • ${delivery['business']}',
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 10,
                  ),
                ),

                const SizedBox(height: 3),

                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF52615C),
                      size: 12,
                    ),

                    const SizedBox(width: 3),

                    Text(
                      delivery['destination'],
                      style: const TextStyle(
                        color: Color(0xFF687872),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Color(0xFF52615C),
          ),
        ],
      ),
    );
  }

  Widget _statusBadge(String status) {
    String text;

    switch (status) {
      case 'in_transit':
        text = 'In transit';
        break;

      case 'picked_up':
        text = 'Picked up';
        break;

      case 'delivered':
        text = 'Delivered';
        break;

      default:
        text = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 7,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFF4DD8FF)
            .withOpacity(0.08),
        borderRadius:
            BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF4DD8FF),
          fontSize: 7,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }

  // ============================================================
  // OFFERS PAGE
  // ============================================================

  Widget _buildOffers() {
    return Column(
      children: [
        _buildPageHeader(
          'Delivery offers',
          'Requests available to your fleet',
        ),

        Expanded(
          child: ListView.builder(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(22),
            itemCount: deliveryOffers.length,
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.only(bottom: 12),
                child: _buildDeliveryOffer(
                  deliveryOffers[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============================================================
  // RIDERS PAGE
  // ============================================================

  Widget _buildRiders() {
    return Column(
      children: [
        _buildPageHeader(
          'Fleet riders',
          'Manage your registered riders',
        ),

        Padding(
          padding:
              const EdgeInsets.fromLTRB(22, 10, 22, 10),
          child: GestureDetector(
            onTap: () {
              // TODO:
              // Navigate to Add Rider page.
            },
            child: Container(
              width: double.infinity,
              padding:
                  const EdgeInsets.symmetric(
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFB8FF00),
                borderRadius:
                    BorderRadius.circular(13),
              ),
              child: const Row(
                mainAxisAlignment:
                    MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.person_add_alt_1,
                    color: Colors.black,
                    size: 18,
                  ),

                  SizedBox(width: 8),

                  Text(
                    'Add rider',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        Expanded(
          child: ListView.builder(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              22,
              8,
              22,
              20,
            ),
            itemCount: riders.length,
            itemBuilder: (context, index) {
              return Padding(
                padding:
                    const EdgeInsets.only(bottom: 10),
                child: _buildRiderCard(
                  riders[index],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildRiderCard(
    Map<String, dynamic> rider,
  ) {
    final bool available =
        rider['status'] == 'available';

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
            width: 45,
            height: 45,
            decoration: BoxDecoration(
              color: const Color(0xFF19271F),
              shape: BoxShape.circle,
              border: Border.all(
                color: available
                    ? const Color(0xFFB8FF00)
                    : const Color(0xFF334139),
              ),
            ),
            child: Icon(
              Icons.person_outline,
              color: available
                  ? const Color(0xFFB8FF00)
                  : const Color(0xFF687872),
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  rider['name'],
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 5),

                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration:
                          BoxDecoration(
                        color: available
                            ? const Color(
                                0xFFB8FF00,
                              )
                            : const Color(
                                0xFFFFB84D,
                              ),
                        shape: BoxShape.circle,
                      ),
                    ),

                    const SizedBox(width: 5),

                    Text(
                      available
                          ? 'Available'
                          : 'On delivery',
                      style: const TextStyle(
                        color:
                            Color(0xFF687872),
                        fontSize: 9,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.star,
                    color: Color(0xFFB8FF00),
                    size: 13,
                  ),

                  const SizedBox(width: 3),

                  Text(
                    rider['rating'],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 5),

              Text(
                '${rider['deliveries']} deliveries',
                style: const TextStyle(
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
        widget.user['name'] ?? 'Fleet Manager';

    final String email =
        widget.user['email'] ?? '';

    return Column(
      children: [
        _buildPageHeader(
          'Fleet profile',
          'Manage your fleet account',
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
                        Icons.groups_outlined,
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
                        'FLEET MANAGER',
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
                Icons.groups_outlined,
                'Fleet information',
              ),

              _profileOption(
                Icons.people_outline,
                'Manage riders',
              ),

              _profileOption(
                Icons.account_balance_wallet_outlined,
                'Earnings',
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
              Icons.inventory_2_outlined,
            ),
            activeIcon: Icon(
              Icons.inventory_2_rounded,
            ),
            label: 'Offers',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.people_outline,
            ),
            activeIcon: Icon(
              Icons.people_rounded,
            ),
            label: 'Riders',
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