import 'package:flutter/material.dart';
import 'package:my_first_app/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static final List<Map<String, dynamic>> _menuItems = [
    {'icon': Icons.edit_outlined,          'label': 'Edit Profil'},
    {'icon': Icons.receipt_long_outlined,  'label': 'Riwayat Pesanan'},
    {'icon': Icons.local_offer_outlined,   'label': 'Voucher Saya'},
    {'icon': Icons.location_on_outlined,   'label': 'Alamat Pengiriman'},
    {'icon': Icons.payment_outlined,       'label': 'Metode Pembayaran'},
    {'icon': Icons.notifications_outlined, 'label': 'Notifikasi'},
    {'icon': Icons.settings_outlined,      'label': 'Pengaturan'},
    {'icon': Icons.help_outline,           'label': 'Bantuan'},
    {'icon': Icons.info_outline,           'label': 'Tentang Aplikasi'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkChocolate,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildProfileHeader(context),
              _buildAccountSummary(),
              const SizedBox(height: 20),
              ..._menuItems.map(
                (item) => _buildMenuTile(
                  context,
                  item['label'] as String,
                  item['icon'] as IconData,
                ),
              ),
              const SizedBox(height: 16),
              _buildLogoutButton(context),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Header Profil
  Widget _buildProfileHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 28), // Padding atas ditambah sedikit agar posisi pas
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4A2010), AppColors.darkChocolate],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Hanya menyisakan Logo Bulat Utama di tengah
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.gold, width: 3),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.gold.withValues(alpha: 0.3),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/logo.png',
                    width: 100, // Ukuran sedikit diperbesar (dari 92 ke 100) agar lebih proporsional
                    height: 100,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 100,
                      height: 100,
                      color: Colors.transparent, 
                      child: const Icon(
                        Icons.person,
                        color: AppColors.gold,
                        size: 56,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.darkChocolate,
                      width: 2,
                    ),
                  ),
                  child: const Icon(
                    Icons.camera_alt,
                    size: 14,
                    color: AppColors.darkChocolate,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Dipped User',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.creamWhite,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'user@gmail.com',
            style: TextStyle(fontSize: 13, color: AppColors.greyText),
          ),
        ],
      ),
    );
  }
  // Ringkasan Akun (3 kolom) ─────────────────────────────
  Widget _buildAccountSummary() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF5C2E0E), Color(0xFF3D1A08)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
              color: AppColors.gold.withValues(alpha: 0.2), width: 0.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _statItem('12', 'Total', 'Pesanan'),
            Container(
              width: 0.5,
              height: 40,
              color: AppColors.greyText.withValues(alpha: 0.3),
            ),
            _statItem('5', 'Tersedia', 'Voucher'),
            Container(
              width: 0.5,
              height: 40,
              color: AppColors.greyText.withValues(alpha: 0.3),
            ),
            _statItem('230', 'Poin', 'Poin'),
          ],
        ),
      ),
    );
  }

  Widget _statItem(String value, String sub, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.gold,
          ),
        ),
        Text(sub,
            style:
                const TextStyle(fontSize: 10, color: AppColors.greyText)),
        Text(
          label,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: AppColors.creamWhite,
          ),
        ),
      ],
    );
  }

  // Menu Tile 
  Widget _buildMenuTile(BuildContext context, String label, IconData icon) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Membuka $label...'),
            backgroundColor: AppColors.cardBg,
            duration: const Duration(milliseconds: 800),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFF5C3520), width: 0.5),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.gold.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: AppColors.gold, size: 18),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: AppColors.creamWhite,
                ),
              ),
            ),
            const Icon(Icons.chevron_right,
                color: AppColors.greyText, size: 20),
          ],
        ),
      ),
    );
  }

  // Tombol Logout
  Widget _buildLogoutButton(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GestureDetector(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: AppColors.cardBg,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: const Text('Logout',
                  style: TextStyle(color: AppColors.creamWhite)),
              content: const Text(
                'Apakah Anda yakin ingin keluar?',
                style: TextStyle(color: AppColors.greyText),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Batal',
                      style: TextStyle(color: AppColors.greyText)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text('Logout',
                      style: TextStyle(color: Colors.red[400])),
                ),
              ],
            ),
          );
        },
        child: Container(
          height: 52,
          decoration: BoxDecoration(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
                color: Colors.red.withValues(alpha: 0.5), width: 1.5),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.logout_rounded, color: Colors.red[400], size: 20),
              const SizedBox(width: 8),
              Text(
                'Logout',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                  color: Colors.red[400],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}