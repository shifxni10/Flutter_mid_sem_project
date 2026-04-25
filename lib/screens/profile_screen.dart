import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/bottom_nav_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController(text: 'FATHIMA SIPANI');
  final _emailController =
      TextEditingController(text: 'fathimaSipani@gmail.com');
  final _phoneController = TextEditingController(text: '0753500637');
  bool _isEditing = false;

  final List<Map<String, dynamic>> _orders = [
    {
      'id': '#VLR-00291',
      'date': 'Mar 28, 2025',
      'status': 'DELIVERED',
      'amount': '\$349',
      'statusColor': const Color(0xFFC9A84C),
    },
    {
      'id': '#VLR-00187',
      'date': 'Feb 14, 2025',
      'status': 'DELIVERED',
      'amount': '\$599',
      'statusColor': const Color(0xFFC9A84C),
    },
    {
      'id': '#VLR-00104',
      'date': 'Jan 02, 2025',
      'status': 'DELIVERED',
      'amount': '\$229',
      'statusColor': const Color(0xFFC9A84C),
    },
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  InputDecoration _goldInputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.montserrat(
        color: Colors.white38,
        fontSize: 11,
        letterSpacing: 2,
      ),
      prefixIcon: Icon(icon, color: const Color(0xFFC9A84C), size: 18),
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF333333), width: 1),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFC9A84C), width: 1),
      ),
      disabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF222222), width: 1),
      ),
      filled: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      body: CustomScrollView(
        slivers: [
          // App Bar
          SliverAppBar(
            backgroundColor: const Color(0xFF0A0A0A),
            pinned: true,
            elevation: 0,
            automaticallyImplyLeading: false,
            actions: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    _isEditing = !_isEditing;
                  });
                  if (!_isEditing) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'PROFILE UPDATED',
                          style: GoogleFonts.montserrat(
                            fontSize: 11,
                            color: Colors.black,
                            letterSpacing: 2,
                          ),
                        ),
                        backgroundColor: const Color(0xFFC9A84C),
                        behavior: SnackBarBehavior.floating,
                        shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.zero,
                        ),
                      ),
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 24),
                  child: Text(
                    _isEditing ? 'SAVE' : 'EDIT',
                    style: GoogleFonts.montserrat(
                      fontSize: 11,
                      color: const Color(0xFFC9A84C),
                      letterSpacing: 2,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
            bottom: PreferredSize(
              preferredSize: const Size.fromHeight(0.5),
              child: Container(
                height: 0.5,
                color: const Color(0xFFC9A84C).withOpacity(0.2),
              ),
            ),
            title: Text(
              'MY PROFILE',
              style: GoogleFonts.cormorantGaramond(
                fontSize: 22,
                fontWeight: FontWeight.w300,
                color: Colors.white,
                letterSpacing: 6,
              ),
            ),
            centerTitle: true,
          ),

          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // Profile header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  decoration: const BoxDecoration(
                    color: Color(0xFF111111),
                  ),
                  child: Column(
                    children: [
                      // Avatar
                      Stack(
                        children: [
                          Container(
                            width: 90,
                            height: 90,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFC9A84C),
                                width: 1,
                              ),
                              color: const Color(0xFF1A1A1A),
                            ),
                            child: const Icon(
                              Icons.person_outline,
                              color: Color(0xFFC9A84C),
                              size: 40,
                            ),
                          ),
                          if (_isEditing)
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                width: 28,
                                height: 28,
                                decoration: const BoxDecoration(
                                  color: Color(0xFFC9A84C),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt_outlined,
                                  color: Colors.black,
                                  size: 14,
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      Text(
                        _nameController.text.toUpperCase(),
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.w400,
                          letterSpacing: 3,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        'VELOUR MEMBER SINCE 2024',
                        style: GoogleFonts.montserrat(
                          fontSize: 9,
                          color: const Color(0xFFC9A84C),
                          letterSpacing: 3,
                        ),
                      ),

                      const SizedBox(height: 24),

                      // Stats row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _statItem('3', 'ORDERS'),
                          Container(
                            width: 0.5,
                            height: 30,
                            color: Colors.white12,
                          ),
                          _statItem('5', 'WISHLIST'),
                          Container(
                            width: 0.5,
                            height: 30,
                            color: Colors.white12,
                          ),
                          _statItem('\$1,177', 'SPENT'),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Personal info section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader('PERSONAL INFORMATION'),
                      const SizedBox(height: 24),

                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: const Color(0xFF111111),
                          border: Border.all(
                            color: const Color(0xFFC9A84C).withOpacity(0.15),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            TextField(
                              controller: _nameController,
                              enabled: _isEditing,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                              decoration: _goldInputDecoration(
                                  'FULL NAME', Icons.person_outline),
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: _emailController,
                              enabled: _isEditing,
                              keyboardType: TextInputType.emailAddress,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                              decoration: _goldInputDecoration(
                                  'EMAIL ADDRESS', Icons.email_outlined),
                            ),
                            const SizedBox(height: 20),
                            TextField(
                              controller: _phoneController,
                              enabled: _isEditing,
                              keyboardType: TextInputType.phone,
                              style: GoogleFonts.montserrat(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                              decoration: _goldInputDecoration(
                                  'PHONE NUMBER', Icons.phone_outlined),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Order history section
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader('ORDER HISTORY'),
                      const SizedBox(height: 24),

                      ..._orders.map((order) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: const Color(0xFF111111),
                            border: Border.all(
                              color:
                                  const Color(0xFFC9A84C).withOpacity(0.1),
                              width: 0.5,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    order['id'],
                                    style: GoogleFonts.montserrat(
                                      fontSize: 12,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    order['date'],
                                    style: GoogleFonts.montserrat(
                                      fontSize: 10,
                                      color: Colors.white38,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    order['amount'],
                                    style: GoogleFonts.cormorantGaramond(
                                      fontSize: 20,
                                      color: const Color(0xFFC9A84C),
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    order['status'],
                                    style: GoogleFonts.montserrat(
                                      fontSize: 9,
                                      color: order['statusColor'],
                                      letterSpacing: 2,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Menu items
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _sectionHeader('ACCOUNT'),
                      const SizedBox(height: 24),

                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF111111),
                          border: Border.all(
                            color:
                                const Color(0xFFC9A84C).withOpacity(0.15),
                            width: 0.5,
                          ),
                        ),
                        child: Column(
                          children: [
                            _menuItem(
                                Icons.favorite_border, 'WISHLIST', () {}),
                            _menuDivider(),
                            _menuItem(Icons.location_on_outlined,
                                'SAVED ADDRESSES', () {}),
                            _menuDivider(),
                            _menuItem(Icons.credit_card_outlined,
                                'PAYMENT METHODS', () {}),
                            _menuDivider(),
                            _menuItem(Icons.notifications_outlined,
                                'NOTIFICATIONS', () {}),
                            _menuDivider(),
                            _menuItem(
                                Icons.help_outline, 'HELP & SUPPORT', () {}),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Logout button
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: GestureDetector(
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (context) => Dialog(
                          backgroundColor: const Color(0xFF111111),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(0),
                            side: const BorderSide(
                              color: Color(0xFFC9A84C),
                              width: 0.5,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(32),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'LEAVING SO SOON?',
                                  style: GoogleFonts.cormorantGaramond(
                                    fontSize: 24,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w300,
                                    letterSpacing: 3,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Are you sure you want to sign out?',
                                  style: GoogleFonts.montserrat(
                                    fontSize: 11,
                                    color: Colors.white38,
                                    letterSpacing: 1,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () =>
                                            Navigator.pop(context),
                                        child: Container(
                                          height: 44,
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Colors.white24,
                                              width: 0.5,
                                            ),
                                          ),
                                          child: Center(
                                            child: Text(
                                              'STAY',
                                              style:
                                                  GoogleFonts.montserrat(
                                                fontSize: 11,
                                                color: Colors.white60,
                                                letterSpacing: 2,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator
                                              .pushNamedAndRemoveUntil(
                                            context,
                                            '/login',
                                            (route) => false,
                                          );
                                        },
                                        child: Container(
                                          height: 44,
                                          color: const Color(0xFFC9A84C),
                                          child: Center(
                                            child: Text(
                                              'SIGN OUT',
                                              style:
                                                  GoogleFonts.montserrat(
                                                fontSize: 11,
                                                fontWeight:
                                                    FontWeight.w600,
                                                color: Colors.black,
                                                letterSpacing: 2,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      height: 52,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: Colors.white12,
                          width: 0.5,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'SIGN OUT',
                          style: GoogleFonts.montserrat(
                            fontSize: 12,
                            color: Colors.white38,
                            letterSpacing: 4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 3),
    );
  }

  Widget _statItem(String value, String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.cormorantGaramond(
              fontSize: 22,
              color: const Color(0xFFC9A84C),
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: GoogleFonts.montserrat(
              fontSize: 9,
              color: Colors.white38,
              letterSpacing: 2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Row(
      children: [
        Container(
          width: 3,
          height: 14,
          color: const Color(0xFFC9A84C),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            color: Colors.white,
            letterSpacing: 3,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _menuItem(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFC9A84C), size: 18),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.montserrat(
                  fontSize: 11,
                  color: Colors.white60,
                  letterSpacing: 2,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white24,
              size: 12,
            ),
          ],
        ),
      ),
    );
  }

  Widget _menuDivider() {
    return Container(
      height: 0.5,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      color: Colors.white.withOpacity(0.05),
    );
  }
}