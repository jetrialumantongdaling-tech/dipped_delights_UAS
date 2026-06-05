import 'package:flutter/material.dart';
import 'package:my_first_app/app_theme.dart';

class VoucherScreen extends StatefulWidget {
  const VoucherScreen({super.key});

  @override
  State<VoucherScreen> createState() => _VoucherScreenState();
}

class _VoucherScreenState extends State<VoucherScreen> {
  bool _voucher1Claimed = false;
  bool _voucher2Claimed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkChocolate,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              _buildAvailableVouchers(),
              _buildHistorySection(),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // Header 
  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(10),
              border:
                  Border.all(color: const Color(0xFF5C3520), width: 0.5),
            ),
            child: const Icon(Icons.arrow_back_ios_new,
                size: 16, color: AppColors.creamWhite),
          ),
          const SizedBox(width: 14),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Voucher Saya',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.creamWhite,
                ),
              ),
              Text(
                'Promo spesial untuk pelanggan setia',
                style: TextStyle(fontSize: 12, color: AppColors.greyText),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Search Bar
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Container(
        height: 46,
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(23),
          border: Border.all(color: const Color(0xFF5C3520), width: 0.5),
        ),
        child: const Row(
          children: [
            SizedBox(width: 16),
            Icon(Icons.search, color: AppColors.greyText, size: 20),
            SizedBox(width: 10),
            Text(
              'Cari voucher...',
              style: TextStyle(color: AppColors.greyText, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  // Voucher Tersedia
  Widget _buildAvailableVouchers() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 14),
          child: Text(
            'Voucher Tersedia',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.creamWhite,
            ),
          ),
        ),

        // Voucher 1 — 30% Diskon
        _buildVoucherCard(
          badge: 'PROMO SPESIAL',
          discount: '30% DISKON',
          description: 'Minimal Belanja Rp100.000',
          validity: 'Berlaku hingga 31 Mei 2025',
          icon: Icons.card_giftcard,
          buttonText: 'Gunakan',
          isSecondary: false,
          isClaimed: _voucher1Claimed,
          onTap: () {
            setState(() => _voucher1Claimed = !_voucher1Claimed);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Voucher 30% DISKON digunakan!'),
                backgroundColor: AppColors.gold,
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),

        const SizedBox(height: 12),

        // Voucher 2 — Gratis Ongkir
        _buildVoucherCard(
          badge: 'MEMBER GOLD',
          discount: 'Gratis Ongkir',
          description: 'Maks. Rp30.000',
          validity: 'Berlaku hingga 30 Mei 2025',
          icon: Icons.local_shipping_outlined,
          buttonText: 'Klaim',
          isSecondary: true,
          isClaimed: _voucher2Claimed,
          onTap: () {
            setState(() => _voucher2Claimed = !_voucher2Claimed);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Voucher Gratis Ongkir diklaim!'),
                backgroundColor: AppColors.gold,
                duration: Duration(seconds: 2),
              ),
            );
          },
        ),
      ],
    );
  }

Widget _buildVoucherCard({
  required String badge,
  required String discount,
  required String description,
  required String validity,
  required IconData icon,
  required String buttonText,
  required bool isSecondary,
  required bool isClaimed,
  required VoidCallback onTap,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20),
    child: ClipPath(
      clipper: VoucherClipper(),
      child: Container(
        constraints: const BoxConstraints(
          minHeight: 150,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isSecondary
                ? [
                    const Color(0xFF4A2010),
                    const Color(0xFF3D1A08),
                  ]
                : [
                    const Color(0xFF5C2E0E),
                    const Color(0xFF3D1A08),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              // ===== SISI KIRI =====
              Expanded(
                flex: 3,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Badge
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color:
                              AppColors.gold.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: AppColors.gold.withValues(alpha: 0.5),
                            width: 0.5,
                          ),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            color: AppColors.gold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Judul Voucher
                      Text(
                        discount,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: AppColors.creamWhite,
                          height: 1.1,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.greyText,
                        ),
                      ),

                      Text(
                        validity,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.greyText,
                        ),
                      ),

                      const SizedBox(height: 6),

                      // Tombol
                      GestureDetector(
                        onTap: onTap,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isClaimed
                                ? AppColors.greyText
                                : AppColors.gold,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            isClaimed
                                ? 'Diklaim ✓'
                                : '$buttonText →',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: AppColors.darkChocolate,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // GARIS PEMISAH 
              Container(
                width: 1,
                margin:
                    const EdgeInsets.symmetric(vertical: 12),
                child: CustomPaint(
                  painter: DottedLinePainter(),
                ),
              ),

              //  SISI KANAN 
              SizedBox(
                width: 70,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icon,
                        color: AppColors.gold,
                        size: 30,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        isSecondary ? 'ONGKIR' : 'DISKON',
                        style: const TextStyle(
                          fontSize: 9,
                          color: AppColors.gold,
                          letterSpacing: 1,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
  //  Riwayat Voucher 
  Widget _buildHistorySection() {
    final history = [
      {
        'title': 'Diskon 20%',
        'date': 'Digunakan pada 15 Mei 2025',
        'icon': Icons.percent,
      },
      {
        'title': 'Gratis Ongkir',
        'date': 'Digunakan pada 10 Mei 2025',
        'icon': Icons.local_shipping_outlined,
      },
      {
        'title': 'Cashback Rp10.000',
        'date': 'Digunakan pada 5 Mei 2025',
        'icon': Icons.monetization_on_outlined,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 24, 20, 14),
          child: Text(
            'Riwayat Voucher',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppColors.creamWhite,
            ),
          ),
        ),
        ...history.map(
          (item) => Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.cardBg,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                  color: const Color(0xFF5C3520), width: 0.5),
            ),
            child: Row(
              children: [
                // Ikon
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.greyText.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item['icon'] as IconData,
                      color: AppColors.greyText, size: 20),
                ),
                const SizedBox(width: 12),

                // Info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['title'] as String,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.greyText,
                        ),
                      ),
                      Text(
                        item['date'] as String,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.greyText),
                      ),
                    ],
                  ),
                ),

                // Badge status
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1B4332).withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: AppColors.successGreen.withValues(alpha: 0.4),
                        width: 0.5),
                  ),
                  child: const Text(
                    'Digunakan',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.successGreen,
                      fontWeight: FontWeight.w600,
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
}

// CUSTOM PAINTERS & CLIPPERS (khusus Voucher)
class VoucherClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    const double notchRadius = 12.0;
    final path = Path();

    path.moveTo(0, 0);
    path.lineTo(size.width * 0.72 - notchRadius, 0);
    // Takik atas
    path.arcToPoint(
      Offset(size.width * 0.72 + notchRadius, 0),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.lineTo(size.width * 0.72 + notchRadius, size.height);
    // Takik bawah
    path.arcToPoint(
      Offset(size.width * 0.72 - notchRadius, size.height),
      radius: const Radius.circular(notchRadius),
      clockwise: false,
    );
    path.lineTo(0, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

/// Garis putus-putus vertikal sebagai pemisah kupon
class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const double dashHeight = 5.0;
    const double dashSpace = 4.0;
    double startY = 0;

    final paint = Paint()
      ..color = AppColors.greyText.withValues(alpha: 0.3)
      ..strokeWidth = 1;

    while (startY < size.height) {
      canvas.drawLine(
          Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}