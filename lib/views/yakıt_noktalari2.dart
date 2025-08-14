import 'package:flutter/material.dart';
import 'package:firebase_app/widgets/container_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class YakitNoktalari2 extends StatefulWidget {
  const YakitNoktalari2({super.key});

  @override
  State<YakitNoktalari2> createState() => _YakitNoktalari2State();
}

class _YakitNoktalari2State extends State<YakitNoktalari2> {
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('URL açılamadı')));
    }
  }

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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Yakıt Noktaları',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      shadows: [Shadow(blurRadius: 4, color: Colors.black)],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          CustomContainer(
                            title: 'Benzin / Dizel Noktaları',
                            icon: Icons.local_gas_station,
                            onTap:
                                () => _launchURL(
                                  "https://maps.app.goo.gl/cw21dwHz2HEdFnTe6",
                                ),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Elektrik Şarj Noktaları',
                            icon: Icons.electric_car,
                            onTap:
                                () => _launchURL(
                                  "https://maps.app.goo.gl/D95FDZCY6JQ1wj4VA",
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
        ],
      ),
    );
  }
}
