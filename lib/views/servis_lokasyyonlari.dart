import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:firebase_app/widgets/container_widget.dart'; // CustomContainer burada tanımlı

class ServisLokasyonlari extends StatefulWidget {
  const ServisLokasyonlari({super.key});

  @override
  State<ServisLokasyonlari> createState() => _ServisLokasyonlariState();
}

class _ServisLokasyonlariState extends State<ServisLokasyonlari> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Arka plan resmi
          Positioned.fill(
            child: Image.asset("assets/images/fons.jpg", fit: BoxFit.cover),
          ),

          // İçerik
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Column(
                children: [
                  // Başlık
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Servis Lokasyonları',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          shadows: [Shadow(blurRadius: 4, color: Colors.black)],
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
                            title: 'Peugeout Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/ZPhMZF2WqsT4pFiH7",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Skoda Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/z4Y7n6UXimAfn9SMA",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Renault Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/349j16jrmn2e7W6M7",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Fiat Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/snRANbvD2Ebo8WAv8",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'VW Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/VdNHmchSs9ZJQj1f7",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Opel Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/XT7DQTWGYe6WB9Fm8",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Ford Servis Noktası',
                            icon: Icons.location_on,
                            onTap: () async {
                              final url = Uri.parse(
                                "https://maps.app.goo.gl/LbhB8QSnycKE7SoVA",
                              );
                              if (await canLaunchUrl(url)) {
                                await launchUrl(
                                  url,
                                  mode: LaunchMode.externalApplication,
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Harita açılamadı"),
                                  ),
                                );
                              }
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
