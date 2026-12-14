import 'package:flutter/material.dart';

class TujuanPage extends StatelessWidget {
  const TujuanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF94A29),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Ini Halaman Tujuan',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Halaman ini ditaruh di atas Halaman Home. Navigator menyimpan '
                'halaman sebagai tumpukan, jadi Halaman Home masih ada di bawahnya.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 36),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4F8FB),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Image.asset(
                  'assets/icon/island.png',
                  width: 160,
                  height: 160,
                ),
              ),
              const SizedBox(height: 36),
              Text(
                'Tombol di bawah memanggil Navigator.pop(). Halaman ini dikeluarkan '
                'dari tumpukan sehingga Halaman Home tampil kembali.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0081C9),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.arrow_back_ios, size: 14),
                    SizedBox(width: 6),
                    Text('Kembali ke home'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
