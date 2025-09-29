import 'package:flutter/material.dart';
import 'package:flutter_create_custom_widget_whit_renderobject/circular_layout.dart';

// Uygulamanın başlangıç noktası.
void main() {
  // `runApp` fonksiyonu, verilen widget'ı ekrana bağlar ve onu widget ağacının kökü yapar.
  runApp(const MyApp());
}

/// Bu, uygulamanın kök widget'ıdır.
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // `build` metodu, widget'ın arayüzünü tanımlar.
  @override
  Widget build(BuildContext context) {
    // `MaterialApp`, Material Design uygulamaları için gereken temel widget'ları sağlar.
    return MaterialApp(
      // `Scaffold`, temel Material Design görsel yerleşim yapısını uygular.
      home: Scaffold(
        // `AppBar`, ekranın üst kısmında görünen uygulama çubuğudur.
        appBar: AppBar(title: const Text('RenderObject Demo')),
        // `body`, `Scaffold`'un ana içeriğini temsil eder.
        body: Center(
          // Özel olarak oluşturduğumuz `CircularLayoutWidget`'ı kullanıyoruz.
          child: CircularLayoutWidget(
            // `children` parametresine, dairesel olarak yerleştirilecek widget'ların bir listesini veriyoruz.
            children: List.generate(
              12, // 12 adet widget oluşturuyoruz (bir saat gibi).
              (index) => Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: Colors.blue, // Mavi renkli daireler.
                  shape: BoxShape.circle, // Şekli daire olarak ayarlıyoruz.
                ),
                // Dairenin içinde bir metin göstermek için `Center` ve `Text` widget'larını kullanıyoruz.
                child: Center(
                  child: Text(
                    '${index + 1}', // 1'den 12'ye kadar olan sayıları yazdırıyoruz.
                    style: const TextStyle(color: Colors.white, fontSize: 24),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}