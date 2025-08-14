import 'package:flutter/material.dart';

// Anahtarları Türkçeye çeviren sözlük
final Map<String, String> ceviriMap = {
  'make': 'Marka',
  'model': 'Model',
  'year': 'Yıl',
  'horsepower': 'Beygir Gücü',
  'fuel_type': 'Yakıt Türü',
  'engine_cylinders': 'Motor Silindir Sayısı',
  'engine_size': 'Motor Hacmi',
  'transmission': 'Şanzıman',
  'class': 'Sınıfı',
  'cylinders': 'Silindir',
  'displacement': 'Motor Hacmi',
  'drive': 'Çekiş Türü',
};

String cevir(String key) {
  return ceviriMap[key] ?? key;
}

class AraclarimDetay extends StatelessWidget {
  final String aracResmiUrl;
  final Map<String, dynamic> teknikDetay;

  const AraclarimDetay({
    super.key,
    required this.aracResmiUrl,
    required this.teknikDetay,
  });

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
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back, color: Colors.white),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Araç Detayları',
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

                  ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: Image.network(
                      aracResmiUrl,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return const Center(child: CircularProgressIndicator());
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          height: 200,
                          color: Colors.grey[300],
                          child: const Center(
                            child: Icon(
                              Icons.broken_image,
                              size: 60,
                              color: Colors.grey,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 24),

                  Expanded(
                    child: Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      color: Colors.white.withOpacity(0.95),
                      elevation: 6,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: ListView.separated(
                          itemCount: teknikDetay.length,
                          separatorBuilder:
                              (context, index) =>
                                  const Divider(color: Colors.grey, height: 1),
                          itemBuilder: (context, index) {
                            final key = teknikDetay.keys.elementAt(index);
                            final value = teknikDetay[key];

                            if (value == null) return const SizedBox.shrink();
                            if (value is String) {
                              final valLower = value.toLowerCase();
                              if (valLower.isEmpty ||
                                  valLower.contains('premium')) {
                                return const SizedBox.shrink();
                              }
                            }

                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: const Icon(
                                Icons.info_outline,
                                color: Colors.blueAccent,
                              ),
                              title: Text(
                                cevir(key),
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                              subtitle: Text(
                                value.toString(),
                                style: const TextStyle(fontSize: 15),
                              ),
                            );
                          },
                        ),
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
