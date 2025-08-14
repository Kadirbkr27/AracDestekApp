import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_app/widgets/container_widget.dart';

class AcilCagriNumaralari extends StatefulWidget {
  const AcilCagriNumaralari({super.key});

  @override
  State<AcilCagriNumaralari> createState() => _AcilCagriNumaralariState();
}

class _AcilCagriNumaralariState extends State<AcilCagriNumaralari> {
  Future<void> _makeDirectCall(String number) async {
    var status = await Permission.phone.status;
    if (!status.isGranted) {
      status = await Permission.phone.request();
    }
    if (status.isGranted) {
      bool? res = await FlutterPhoneDirectCaller.callNumber(number);
      if (res == null || !res) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Arama başlatılamadı')));
      }
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Arama izni verilmedi')));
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
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Acil Çağrı Numaraları',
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
                            title: 'Yakınımı Ara',
                            icon: Icons.location_searching,
                            onTap: () => _makeDirectCall('05306309976'),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: '112 Ambulans',
                            icon: Icons.local_hospital,
                            onTap: () => _makeDirectCall('112'),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: '110 Yangın',
                            icon: Icons.fire_extinguisher,
                            onTap: () => _makeDirectCall('110'),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: '155 Polis',
                            icon: Icons.local_police,
                            onTap: () => _makeDirectCall('155'),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: '177 Orman Yangını',
                            icon: Icons.forest,
                            onTap: () => _makeDirectCall('177'),
                          ),
                          const SizedBox(height: 20),
                          CustomContainer(
                            title: '122 AFAD',
                            icon: Icons.warning_amber_rounded,
                            onTap: () => _makeDirectCall('122'),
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
