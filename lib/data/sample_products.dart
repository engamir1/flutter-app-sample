import '../models/product.dart';

/// Static sample data so the app runs offline.
const List<Product> sampleProducts = [
  Product(
    id: 1,
    name: 'Aero Laptop Stand',
    category: 'Desk',
    price: 74.5,
    summary: 'Aluminium stand that lifts the screen to eye level.',
    description:
        'A folded aluminium stand with six height positions and a rubber base that '
        'keeps the laptop still while you type. Folds flat into a laptop sleeve.',
    rating: 4.6,
    inStock: true,
    accent: 0xFF2F6FED,
  ),
  Product(
    id: 2,
    name: 'Nimbus Wireless Keyboard',
    category: 'Input',
    price: 119.0,
    summary: 'Low-profile mechanical keyboard with three-device pairing.',
    description:
        'Hot-swappable switches, a machined case and a battery that lasts about six '
        'weeks with the backlight off. Pairs with three devices and switches instantly.',
    rating: 4.8,
    inStock: true,
    accent: 0xFF1E9E8A,
  ),
  Product(
    id: 3,
    name: 'Orbit Trackball Mouse',
    category: 'Input',
    price: 89.99,
    summary: 'Thumb trackball that keeps your wrist in one place.',
    description:
        'A 34 mm ball on bearings, six programmable buttons and a tilt scroll ring. '
        'Good for long sessions because the wrist stops travelling across the desk.',
    rating: 4.3,
    inStock: true,
    accent: 0xFFB45309,
  ),
  Product(
    id: 4,
    name: 'Studio Desk Lamp',
    category: 'Desk',
    price: 149.0,
    summary: 'Adjustable lamp with warm and cool white light.',
    description:
        'A 60 cm bar light with stepless dimming and a colour temperature range from '
        '2700 K to 6500 K. Clamps to desks up to 6 cm thick.',
    rating: 4.5,
    inStock: false,
    accent: 0xFF7C3AED,
  ),
  Product(
    id: 5,
    name: 'Slate Drawing Tablet',
    category: 'Creative',
    price: 249.0,
    summary: 'Pen tablet with 8192 pressure levels.',
    description:
        'A medium tablet with a battery-free pen, eight shortcut keys and a dial for '
        'brush size. Works with the usual drawing and photo tools.',
    rating: 4.7,
    inStock: true,
    accent: 0xFFDB2777,
  ),
  Product(
    id: 6,
    name: 'Pulse USB-C Hub',
    category: 'Connectivity',
    price: 59.0,
    summary: 'Seven ports from one USB-C connection.',
    description:
        'Two USB-A, one USB-C data, HDMI up to 4K at 60 Hz, an SD and a microSD reader '
        'and 100 W pass-through charging in an aluminium shell.',
    rating: 4.1,
    inStock: true,
    accent: 0xFF0F766E,
  ),
  Product(
    id: 7,
    name: 'Quiet Monitor Arm',
    category: 'Desk',
    price: 129.5,
    summary: 'Gas spring arm for screens up to 9 kg.',
    description:
        'A single gas spring arm with 180 degrees of tilt and 360 degree rotation, '
        'cable clips along the arm and a clamp or grommet mount in the box.',
    rating: 4.4,
    inStock: false,
    accent: 0xFF334155,
  ),
  Product(
    id: 8,
    name: 'Field Noise-Cancelling Headphones',
    category: 'Audio',
    price: 279.0,
    summary: 'Over-ear headphones with 40 hours of battery.',
    description:
        'Active noise cancelling with a transparency mode, memory foam earcups and a '
        'hard case. Charges over USB-C and works wired when the battery is empty.',
    rating: 4.9,
    inStock: true,
    accent: 0xFFEA580C,
  ),
];

/// Every category that appears in [sampleProducts], in display order.
List<String> get categories {
  final seen = <String>{};
  final ordered = <String>[];
  for (final product in sampleProducts) {
    if (seen.add(product.category)) ordered.add(product.category);
  }
  return ordered;
}
