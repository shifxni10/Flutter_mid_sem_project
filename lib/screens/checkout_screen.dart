import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _cityController = TextEditingController();
  final _zipController = TextEditingController();
  final _cardController = TextEditingController();
  String _selectedPayment = 'Credit Card';
  int _currentStep = 0;

  final List<String> _paymentMethods = [
    'Credit Card',
    'Debit Card',
    'PayPal',
    'Cash on Delivery',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _zipController.dispose();
    _cardController.dispose();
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
      filled: false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0A0A),
        elevation: 0,
        leading: GestureDetector(
          onTap: () => Navigator.pop(context),
          child: const Icon(
            Icons.arrow_back_ios,
            color: Color(0xFFC9A84C),
            size: 16,
          ),
        ),
        title: Text(
          'CHECKOUT',
          style: GoogleFonts.cormorantGaramond(
            fontSize: 22,
            fontWeight: FontWeight.w300,
            color: Colors.white,
            letterSpacing: 6,
          ),
        ),
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(
            height: 0.5,
            color: const Color(0xFFC9A84C).withOpacity(0.2),
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Step indicator
            Row(
              children: [
                _stepIndicator(1, 'DELIVERY', _currentStep >= 0),
                Expanded(
                  child: Container(
                    height: 0.5,
                    color: _currentStep >= 1
                        ? const Color(0xFFC9A84C)
                        : Colors.white12,
                  ),
                ),
                _stepIndicator(2, 'PAYMENT', _currentStep >= 1),
                Expanded(
                  child: Container(
                    height: 0.5,
                    color: _currentStep >= 2
                        ? const Color(0xFFC9A84C)
                        : Colors.white12,
                  ),
                ),
                _stepIndicator(3, 'REVIEW', _currentStep >= 2),
              ],
            ),

            const SizedBox(height: 40),

            // Section 1 — Delivery Details
            _sectionTitle('01', 'DELIVERY DETAILS'),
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
                    style: GoogleFonts.montserrat(
                        color: Colors.white, fontSize: 13),
                    decoration: _goldInputDecoration(
                        'FULL NAME', Icons.person_outline),
                    onChanged: (_) =>
                        setState(() => _currentStep = 0),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.montserrat(
                        color: Colors.white, fontSize: 13),
                    decoration: _goldInputDecoration(
                        'EMAIL ADDRESS', Icons.email_outlined),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    style: GoogleFonts.montserrat(
                        color: Colors.white, fontSize: 13),
                    decoration: _goldInputDecoration(
                        'PHONE NUMBER', Icons.phone_outlined),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: _addressController,
                    style: GoogleFonts.montserrat(
                        color: Colors.white, fontSize: 13),
                    decoration: _goldInputDecoration(
                        'DELIVERY ADDRESS', Icons.location_on_outlined),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _cityController,
                          style: GoogleFonts.montserrat(
                              color: Colors.white, fontSize: 13),
                          decoration: _goldInputDecoration(
                              'CITY', Icons.location_city_outlined),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: TextField(
                          controller: _zipController,
                          keyboardType: TextInputType.number,
                          style: GoogleFonts.montserrat(
                              color: Colors.white, fontSize: 13),
                          decoration: _goldInputDecoration(
                              'ZIP CODE', Icons.pin_outlined),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Section 2 — Payment
            _sectionTitle('02', 'PAYMENT METHOD'),
            const SizedBox(height: 24),

            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF111111),
                border: Border.all(
                  color: const Color(0xFFC9A84C).withOpacity(0.15),
                  width: 0.5,
                ),
              ),
              child: Column(
                children: _paymentMethods.map((method) {
                  final isSelected = _selectedPayment == method;
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedPayment = method;
                        _currentStep = 1;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFC9A84C).withOpacity(0.05)
                            : Colors.transparent,
                        border: Border(
                          bottom: BorderSide(
                            color: Colors.white.withOpacity(0.05),
                            width: 0.5,
                          ),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFFC9A84C)
                                    : Colors.white24,
                                width: 1,
                              ),
                            ),
                            child: isSelected
                                ? Center(
                                    child: Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Color(0xFFC9A84C),
                                      ),
                                    ),
                                  )
                                : null,
                          ),
                          const SizedBox(width: 16),
                          Text(
                            method.toUpperCase(),
                            style: GoogleFonts.montserrat(
                              fontSize: 11,
                              color: isSelected
                                  ? const Color(0xFFC9A84C)
                                  : Colors.white60,
                              letterSpacing: 2,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),

            const SizedBox(height: 32),

            // Section 3 — Order Summary
            _sectionTitle('03', 'ORDER SUMMARY'),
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
                  _orderRow('SUBTOTAL', '\$279'),
                  const SizedBox(height: 12),
                  _orderRow('SHIPPING', 'COMPLIMENTARY',
                      valueColor: const Color(0xFFC9A84C)),
                  const SizedBox(height: 12),
                  _orderRow('TAXES', '\$22'),
                  const SizedBox(height: 20),
                  Container(height: 0.5, color: Colors.white12),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'TOTAL',
                        style: GoogleFonts.montserrat(
                          fontSize: 13,
                          color: Colors.white,
                          letterSpacing: 3,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Text(
                        '\$301',
                        style: GoogleFonts.cormorantGaramond(
                          fontSize: 32,
                          color: const Color(0xFFC9A84C),
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Place order button
            GestureDetector(
              onTap: () {
                setState(() => _currentStep = 2);
                _showOrderConfirmation(context);
              },
              child: Container(
                width: double.infinity,
                height: 56,
                color: const Color(0xFFC9A84C),
                child: Center(
                  child: Text(
                    'PLACE ORDER',
                    style: GoogleFonts.montserrat(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                      letterSpacing: 4,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Security note
            Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.lock_outline,
                    color: Colors.white24,
                    size: 12,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'SECURED BY SSL ENCRYPTION',
                    style: GoogleFonts.montserrat(
                      fontSize: 9,
                      color: Colors.white24,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _stepIndicator(int step, String label, bool isActive) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFFC9A84C)
                : Colors.transparent,
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive
                  ? const Color(0xFFC9A84C)
                  : Colors.white24,
              width: 0.5,
            ),
          ),
          child: Center(
            child: Text(
              '$step',
              style: GoogleFonts.montserrat(
                fontSize: 11,
                color: isActive ? Colors.black : Colors.white38,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.montserrat(
            fontSize: 8,
            color: isActive
                ? const Color(0xFFC9A84C)
                : Colors.white24,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _sectionTitle(String number, String title) {
    return Row(
      children: [
        Text(
          number,
          style: GoogleFonts.cormorantGaramond(
            fontSize: 36,
            color: const Color(0xFFC9A84C).withOpacity(0.3),
            fontWeight: FontWeight.w300,
          ),
        ),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: GoogleFonts.montserrat(
                fontSize: 12,
                color: Colors.white,
                letterSpacing: 3,
                fontWeight: FontWeight.w600,
              ),
            ),
            Container(
              width: 24,
              height: 0.5,
              color: const Color(0xFFC9A84C),
            ),
          ],
        ),
      ],
    );
  }

  Widget _orderRow(String label, String value, {Color? valueColor}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            color: Colors.white38,
            letterSpacing: 2,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.montserrat(
            fontSize: 11,
            color: valueColor ?? Colors.white60,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  void _showOrderConfirmation(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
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
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xFFC9A84C),
                    width: 0.5,
                  ),
                ),
                child: const Icon(
                  Icons.check,
                  color: Color(0xFFC9A84C),
                  size: 28,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'ORDER PLACED',
                style: GoogleFonts.cormorantGaramond(
                  fontSize: 28,
                  color: Colors.white,
                  fontWeight: FontWeight.w300,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Thank you for your purchase.\nYour order is being prepared.',
                textAlign: TextAlign.center,
                style: GoogleFonts.montserrat(
                  fontSize: 11,
                  color: Colors.white38,
                  letterSpacing: 1,
                  height: 1.8,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                width: 40,
                height: 0.5,
                color: const Color(0xFFC9A84C),
              ),
              const SizedBox(height: 32),
              GestureDetector(
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    '/home',
                    (route) => false,
                  );
                },
                child: Container(
                  width: double.infinity,
                  height: 48,
                  color: const Color(0xFFC9A84C),
                  child: Center(
                    child: Text(
                      'RETURN TO HOME',
                      style: GoogleFonts.montserrat(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                        letterSpacing: 3,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}