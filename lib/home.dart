import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0081C9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Text(
                  'Ini Halaman Home',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Sebuah aplikasi biasanya terdiri atas beberapa halaman. '
                'Misalnya halaman daftar produk, lalu halaman detail yang terbuka '
                'saat salah satu produk ditekan.',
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
                  'assets/icon/house.png',
                  width: 160,
                  height: 160,
                ),
              ),
              const SizedBox(height: 36),
              Text(
                'Kedua halaman didaftarkan sebagai route di main.dart. '
                'Tombol di bawah memanggil Navigator.pushNamed() untuk membuka '
                'Halaman Tujuan di atas halaman ini.',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFF94A29),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => Navigator.pushNamed(context, '/tujuan'),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Ke halaman tujuan'),
                    SizedBox(width: 6),
                    Icon(Icons.arrow_forward_ios, size: 14),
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
