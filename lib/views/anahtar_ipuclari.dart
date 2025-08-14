import 'package:flutter/material.dart';
import 'package:firebase_app/widgets/container_widget.dart'; // CustomContainer burada tanımlı

class Anahtaripuclari extends StatefulWidget {
  const Anahtaripuclari({super.key});

  @override
  State<Anahtaripuclari> createState() => _AnahtaripuclariState();
}

class _AnahtaripuclariState extends State<Anahtaripuclari> {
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
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Anahtar İpuçları',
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
                            title: 'Yedek Anahtar Edinin',
                            icon: Icons.key,
                            onTap: () {},
                            description:
                                'Her zaman bir yedek anahtarınız olsun. Anahtar kaybı durumunda büyük zaman ve maliyet kaybını önler.',
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Anahtar Pili Kontrolü',
                            icon: Icons.battery_alert,
                            onTap: () {},
                            description:
                                'Uzaktan kumandalı anahtarlar zamanla pil zayıflaması yaşar. Düğmeler geç tepki veriyorsa pili değiştirin.',
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Anahtarı Nemden Koruyun',
                            icon: Icons.water_damage,
                            onTap: () {},
                            description:
                                'Anahtarınızı su ve nemden uzak tutun. Elektronik devreye zarar verebilir.',
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Kontak Sorunları',
                            icon: Icons.warning,
                            onTap: () {},
                            description:
                                'Anahtar kontağa tam oturmuyorsa ya da zor dönüyorsa, diş yapısı bozulmuş olabilir. Servise danışın.',
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Immobilizer Uyarısı',
                            icon: Icons.lock,
                            onTap: () {},
                            description:
                                'Bazı araçlarda immobilizer sistemi varsa, anahtar tanınmazsa araç çalışmaz. Orijinal anahtar kullanın.',
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: 'Uzaktan Kumanda Menzili',
                            icon: Icons.bluetooth_connected,
                            onTap: () {},
                            description:
                                'Uzaktan kumanda belirli bir mesafede çalışır. Menzil düşerse pilin azaldığına işaret edebilir.',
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
