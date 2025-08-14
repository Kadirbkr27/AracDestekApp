import 'package:firebase_app/service/auth.dart';
import 'package:firebase_app/views/acilcagri_numaralari.dart';
import 'package:firebase_app/views/anahtar_ipuclari.dart';
import 'package:firebase_app/views/araclarim.dart';
import 'package:firebase_app/views/login_view.dart';
import 'package:firebase_app/views/servis_lokasyyonlari.dart';
import 'package:firebase_app/views/yak%C4%B1t_noktalari2.dart';
import 'package:flutter/material.dart';
import 'package:firebase_app/widgets/container_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/images/fons.jpg", fit: BoxFit.cover),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Ana Sayfa',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () async {
                          await Auth().signOut();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const LoginPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.logout, color: Colors.white),
                        label: const Text(
                          'Çıkış Yap',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CustomContainer(
                            title: 'Araçlarım',
                            icon: Icons.directions_car,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Araclarim(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Servis Lokasyonları',
                            icon: Icons.location_on,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ServisLokasyonlari(),
                                ),
                              );
                            },
                          ),

                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Anahtar İpuçları',
                            icon: Icons.lightbulb,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => Anahtaripuclari(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Acil Çağrı Numaraları',
                            icon: Icons.phone,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => AcilCagriNumaralari(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Yakıt Noktaları',
                            icon: Icons.local_gas_station,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => YakitNoktalari2(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
