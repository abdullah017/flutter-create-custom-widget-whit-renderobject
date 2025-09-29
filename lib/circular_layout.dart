import 'package:flutter/material.dart';
import 'package:flutter_create_custom_widget_whit_renderobject/render_circular_layout.dart';

/// Bu widget, Flutter'ın widget ağacında yer alan ve özel bir `RenderObject`'i
/// yöneten arayüzdür. Geliştiriciler doğrudan bu widget'ı kullanır.
///
/// `MultiChildRenderObjectWidget`, birden fazla alt widget (`children`) alabilen
/// ve bu widget'ları yönetmesi için özel bir `RenderObject` oluşturan bir temel sınıftır.
class CircularLayoutWidget extends MultiChildRenderObjectWidget {
  /// `CircularLayoutWidget`'ı oluşturur.
  ///
  /// [key] widget'ı ağaçta benzersiz şekilde tanımlar.
  /// [children] bu layout içinde dairesel olarak düzenlenecek widget'ların listesidir.
  const CircularLayoutWidget({super.key, super.children = const <Widget>[]});

  /// Bu metod, Flutter'a bu widget'ın ekrandaki temsilcisi olan `RenderObject`'i
  /// oluşturmasını söyler. Bizim durumumuzda, bu `RenderCircularLayout`'tır.
  ///
  /// `BuildContext`, widget'ın ağaçtaki konumu hakkında bilgi içerir.
  @override
  RenderObject createRenderObject(BuildContext context) {
    // Asıl yerleşim ve çizim mantığını içeren RenderObject'imizi oluşturup döndürüyoruz.
    return RenderCircularLayout();
  }

  /// Widget ağacında bir güncelleme olduğunda (örneğin, `CircularLayoutWidget`'ın
  /// bir parametresi değiştiğinde) bu metod çağrılır.
  ///
  /// Bu metod, mevcut `renderObject`'i yeni konfigürasyona göre günceller.
  /// Bizim widget'ımızın güncellenecek bir parametresi olmadığı için bu metod boştur.
  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderCircularLayout renderObject,
  ) {
    // Bu widget'ın değiştirilebilir bir parametresi (state) olmadığı için
    // renderObject üzerinde herhangi bir güncelleme yapmamıza gerek yok.
  }
}