import 'package:flutter/material.dart';
import '../service/arac_servisi.dart';
import 'araclarim_detay.dart';

class Araclarim extends StatefulWidget {
  const Araclarim({super.key});

  @override
  State<Araclarim> createState() => _AraclarimState();
}

class _AraclarimState extends State<Araclarim> {
  final TextEditingController markaController = TextEditingController();
  final TextEditingController modelController = TextEditingController();
  final TextEditingController yilController = TextEditingController();

  bool yukleniyor = false;

  void araciGetir() async {
    setState(() {
      yukleniyor = true;
    });

    final marka = markaController.text.trim();
    final model = modelController.text.trim();
    final yil = yilController.text.trim();

    try {
      final sonuc = await AracServisi.getirAracBilgisi(marka, model, yil);

      setState(() {
        yukleniyor = false;
      });

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (_) => AraclarimDetay(
                aracResmiUrl: sonuc['resim'],
                teknikDetay: sonuc['detay'],
              ),
        ),
      );
    } catch (e) {
      setState(() {
        yukleniyor = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Hata: ${e.toString()}')));
    }
  }

  Widget _buildInputCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.white.withOpacity(0.9),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: markaController,
              decoration: const InputDecoration(
                labelText: 'Marka',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: modelController,
              decoration: const InputDecoration(
                labelText: 'Model',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: yilController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Yıl',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: yukleniyor ? null : araciGetir,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 149, 179, 233),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child:
                  yukleniyor
                      ? const SizedBox(
                        height: 16,
                        width: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                      : const Text(
                        'Tamam',
                        style: TextStyle(color: Colors.white),
                      ),
            ),
          ],
        ),
      ),
    );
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
                    'Araçlarım',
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
                      child: Column(children: [_buildInputCard()]),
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
