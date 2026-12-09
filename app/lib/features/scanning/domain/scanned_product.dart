import 'package:app/features/food/domain/product_type.dart';

/// What a barcode lookup gives the Add food form.
class ScannedProduct {
  const ScannedProduct({required this.name, this.quantity = '', this.type});

  final String name;
  final String quantity;

  /// The catalogue type it was matched to; null when none fits.
  final ProductType? type;
}

/// Barcodes worth looking up: EAN-8, UPC-A (12), EAN-13 and GTIN-14. Anything
/// else (a QR code, a ticket) is never sent to a database or a web API.
bool isProductBarcode(String code) => RegExp(r'^\d{8,14}$').hasMatch(code);

/// The catalogue type called [name], as the databases name it (ids differ
/// between backend databases, names don't). Only that exact name is trusted:
/// guessing from category text picks "Milk" for "Oat milks", and the type sets
/// the expiry date.
ProductType? productTypeByName(List<ProductType> types, String? name) {
  for (final t in types) {
    if (t.name == name) return t;
  }
  return null;
}

/// Expands a compressed 8 digit UPC-E code to the 12 digit UPC-A the databases
/// are keyed by.
String upcEToUpcA(String e) {
  final d = e.split('');
  final tail = switch (d[6]) {
    '0' || '1' || '2' => '${d[1]}${d[2]}${d[6]}0000${d[3]}${d[4]}${d[5]}',
    '3' => '${d[1]}${d[2]}${d[3]}00000${d[4]}${d[5]}',
    '4' => '${d[1]}${d[2]}${d[3]}${d[4]}00000${d[5]}',
    _ => '${d[1]}${d[2]}${d[3]}${d[4]}${d[5]}0000${d[6]}',
  };
  return '${d[0]}$tail${d[7]}';
}
