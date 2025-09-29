import 'dart:math' as math;
import 'package:flutter/rendering.dart';

/// `CircularLayoutParentData`, `RenderCircularLayout`'ın her bir alt `RenderBox`'ı
/// için ek bilgi depolamasını sağlayan bir sınıftır.
///
/// Flutter'ın render ağacında, ebeveyn `RenderObject`'ler, alt `RenderObject`'ler
/// hakkında pozisyon gibi layout'a özgü verileri saklamak için `ParentData` kullanır.
/// `ContainerBoxParentData`, `offset` özelliğini (çocuğun ebeveyne göre konumu)
/// içerdiği için burada temel sınıf olarak kullanılır.
class CircularLayoutParentData extends ContainerBoxParentData<RenderBox> {}

/// `RenderCircularLayout`, `CircularLayoutWidget`'ın asıl işi yapan `RenderObject`'idir.
/// Bu sınıf, alt widget'ların nasıl ölçüleceğini, konumlandırılacağını (layout) ve
/// ekrana nasıl çizileceğini (paint) tanımlar.
class RenderCircularLayout extends RenderBox
    with
        // `ContainerRenderObjectMixin`, bir `RenderObject`'in alt `RenderObject`'lerden
        // oluşan bir listeyi yönetmesini kolaylaştırır. `firstChild`, `lastChild`,
        // `childCount` gibi özellikler ve `add`, `remove` gibi metotlar sağlar.
        ContainerRenderObjectMixin<RenderBox, CircularLayoutParentData>,
        // `RenderBoxContainerDefaultsMixin`, `defaultPaint` ve `defaultHitTestChildren`
        // gibi `RenderBox` konteynerleri için standart davranışları uygular.
        // Bu, çocukları tek tek gezmek zorunda kalmadan boyama ve isabet testi
        // yapmamızı sağlar.
        RenderBoxContainerDefaultsMixin<RenderBox, CircularLayoutParentData> {
  /// Bu metod, bir alt `RenderObject` (`child`) eklendiğinde çağrılır ve
  /// o çocuğun `parentData` alanını ayarlar.
  ///
  /// Flutter'ın render sistemi, her çocuğun `parentData`'sının doğru türde
  /// olduğundan emin olmalıdır. Eğer değilse, burada doğru `ParentData` nesnesini oluştururuz.
  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! CircularLayoutParentData) {
      child.parentData = CircularLayoutParentData();
    }
  }

  /// Bu, layout mantığının kalbidir. Bu metodda, `RenderObject`'in kendi boyutları
  /// ve tüm alt `RenderObject`'lerin boyutları ve konumları hesaplanır.
  @override
  void performLayout() {
    // `RenderObject`'in alabileceği en büyük boyutu alarak kendi boyutunu ayarla.
    size = constraints.biggest;

    // Eğer hiç çocuk yoksa, yapacak bir şey yok.
    if (childCount == 0) return;

    // Dairenin merkezini ve yarıçapını hesapla.
    // Yarıçap, mevcut alanın genişlik ve yüksekliğinin küçüğünün üçte biri olarak ayarlanır.
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 3;

    // Çocuklar arasındaki açısal mesafeyi hesapla (radyan cinsinden).
    // Tam bir daire (2 * PI) çocuk sayısına bölünür.
    final angleStep = (2 * math.pi) / childCount;
    double currentAngle = 0; // İlk çocuk için başlangıç açısı.

    // `firstChild`'tan başlayarak tüm çocukları bir döngü içinde gez.
    RenderBox? child = firstChild;
    while (child != null) {
      // Her çocuğun `parentData`'sını doğru tipe dönüştürerek al.
      // Bu `parentData` üzerinde çocuğun ofsetini (konumunu) saklayacağız.
      final childParentData = child.parentData as CircularLayoutParentData;

      // Çocuğa ne kadar büyük olabileceğini söylemeden, kendi doğal boyutunu
      // hesaplamasını söyle. `parentUsesSize: true` demek, ebeveynin çocuğun
      // boyutunu bilmesi gerektiği anlamına gelir (bizim durumumuzda pozisyonu hesaplamak için).
      child.layout(const BoxConstraints(), parentUsesSize: true);

      // Trigonometri kullanarak çocuğun dairesel yörünge üzerindeki (x, y) pozisyonunu hesapla.
      // `cos` ve `sin` fonksiyonları, birim çember üzerindeki koordinatları verir.
      // Bunu yarıçapla çarparak ve merkeze ekleyerek nihai konumu buluruz.
      // Çocuğun kendi merkezini dairenin yörüngesine oturtmak için boyutunun yarısını çıkarırız.
      final childX =
          center.dx + radius * math.cos(currentAngle) - (child.size.width / 2);
      final childY =
          center.dy + radius * math.sin(currentAngle) - (child.size.height / 2);

      // Hesaplanan pozisyonu çocuğun `parentData`'sındaki `offset` alanına ata.
      // `paint` metodu bu ofseti kullanarak çocuğu doğru yere çizecektir.
      childParentData.offset = Offset(childX, childY);

      // Bir sonraki çocuk için açıyı artır.
      currentAngle += angleStep;
      // Döngüde bir sonraki kardeşe geç.
      child = childParentData.nextSibling;
    }
  }

  /// Bu metod, `RenderObject`'in ve çocuklarının ekrana nasıl çizileceğini belirler.
  @override
  void paint(PaintingContext context, Offset offset) {
    // `RenderBoxContainerDefaultsMixin`'den gelen `defaultPaint` metodunu çağırıyoruz.
    // Bu metod, tüm çocukları döngüye alır ve her birini `performLayout` sırasında
    // `parentData.offset`'te sakladığımız konuma göre çizer.
    // Bu, bizim manuel olarak `context.paintChild` çağırmamıza gerek bırakmaz.
    defaultPaint(context, offset);
  }

  /// Bu metod, bir dokunma olayının (hit test) hangi çocuğa isabet ettiğini belirler.
  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    // `RenderBoxContainerDefaultsMixin`'den gelen `defaultHitTestChildren` metodunu kullanıyoruz.
    // Bu metod, çocukları ters sırada (en üstte olan önce) kontrol eder ve dokunma
    // pozisyonunun bir çocuğun sınırları içinde olup olmadığını test eder.
    // Bu, standart isabet testi davranışı için yeterlidir.
    return defaultHitTestChildren(result, position: position);
  }
}