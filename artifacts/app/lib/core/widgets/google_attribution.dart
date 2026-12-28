import 'package:flutter/material.dart';

import '../theme/gurme_space.dart';

/// Google Maps atfı: Google'dan gelen mekân bilgisi (ad, adres, puan, açık
/// saat) ve konum önerileri gösterilen her yerde, aynı bölümün altında.
///
/// Google'ın kuralı: resmi logo, boyu 16–19 dp (burada 18), solda, sağda ve
/// üstte en az 10 dp, altta 5 dp boşluk; logo değiştirilmez. Gündüz koyu gri,
/// gece beyaz sürüm. Dosyalar `assets/google/` altında.
class GoogleMapsAttribution extends StatelessWidget {
  const GoogleMapsAttribution({super.key});

  static const double height = 18;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(top: Space.m, bottom: Space.s),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Image.asset(
          dark
              ? 'assets/google/google_maps_white.png'
              : 'assets/google/google_maps_darkgray.png',
          height: height,
          semanticLabel: 'Google Maps',
          excludeFromSemantics: false,
        ),
      ),
    );
  }
}
