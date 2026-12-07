import '../models/legal_section_model.dart';

/// Legal policies, Size Guide matrix, Shipping & Care terms matching Figma screens.
abstract final class LegalStaticData {
  static const List<LegalSectionModel> policySections = [
    LegalSectionModel(
      id: 'general',
      title: 'GENERAL',
      summary: 'VAUNHK Atelier terms of access, digital authenticity, and client privacy governance.',
      bodyParagraphs: [
        'Welcome to VAUNHK. By accessing our mobile application, editorial Lookbook, or private Vault allocations, you agree to comply with these Terms & Conditions and our Privacy Policy.',
        'All garments, bespoke hardware designs, and archival photographs remain the intellectual property of VAUNHK Atelier Ltd.',
      ],
    ),
    LegalSectionModel(
      id: 'currencies',
      title: 'REGIONAL CURRENCIES & PAY',
      summary: 'Supported billing currencies, pre-authorization holds, and encrypted tokenization.',
      bodyParagraphs: [
        'Transactions within Canada are settled in Canadian Dollars (CAD\$) inclusive of applicable provincial and federal GST/HST calculated at checkout.',
        'All payment credentials are tokenized via PCI-DSS Level 1 providers; VAUNHK never stores raw card numbers on device.',
      ],
    ),
    LegalSectionModel(
      id: 'sizing',
      title: 'SIZING & BESPOKE HEMMING',
      summary: 'Architectural fit specifications and complimentary alteration policies.',
      bodyParagraphs: [
        'Garments follow tailored Italian and international conversion standards. Please consult the Product Size Guide prior to allocation.',
        'Complimentary sleeve or trouser hemming is offered within 30 days of delivery at our Toronto Flagship Atelier.',
      ],
    ),
    LegalSectionModel(
      id: 'allocations',
      title: 'ALLOCATIONS & ARCHIVES',
      summary: 'Numbered edition limits and fair-access purchasing policies.',
      bodyParagraphs: [
        'Select ATELIER EXCLUSIVE and LIMITED TO 100 editions are restricted to one unit per household per seasonal release.',
        'Placing an item into your shopping bag does not reserve stock until order confirmation is issued.',
      ],
    ),
    LegalSectionModel(
      id: 'transit',
      title: 'REGIONAL TRANSIT & DDP',
      summary: 'Delivered Duty Paid priority air transit and signature release rules.',
      bodyParagraphs: [
        'Orders dispatch within 24–48 business hours via DHL Express Priority under Delivered Duty Paid (DDP) terms—no unexpected customs charges occur at delivery.',
        'High-value parcels require direct recipient signature upon arrival.',
      ],
    ),
    LegalSectionModel(
      id: 'returns',
      title: 'RETURNS & EXCHANGES',
      summary: '14-day unworn return window with intact security seals.',
      bodyParagraphs: [
        'Eligible items may be returned within 14 calendar days of signature delivery provided original garment tags and Atelier security seals remain unbroken.',
        'Refunds settle to the original payment method within 3–5 business days after warehouse inspection.',
      ],
    ),
    LegalSectionModel(
      id: 'care',
      title: 'TEXTILE CARE & ATELIER',
      summary: 'Long-term garment preservation and seasonal re-proofing services.',
      bodyParagraphs: [
        'We recommend specialist hydrocarbon dry cleaning for wool, cashmere-silk blends, and suede outerwear.',
        'Store knits folded in breathable archival cotton rather than hanging.',
      ],
    ),
  ];

  static const List<FaqItemModel> faqs = [
    FaqItemModel(
      question: 'How long does DHL Atelier Priority shipping take?',
      answer:
          'Domestic Canadian shipments arrive within 2–4 business days. Milan-dispatched pieces arrive within 3–5 business days with all DDP duties included.',
    ),
    FaqItemModel(
      question: 'Can I apply promo code FLAT150 at checkout?',
      answer:
          'Yes. Enter FLAT150 in your shopping bag order summary to deduct CAD\$ 150.00 before tax and confirm at Order Summary.',
    ),
    FaqItemModel(
      question: 'Can I cancel an item after placing an order?',
      answer:
          'Orders in Pending or early inspection status can be partially or fully cancelled directly from Orders > Select Cancellation.',
    ),
    FaqItemModel(
      question: 'How do I care for Biella cashmere & mulberry silk?',
      answer:
          'Allow 24 hours between wears to let natural fibers recover. Use dry clean only or gentle cool steam through a protective cloth.',
    ),
  ];

  /// Exact 6-column size conversion matrix matching Figma `Product Detail Page ~ Size guide`.
  static const List<Map<String, String>> sizeGuideRows = [
    {'IT': '44', 'INT': 'XS', 'US': '34', 'UK': '34', 'FR': '44', 'DE': '44'},
    {'IT': '46', 'INT': 'S', 'US': '36', 'UK': '36', 'FR': '46', 'DE': '46'},
    {'IT': '48', 'INT': 'M', 'US': '38', 'UK': '38', 'FR': '48', 'DE': '48'},
    {'IT': '50', 'INT': 'L', 'US': '40', 'UK': '40', 'FR': '50', 'DE': '50'},
    {'IT': '52', 'INT': 'XL', 'US': '42', 'UK': '42', 'FR': '52', 'DE': '52'},
    {'IT': '54', 'INT': 'XXL', 'US': '44', 'UK': '44', 'FR': '54', 'DE': '54'},
  ];
}
