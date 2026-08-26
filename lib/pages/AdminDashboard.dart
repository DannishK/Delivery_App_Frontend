import 'package:flutter/material.dart';

class AdminDashboard extends StatefulWidget {
  final String token;
  final dynamic user;

  const AdminDashboard({
    super.key,
    required this.token,
    required this.user,
  });

  @override
  State<AdminDashboard> createState() =>
      _AdminDashboardState();
}

class _AdminDashboardState
    extends State<AdminDashboard> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF071017),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: [
            _buildOverview(),
            _buildUsers(),
            _buildBusinesses(),
            _buildDeliveries(),
            _buildAdminProfile(),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // ============================================================
  // OVERVIEW
  // ============================================================

  Widget _buildOverview() {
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

                const SizedBox(height: 30),

                const Text(
                  'Admin overview',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.8,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Monitor and manage the SwiftDrop platform.',
                  style: TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 11,
                  ),
                ),

                const SizedBox(height: 24),

                _buildMainStats(),

                const SizedBox(height: 28),

                _buildSectionHeader(
                  'Platform activity',
                  'Today',
                ),

                const SizedBox(height: 13),

                _buildActivityCard(),

                const SizedBox(height: 28),

                _buildSectionHeader(
                  'Pending actions',
                  'View all',
                ),

                const SizedBox(height: 13),

                _buildPendingActions(),

                const SizedBox(height: 30),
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

        const SizedBox(width: 9),

        Container(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 7,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFB8FF00)
                .withOpacity(0.08),
            borderRadius:
                BorderRadius.circular(5),
          ),
          child: const Text(
            'ADMIN',
            style: TextStyle(
              color: Color(0xFFB8FF00),
              fontSize: 7,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),

        const Spacer(),

        _notificationButton(),

        const SizedBox(width: 9),

        Container(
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
          child: const Icon(
            Icons.admin_panel_settings_outlined,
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
  // MAIN STATS
  // ============================================================

  Widget _buildMainStats() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _statCard(
                'Users',
                '1,248',
                Icons.people_outline,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _statCard(
                'Businesses',
                '284',
                Icons.storefront_outlined,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: _statCard(
                'Fleets',
                '73',
                Icons.groups_outlined,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _statCard(
                'Riders',
                '891',
                Icons.two_wheeler_outlined,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        Row(
          children: [
            Expanded(
              child: _statCard(
                'Active deliveries',
                '126',
                Icons.local_shipping_outlined,
              ),
            ),

            const SizedBox(width: 10),

            Expanded(
              child: _statCard(
                'Revenue',
                'KES 842K',
                Icons.payments_outlined,
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _statCard(
    String title,
    String value,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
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
            size: 20,
          ),

          const SizedBox(height: 14),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w900,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF687872),
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PLATFORM ACTIVITY
  // ============================================================

  Widget _buildActivityCard() {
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
      child: Column(
        children: [
          _activityRow(
            Icons.local_shipping_outlined,
            'Deliveries today',
            '342',
            '+18%',
          ),

          const Divider(
            color: Color(0xFF26352F),
            height: 25,
          ),

          _activityRow(
            Icons.person_add_alt_outlined,
            'New users',
            '48',
            '+12%',
          ),

          const Divider(
            color: Color(0xFF26352F),
            height: 25,
          ),

          _activityRow(
            Icons.storefront_outlined,
            'New businesses',
            '11',
            '+8%',
          ),

          const Divider(
            color: Color(0xFF26352F),
            height: 25,
          ),

          _activityRow(
            Icons.two_wheeler_outlined,
            'Active riders',
            '487',
            'Live',
          ),
        ],
      ),
    );
  }

  Widget _activityRow(
    IconData icon,
    String title,
    String value,
    String change,
  ) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFF19271F),
            borderRadius:
                BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: const Color(0xFFB8FF00),
            size: 19,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFFC8D0CE),
              fontSize: 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),

        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w900,
          ),
        ),

        const SizedBox(width: 10),

        Container(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 7,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFB8FF00)
                .withOpacity(0.08),
            borderRadius:
                BorderRadius.circular(5),
          ),
          child: Text(
            change,
            style: const TextStyle(
              color: Color(0xFFB8FF00),
              fontSize: 7,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // PENDING ACTIONS
  // ============================================================

  Widget _buildPendingActions() {
    return Column(
      children: [
        _pendingCard(
          Icons.storefront_outlined,
          'Business verification',
          '8 businesses waiting for approval',
        ),

        const SizedBox(height: 9),

        _pendingCard(
          Icons.groups_outlined,
          'Fleet verification',
          '4 fleets waiting for approval',
        ),

        const SizedBox(height: 9),

        _pendingCard(
          Icons.two_wheeler_outlined,
          'Rider verification',
          '17 riders waiting for verification',
        ),
      ],
    );
  }

  Widget _pendingCard(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFFB84D)
                  .withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFFFB84D),
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.chevron_right,
            color: Color(0xFF52615C),
            size: 20,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // USERS
  // ============================================================

  Widget _buildUsers() {
    return Column(
      children: [
        _buildPageHeader(
          'Users',
          'Manage all platform users',
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          child: _searchBar(
            'Search users...',
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: ListView(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 22,
            ),
            children: [
              _userCard(
                'Brian Otieno',
                'brian@email.com',
                'Rider',
                Icons.two_wheeler_outlined,
              ),

              _userCard(
                'Mary Wanjiku',
                'mary@email.com',
                'Business Owner',
                Icons.storefront_outlined,
              ),

              _userCard(
                'David Kimani',
                'david@email.com',
                'Fleet Manager',
                Icons.groups_outlined,
              ),

              _userCard(
                'John Kamau',
                'john@email.com',
                'Rider',
                Icons.two_wheeler_outlined,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _userCard(
    String name,
    String email,
    String role,
    IconData icon,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFF19271F),
              borderRadius:
                  BorderRadius.circular(11),
            ),
            child: Icon(
              icon,
              color: const Color(0xFFB8FF00),
              size: 20,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  email,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 9,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  role,
                  style: const TextStyle(
                    color: Color(0xFFB8FF00),
                    fontSize: 8,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.more_vert,
            color: Color(0xFF687872),
            size: 20,
          ),
        ],
      ),
    );
  }

  // ============================================================
  // BUSINESSES
  // ============================================================

  Widget _buildBusinesses() {
    return Column(
      children: [
        _buildPageHeader(
          'Businesses',
          'Manage registered businesses',
        ),

        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 22,
          ),
          child: _searchBar(
            'Search businesses...',
          ),
        ),

        const SizedBox(height: 15),

        Expanded(
          child: ListView(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 22,
            ),
            children: [
              _businessCard(
                'Swift Mart',
                'Retail',
                'Verified',
              ),

              _businessCard(
                'Kilimani Fresh Foods',
                'Food & Grocery',
                'Pending',
              ),

              _businessCard(
                'Nairobi Electronics',
                'Electronics',
                'Verified',
              ),

              _businessCard(
                'Urban Fashion',
                'Fashion',
                'Pending',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _businessCard(
    String name,
    String type,
    String status,
  ) {
    final bool verified =
        status == 'Verified';

    return Container(
      margin:
          const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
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
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF19271F),
              borderRadius:
                  BorderRadius.circular(11),
            ),
            child: const Icon(
              Icons.storefront_outlined,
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
                  name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  type,
                  style: const TextStyle(
                    color: Color(0xFF687872),
                    fontSize: 9,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: verified
                  ? const Color(0xFFB8FF00)
                      .withOpacity(0.08)
                  : const Color(0xFFFFB84D)
                      .withOpacity(0.08),
              borderRadius:
                  BorderRadius.circular(6),
            ),
            child: Text(
              status,
              style: TextStyle(
                color: verified
                    ? const Color(0xFFB8FF00)
                    : const Color(0xFFFFB84D),
                fontSize: 7,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DELIVERIES
  // ============================================================

  Widget _buildDeliveries() {
    return Column(
      children: [
        _buildPageHeader(
          'Deliveries',
          'Monitor all platform deliveries',
        ),

        Expanded(
          child: ListView(
            physics:
                const BouncingScrollPhysics(),
            padding: const EdgeInsets.all(22),
            children: [
              _deliveryCard(
                '#SD-1032',
                'Swift Mart',
                'Kilimani',
                'Westlands',
                'In transit',
                'KES 550',
              ),

              _deliveryCard(
                '#SD-1031',
                'Nairobi Electronics',
                'CBD',
                'Kasarani',
                'Delivered',
                'KES 680',
              ),

              _deliveryCard(
                '#SD-1030',
                'Fresh Foods',
                'Lavington',
                'Karen',
                'Pending',
                'KES 420',
              ),

              _deliveryCard(
                '#SD-1029',
                'Urban Fashion',
                'Westlands',
                'Kileleshwa',
                'Assigned',
                'KES 480',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _deliveryCard(
    String id,
    String business,
    String pickup,
    String destination,
    String status,
    String fee,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(15),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                id,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),

              const Spacer(),

              _deliveryStatus(status),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              const Icon(
                Icons.storefront_outlined,
                color: Color(0xFF687872),
                size: 15,
              ),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  business,
                  style: const TextStyle(
                    color: Color(0xFFC8D0CE),
                    fontSize: 10,
                  ),
                ),
              ),

              Text(
                fee,
                style: const TextStyle(
                  color: Color(0xFFB8FF00),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              Text(
                pickup,
                style: const TextStyle(
                  color: Color(0xFF687872),
                  fontSize: 9,
                ),
              ),

              const Padding(
                padding:
                    EdgeInsets.symmetric(
                  horizontal: 8,
                ),
                child: Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF52615C),
                  size: 13,
                ),
              ),

              Text(
                destination,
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

  Widget _deliveryStatus(String status) {
    Color color;

    if (status == 'Delivered') {
      color = const Color(0xFFB8FF00);
    } else if (status == 'Pending') {
      color = const Color(0xFFFFB84D);
    } else {
      color = const Color(0xFF5DD6FF);
    }

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius:
            BorderRadius.circular(6),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: color,
          fontSize: 7,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  // ============================================================
  // ADMIN PROFILE
  // ============================================================

  Widget _buildAdminProfile() {
    final String name =
        widget.user['name'] ?? 'Administrator';

    final String email =
        widget.user['email'] ?? '';

    return Column(
      children: [
        _buildPageHeader(
          'Admin profile',
          'Platform administration',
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
                        Icons.admin_panel_settings,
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
                        'ADMINISTRATOR',
                        style: TextStyle(
                          color:
                              Color(0xFFB8FF00),
                          fontSize: 8,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              _adminOption(
                Icons.verified_user_outlined,
                'Verification management',
              ),

              _adminOption(
                Icons.security_outlined,
                'Security',
              ),

              _adminOption(
                Icons.settings_outlined,
                'Platform settings',
              ),

              _adminOption(
                Icons.history_outlined,
                'Activity logs',
              ),

              _adminOption(
                Icons.logout_rounded,
                'Log out',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _adminOption(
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
  // SEARCH
  // ============================================================

  Widget _searchBar(String hint) {
    return Container(
      height: 45,
      decoration: BoxDecoration(
        color: const Color(0xFF101B19),
        borderRadius:
            BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFF26352F),
        ),
      ),
      child: TextField(
        style: const TextStyle(
          color: Colors.white,
          fontSize: 11,
        ),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(
            color: Color(0xFF52615C),
            fontSize: 11,
          ),
          prefixIcon: const Icon(
            Icons.search,
            color: Color(0xFF687872),
            size: 19,
          ),
          border: InputBorder.none,
          contentPadding:
              const EdgeInsets.symmetric(
            vertical: 13,
          ),
        ),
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
        14,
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

  Widget _buildSectionHeader(
    String title,
    String action,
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

        Text(
          action,
          style: const TextStyle(
            color: Color(0xFFB8FF00),
            fontSize: 9,
            fontWeight: FontWeight.w800,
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
        selectedFontSize: 9,
        unselectedFontSize: 9,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(
              Icons.dashboard_outlined,
            ),
            activeIcon: Icon(
              Icons.dashboard_rounded,
            ),
            label: 'Overview',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.people_outline,
            ),
            activeIcon: Icon(
              Icons.people,
            ),
            label: 'Users',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.storefront_outlined,
            ),
            activeIcon: Icon(
              Icons.storefront,
            ),
            label: 'Businesses',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.local_shipping_outlined,
            ),
            activeIcon: Icon(
              Icons.local_shipping,
            ),
            label: 'Deliveries',
          ),

          BottomNavigationBarItem(
            icon: Icon(
              Icons.admin_panel_settings_outlined,
            ),
            activeIcon: Icon(
              Icons.admin_panel_settings,
            ),
            label: 'Admin',
          ),
        ],
      ),
    );
  }
}