import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:utsman/pages/Artikel.dart';
import '../main.dart';
import 'LayananKami.dart';
import 'hubungi_page.dart';


class TentangKamiPage extends StatefulWidget {
  const TentangKamiPage({super.key});

  @override
  State<TentangKamiPage> createState() => _TentangKamiPageState();
}

class _TentangKamiPageState extends State<TentangKamiPage>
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
          ? null
          : AppBar(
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
                ClipRRect(
                  borderRadius: BorderRadius.circular(0),
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Image.asset(
                        'assets/images/dresden2.jpg',
                        fit: BoxFit.cover,
                        height: 250,
                        width: double.infinity,
                      ),
                      Container(
                        height: 250,
                      ),
                      const Positioned(
                        left: 20,
                        bottom: 20,
                        child: Text(
                          'Tentang Kami',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            height: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 60),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PROFILE',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Didirikan pada tahun 2018, ini membuktikan bahwa INAKLUG merupakan '
                        'konsultan pendidikan internasional yang berpengalaman, terbesar, '
                        'terpercaya, dan juga memiliki jam terbang tinggi untuk melayani para '
                        'anak-anak muda Indonesia untuk menuntut ilmu di berbagai negara maju dunia.',
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 60),

                      ClipRRect(
                        child: Image.asset(
                          'assets/images/visi.png',
                          fit: BoxFit.cover,
                          height: 200,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 35),
                      const Text(
                        'VISI',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Membangun sumber daya Indonesia yang mempunyai daya saing tinggi, '
                        'tangguh secara internasional untuk menghadapi persaingan di era globalisasi '
                        'serta membangun karakter pemimpin Indonesia masa depan yang tangguh, '
                        'mandiri, dan profesional.',
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 35),

                      ClipRRect(
                        child: Image.asset(
                          'assets/images/misi.png',
                          fit: BoxFit.cover,
                          height: 200,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 35),
                      const Text(
                        'MISI',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.start,
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Membangun Sumber Daya Indonesia yang mempunyai daya saing tinggi, '
                        'tangguh secara internasional untuk menghadapi persaingan di era globalisasi '
                        'serta membangun karakter pemimpin Indonesia masa depan yang tangguh, '
                        'mandiri, dan profesional.',
                        textAlign: TextAlign.left,
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),

                      const SizedBox(height: 55),

                      Center(
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LayananKamiPage(),
                              ),
                            );
                          },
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
                            'Layanan Kami',
                            style: TextStyle(color: Colors.black, fontSize: 15),
                          ),
                        ),
                      ),

                      const SizedBox(height: 55),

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
