  import 'dart:ui';
  import 'package:flutter/material.dart';
  import 'package:utsman/pages/Artikel.dart';
  import 'pages/TentangKami.dart';
  import 'pages/LayananKami.dart';
  import 'pages/hubungi_page.dart';

  void main() {
    runApp(const MercuApp());
  }

  class MercuApp extends StatelessWidget {
    const MercuApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'MERCU BUANA',
        debugShowCheckedModeBanner: false,
        home: const HomePage(),
      );
    }
  }

  class HomePage extends StatefulWidget {
    const HomePage({super.key});

    @override
    State<HomePage> createState() => _HomePageState();
  }

  class _HomePageState extends State<HomePage>
      with SingleTickerProviderStateMixin {
    bool _menuVisible = false;
    late AnimationController _controller;
    late Animation<Offset> _slideAnimation;

    @override
    void initState() {
      super.initState();
      _controller = AnimationController(
        vsync: this,
        duration: const Duration(milliseconds: 300),
      );
      _slideAnimation = Tween<Offset>(
        begin: const Offset(0, -1),
        end: Offset.zero,
      ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    }

    void _toggleMenu() {
      if (_menuVisible) {
        _controller.reverse().then((_) {
          setState(() => _menuVisible = false);
        });
      } else {
        setState(() => _menuVisible = true);
        _controller.forward();
      }
    }

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        extendBodyBehindAppBar: false,
        backgroundColor: const Color(0xFFF5F5F5),
        appBar: _menuVisible
        ?null
        :AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Row(
            children: [
              Image.asset(
                'assets/images/inaklug.png',
                height: 45,
                width: 45,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 12),
              const Text(
                'INAKLUG',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: Icon(_menuVisible ? Icons.close : Icons.menu),
              onPressed: _toggleMenu,
              color: Colors.white,
            ),
          ],
          flexibleSpace: ClipRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF3B6FE8),
                      Color.fromARGB(255, 50, 80, 150),
                      Color(0xAA3C00A0),
                      Color(0xAA6D00FF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ),
            ),
          ),
        ),

        // 🧱 BODY
        body: Stack(
          children: [
            // Konten utama
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Image.asset(
                    'assets/images/picgedung.png',
                    fit: BoxFit.cover,
                    height: 250,
                  ),
                  const SizedBox(height: 50),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          'Tentang Kami',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        const Text(
                          'Selamat datang di Universitas Mercu Buana, tempat di mana kami mempersiapkan generasi muda '
                          'untuk menghadapi tantangan dan peluang di era digital. Tempat di mana inovasi, keunggulan '
                          'akademik, dan pengembangan karakter menjadi fondasi utama dalam menciptakan generasi '
                          'pemimpin masa depan.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, height: 1.5),
                        ),
                        const SizedBox(height: 60),

                        // 📚 Layanan Kami
                        Container(
                          margin: const EdgeInsets.symmetric(vertical: 20),
                          child: Column(
                            children: [
                              const Text(
                                'Layanan Kami',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 25),

                              // --- Kartu 1 ---
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Image.asset(
                                      'assets/images/bachelor.png',
                                      fit: BoxFit.fill,
                                      height: 400,
                                      width: 400,
                                    ),
                                    Container(
                                      height: 400,
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color.fromARGB(180, 60, 0, 160),
                                            Colors.transparent,
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 20,
                                      bottom: 20,
                                      child: Text(
                                        'Studi S1 Bachelor',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 45),

                              // --- Kartu 2 ---
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Image.asset(
                                      'assets/images/master.png',
                                      fit: BoxFit.fill,
                                      height: 400,
                                      width: 400,
                                    ),
                                    Container(
                                      height: 400,
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color.fromARGB(180, 60, 0, 160),
                                            Colors.transparent,
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 20,
                                      bottom: 20,
                                      child: Text(
                                        'Studi S2 Master',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 45),

                              // --- Kartu 3 ---
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Image.asset(
                                      'assets/images/nurse2.jpg',
                                      fit: BoxFit.fill,
                                      height: 400,
                                      width: 400,
                                    ),
                                    Container(
                                      height: 400,
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color.fromARGB(180, 60, 0, 160),
                                            Colors.transparent,
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 20,
                                      bottom: 20,
                                      child: Text(
                                        'Perawat / Caregiver',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 45),

                              // --- Kartu 4 ---
                              ClipRRect(
                                borderRadius: BorderRadius.circular(15),
                                child: Stack(
                                  alignment: Alignment.centerLeft,
                                  children: [
                                    Image.asset(
                                      'assets/images/kursus.png',
                                      fit: BoxFit.fill,
                                      height: 400,
                                      width: 400,
                                    ),
                                    Container(
                                      height: 400,
                                      decoration: const BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Color.fromARGB(180, 60, 0, 160),
                                            Colors.transparent,
                                          ],
                                          begin: Alignment.centerLeft,
                                          end: Alignment.centerRight,
                                        ),
                                      ),
                                    ),
                                    const Positioned(
                                      left: 20,
                                      bottom: 20,
                                      child: Text(
                                        'Kursus Bahasa Asing',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 15),
                            ],
                          ),
                        ),

                        // 🎨 Kartu Konseling (gradient baru)
                        Container(
                          width: 200,
                          height: 300,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF4B0082),
                                Color(0xFF6A0DAD),
                                Color(0xFF3B6FE8),
                                Color(0xFF6BCBFF),
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'GRATIS\nKONSELING\nSTUDI DI LUAR\nNEGERI',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const Text(
                                'Konsultasi seputar\nKuliah/bekerja di luar negeri',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 14,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 30),
                              OutlinedButton.icon(
                                onPressed: () {},
                                icon: const Icon(
                                  Icons.arrow_drop_down,
                                  color: Colors.white,
                                ),
                                label: const Text(
                                  'Mulai Konsultasi',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: OutlinedButton.styleFrom(
                                  side: const BorderSide(color: Colors.white),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 10,
                                    horizontal: 20,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 60),

                        const Text(
                          'ARTIKEL TERBARU',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),

                        SizedBox(height: 35),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/artikel1.jpg',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double
                                .infinity,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ),
                        const Text(
                          'Belajar Bahasa Jerman Melalui Goethe Institute',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 35),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/artikel2.jpg',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double
                                .infinity,
                          ),
                        ),
                        const SizedBox(
                          height: 5,
                        ), 
                        const Text(
                          'Jerman targetkan pariwisata pada tahun 2022 meningkat pada kuartal 1',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 35),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/artikel3.jpg',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Jerman targetkan pariwisata pada tahun 2022 meningkat pada kuartal 1',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 35),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: Image.asset(
                            'assets/images/artikel4.jpg',
                            fit: BoxFit.cover,
                            height: 200,
                            width: double.infinity,
                          ),
                        ),
                        const SizedBox(height: 5),
                        const Text(
                          'Jerman targetkan pariwisata pada tahun 2022 meningkat pada kuartal 1',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 40),
                        OutlinedButton(
                          onPressed: () {},
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 40,
                              vertical: 14,
                            ),
                            side: const BorderSide(color: Colors.grey),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'ARTIKEL LAINNYA',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),

                        SizedBox(height: 40),
                        Container(
                          margin: const EdgeInsets.only(top: 10),
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Center(
                                child: Text(
                                  'Hubungi Kami',
                                  style: TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF3C00A0),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Kantor Pusat',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'MULA BY GALERIA JAKARTA CILANDAK TOWN SQUARE, LT.BASEMENT ',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: Colors.black87,
                                  height: 1.5,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 5),
                              const Text(
                                'Telepon: 085286754052',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 5),

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),

                        // 🦶 Footer
                        Container(
                          width: double.infinity,
                          decoration: const BoxDecoration(
                            color: Color(0xFF3C00A0),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(20),
                              topRight: Radius.circular(20),
                            ),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: const Text(
                            'Copyright 2022 - Inaklug Indonesia Hak Cipta dilindungi Undang-Undang',
                            style: TextStyle(color: Colors.white, fontSize: 12),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            if (_menuVisible)
            FadeTransition(
              opacity: _controller,
              child: Container(
                color: Colors.black.withOpacity(0.7),
                child: Align(
                  alignment: Alignment.topCenter,
                  child: SlideTransition(
                    position: _slideAnimation,
                    child: Container(
                      height: MediaQuery.of(context).size.height * 0.426,
                      width: double.infinity,
                      color: Colors.white,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 40,
                              left: 25,
                              right: 25,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 25,
                                      backgroundImage: AssetImage(
                                        'assets/images/inaklug.png',
                                      ),
                                    ),
                                    SizedBox(width: 15),
                                    Text(
                                      'INAKLUG',
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 22,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 15),
                                Padding(
                                  padding: const EdgeInsets.only(left: 120),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      _buildMenuItem('HOME'),
                                      _buildMenuItem('TENTANG KAMI'),
                                      _buildMenuItem('LAYANAN KAMI'),
                                      _buildMenuItem('ARTIKEL'),
                                      _buildMenuItem('HUBUNGI KAMI'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            top: 40,
                            right: 20,
                            child: IconButton(
                              icon: const Icon(Icons.close, size: 30),
                              onPressed: _toggleMenu,
                            ),
                          ),
                        ],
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

    Widget _buildMenuItem(String title) {
      return GestureDetector(
        onTap: () {
          _toggleMenu();
          Widget page;
          switch (title) {
            case 'HOME':
              page = const HomePage();
              break;
            case 'TENTANG KAMI':
              page = const TentangKamiPage();
              break;
            case 'LAYANAN KAMI':
              page = const LayananKamiPage();
              break;
            case 'ARTIKEL':
              page = const ArtikelPage();
              break;
            case 'HUBUNGI KAMI':
              page = const HubungiPage();
              break;
            default:
              return;
          }
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
        ),
      );
    }

    @override
    void dispose() {
      _controller.dispose();
      super.dispose();
    }
  }
