// // ─── Architecture Inputs Model ───────────────────────────────────────────────
// class ArchitectureInputs {
//   const ArchitectureInputs({
//     this.plotSize,
//     this.plotUnit,
//     this.plotType,
//     this.location,
//     this.floors = 1,
//     this.rooms = 2,
//     this.bathrooms = 1,
//     this.hasParking = false,
//     this.hasGarden = false,
//     this.hasBasement = false,
//     this.hasRoofTop = false,
//     this.extraRooms = const [],
//     this.style = 'Modern',
//   });

//   final String? plotSize;
//   final String? plotUnit;
//   final String? plotType;
//   final String? location;
//   final int floors;
//   final int rooms;
//   final int bathrooms;
//   final bool hasParking;
//   final bool hasGarden;
//   final bool hasBasement;
//   final bool hasRoofTop;
//   final List<String> extraRooms;
//   final String style;
// }

// // ─── Interior Inputs Model ────────────────────────────────────────────────────
// class InteriorInputs {
//   const InteriorInputs({
//     required this.roomType,
//     required this.style,
//     this.uploadedImagePath,
//     this.location,
//   });

//   final String roomType;
//   final String style;
//   final String? uploadedImagePath;
//   final String? location;
// }

// // ─── Prompt Result — sirf internal use ke liye ───────────────────────────────
// class PromptResult {
//   const PromptResult({
//     required this.finalPrompt,
//     required this.negativePrompt,
//     required this.recommendedModel,
//     required this.steps,
//     required this.guidance,
//     required this.aspectRatio,
//   });

//   /// Yeh final prompt AI ko jayegi — user ko nahi dikhegi
//   final String finalPrompt;

//   /// AI yeh cheezein avoid karegi
//   final String negativePrompt;

//   /// Best model for this type
//   final String recommendedModel;

//   /// Inference steps
//   final int steps;

//   /// Guidance scale
//   final double guidance;

//   /// Image aspect ratio
//   final String aspectRatio;
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // PROMPT GENERATOR — Fully Automatic
// // User inputs aate hain → Optimized prompt nikalti hai → AI ko jaati hai
// // ─────────────────────────────────────────────────────────────────────────────
// class PromptGenerator {
//   PromptGenerator._();

//   // ══════════════════════════════════════════════════════════════════════════
//   // ARCHITECTURE — User ke sab inputs se ek perfect prompt banta hai
//   // ══════════════════════════════════════════════════════════════════════════
//   static PromptResult architecture({required ArchitectureInputs i}) {
//     // ── Plot description ─────────────────────────────────────────────────────
//     final plotParts = <String>[];
//     if (i.plotSize != null && i.plotSize!.isNotEmpty) {
//       plotParts.add('${i.plotSize} ${i.plotUnit ?? "marla"} plot');
//     }
//     switch ((i.plotType ?? '').toLowerCase()) {
//       case 'corner plot':
//         plotParts.add('corner plot, wide frontage, dual road exposure');
//         break;
//       case 'center plot':
//         plotParts.add('center plot design');
//         break;
//       case 'end plot':
//         plotParts.add('end plot, extra side space');
//         break;
//       case 'irregular':
//         plotParts.add('creative design for irregular plot');
//         break;
//     }
//     final plot = plotParts.join(', ');

//     // ── Structure description ────────────────────────────────────────────────
//     final structParts = <String>[];
//     if (i.floors == 1) {
//       structParts.add('single story bungalow');
//     } else if (i.floors == 2)
//       structParts.add('double story house');
//     else
//       structParts.add('${i.floors} story building');

//     structParts.add('${i.rooms} ${i.rooms == 1 ? "bedroom" : "bedrooms"}');
//     structParts
//         .add('${i.bathrooms} ${i.bathrooms == 1 ? "bathroom" : "bathrooms"}');
//     if (i.hasParking) structParts.add('covered car parking');
//     if (i.hasGarden) structParts.add('lush garden and lawn');
//     if (i.hasBasement) structParts.add('basement level');
//     if (i.hasRoofTop) structParts.add('rooftop terrace');
//     if (i.extraRooms.isNotEmpty) {
//       structParts.add(i.extraRooms.take(3).join(', ').toLowerCase());
//     }
//     final structure = structParts.join(', ');

//     // ── Location ─────────────────────────────────────────────────────────────
//     final loc = (i.location != null && i.location!.isNotEmpty)
//         ? i.location!.split(',').take(2).join(',').trim()
//         : 'Pakistan';

//     // ── Style-specific description ────────────────────────────────────────────
//     final String styleDesc;
//     final String model;

//     switch (i.style.toLowerCase()) {
//       case 'luxury':
//         styleDesc = 'luxury grand mansion exterior, '
//             'Italian marble cladding, grand double-height entrance with columns, '
//             'arched windows with gold frame, manicured garden with water fountain, '
//             'premium stone and brass materials, '
//             'sweeping driveway with landscape lighting, '
//             'palatial proportions, opulent facade';
//         model = 'stability-ai/sdxl';
//         break;

//       case 'minimal':
//         styleDesc = 'minimalist house exterior, '
//             'pure white render, clean box form, no ornament, '
//             'thin window frames, strategic voids, '
//             'natural wood accent panels, zen garden, '
//             'flush details, hidden gutters, '
//             'calm and serene architecture';
//         model = 'stability-ai/sdxl';
//         break;

//       case 'colonial':
//         styleDesc = 'colonial style house exterior, '
//             'symmetrical facade, arched entrance, brick cladding, '
//             'white columns, heritage proportions, '
//             'classical European architecture, ornate details';
//         model = 'stability-ai/sdxl';
//         break;

//       default: // Modern
//         styleDesc = 'modern contemporary house exterior, '
//             'clean geometric lines, flat roof, '
//             'large floor-to-ceiling glass windows, '
//             'white and grey concrete facade, '
//             'wide balcony with glass railing, '
//             'steel and glass elements, open plan layout, '
//             'recessed LED strip lighting';
//         model = 'stability-ai/sdxl';
//     }

//     // ── Assemble final prompt ─────────────────────────────────────────────────
//     final parts = <String>[
//       styleDesc,
//       if (plot.isNotEmpty) plot,
//       structure,
//       'located in $loc',
//       _archQuality,
//     ];

//     return PromptResult(
//       finalPrompt: parts.where((p) => p.isNotEmpty).join(', '),
//       negativePrompt: _archNegative,
//       recommendedModel: model,
//       steps: 30,
//       guidance: 7.5,
//       aspectRatio: '16:9',
//     );
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // INTERIOR — Room type + style + optional image
//   // ══════════════════════════════════════════════════════════════════════════
//   static PromptResult interior({required InteriorInputs i}) {
//     // ── Room description ─────────────────────────────────────────────────────
//     final String roomDesc;
//     switch (i.roomType.toLowerCase()) {
//       case 'tv lounge':
//         roomDesc = 'TV lounge, large wall-mounted smart TV, '
//             'comfortable L-shaped sectional sofa, entertainment unit, '
//             'ambient mood lighting, home cinema setup';
//         break;
//       case 'bedroom':
//         roomDesc = 'master bedroom, king size bed with upholstered headboard, '
//             'bedside tables with lamps, built-in wardrobe, vanity dresser';
//         break;
//       case 'kitchen':
//         roomDesc = 'modern kitchen, kitchen island with seating, '
//             'floor to ceiling cabinets, integrated appliances, '
//             'statement pendant lights above island';
//         break;
//       case 'bathroom':
//         roomDesc = 'luxury bathroom, freestanding bathtub, '
//             'double vanity with backlit mirror, '
//             'walk-in rain shower, elegant marble tiles';
//         break;
//       case 'living room':
//         roomDesc = 'living room, sofa set arrangement, '
//             'coffee table, decorative shelving, '
//             'feature wall, area rug';
//         break;
//       case 'home office':
//         roomDesc = 'home office, built-in desk with monitors, '
//             'bookshelf wall, ergonomic chair, '
//             'task lighting, acoustic panels';
//         break;
//       case 'kids room':
//         roomDesc = 'kids bedroom, single bed with storage, '
//             'study desk, colorful playful decor, '
//             'toy storage, chalkboard wall';
//         break;
//       case 'dining room':
//         roomDesc = 'dining room, 6-seater dining table, '
//             'upholstered chairs, statement pendant chandelier, '
//             'sideboard with decor, feature wall';
//         break;
//       default:
//         roomDesc = '${i.roomType} interior design, '
//             'well-furnished, beautifully decorated';
//     }

//     // ── Style description ─────────────────────────────────────────────────────
//     final String styleDesc;
//     final String model;

//     switch (i.style.toLowerCase()) {
//       case 'luxury':
//         styleDesc = 'luxury interior, rich jewel tones, '
//             'velvet upholstery, crystal chandelier, '
//             'marble floors with gold inlay, '
//             'custom built-ins with glass fronts, '
//             'gold brass hardware throughout, '
//             'floor-to-ceiling silk curtains';
//         model = 'stability-ai/sdxl';
//         break;

//       case 'minimal':
//         styleDesc = 'minimalist interior, pure white walls, '
//             'hidden storage, barely-there furniture, '
//             'natural linen textiles, '
//             'single statement plant, '
//             'diffused indirect lighting, '
//             'monochromatic palette, '
//             'Japanese wabi-sabi aesthetic';
//         model = i.uploadedImagePath != null
//             ? 'adirik/controlnet-interior-design'
//             : 'stability-ai/sdxl';
//         break;

//       case 'boho':
//         styleDesc = 'bohemian interior, warm earthy tones, '
//             'terracotta, burnt orange, mustard palette, '
//             'rattan furniture, layered Persian rugs, '
//             'macrame wall hangings, '
//             'lush indoor plants everywhere, '
//             'vintage brass accents, string lights';
//         model = 'stability-ai/sdxl';
//         break;

//       case 'industrial':
//         styleDesc = 'industrial loft interior, '
//             'exposed red brick accent wall, '
//             'raw concrete ceiling with exposed beams, '
//             'Edison bulb pendant lights, '
//             'dark metal pipe details, '
//             'reclaimed wood furniture, '
//             'leather sofa in charcoal grey';
//         model = 'stability-ai/sdxl';
//         break;

//       case 'scandinavian':
//         styleDesc = 'Scandinavian hygge interior, '
//             'light blonde wood floors, '
//             'white walls with warm undertones, '
//             'chunky knit throws, sheepskin rugs, '
//             'minimal clutter, clean-lined furniture, '
//             'candles and soft warm lighting, '
//             'sage green accents';
//         model = i.uploadedImagePath != null
//             ? 'adirik/controlnet-interior-design'
//             : 'stability-ai/sdxl';
//         break;

//       default: // Modern
//         styleDesc = 'modern contemporary interior, '
//             'neutral palette — white, grey, black accents, '
//             'clean lines and geometric furniture, '
//             'statement pendant lighting, '
//             'polished hardwood floors, '
//             'open shelving with curated decor, '
//             'large windows with natural daylight';
//         model = i.uploadedImagePath != null
//             ? 'adirik/controlnet-interior-design'
//             : 'stability-ai/sdxl';
//     }

//     // ── Location ─────────────────────────────────────────────────────────────
//     final locPart = (i.location != null && i.location!.isNotEmpty)
//         ? ', ${i.location!.split(',').first.trim()}'
//         : '';

//     // ── Final prompt ──────────────────────────────────────────────────────────
//     final finalPrompt = '$roomDesc, $styleDesc$locPart, $_interiorQuality';

//     return PromptResult(
//       finalPrompt: finalPrompt,
//       negativePrompt: _interiorNegative,
//       recommendedModel: model,
//       steps: 25,
//       guidance: 8.0,
//       aspectRatio: '4:3',
//     );
//   }

//   // ══════════════════════════════════════════════════════════════════════════
//   // QUALITY TAGS — Har prompt mein automatically add hoti hain
//   // ══════════════════════════════════════════════════════════════════════════
//   static const String _archQuality =
//       'ultra realistic architectural visualization, '
//       'photorealistic 3D render, cinematic lighting, '
//       'golden hour sunlight, dramatic shadows, '
//       'professional architectural photography, '
//       '8K resolution, hyper detailed, '
//       'sharp focus, depth of field, '
//       'Unreal Engine 5 quality, '
//       'award winning architecture design';

//   static const String _interiorQuality =
//       'ultra realistic interior photography, '
//       'professional interior design shoot, '
//       'natural and artificial lighting blend, '
//       '8K resolution, hyper detailed, '
//       'sharp focus, beautiful composition, '
//       'architectural digest quality, '
//       'warm inviting atmosphere';

//   static const String _archNegative =
//       'blurry, low quality, distorted, deformed, ugly, '
//       'bad architecture, unrealistic proportions, '
//       'cartoon, sketch, drawing, watermark, text, '
//       'people, oversaturated, dark, underexposed, '
//       'amateur photography, incomplete building';

//   static const String _interiorNegative =
//       'blurry, low quality, distorted, dark room, '
//       'cluttered mess, dirty, bad lighting, '
//       'ugly furniture, cartoon, watermark, text, '
//       'people, unrealistic scale, oversaturated';
// }

// // ─────────────────────────────────────────────────────────────────────────────
// // AI SERVICE — Yahan actual API call hogi (future mein)
// // Abhi stub hai — baad mein Replicate/Stability AI lagega
// // ─────────────────────────────────────────────────────────────────────────────
// class AiGenerationService {
//   AiGenerationService._();

//   /// Architecture design generate karo
//   /// Returns image URLs list (3 variations)
//   static Future<List<String>> generateArchitecture({
//     required PromptResult prompt,
//   }) async {
//     // ─────────────────────────────────────────────────────────────────────────
//     // TODO: Real Replicate API call
//     //
//     // final response = await http.post(
//     //   Uri.parse('https://api.replicate.com/v1/predictions'),
//     //   headers: {
//     //     'Authorization': 'Token $replicateApiKey',
//     //     'Content-Type': 'application/json',
//     //   },
//     //   body: jsonEncode({
//     //     'version': 'stability-ai/sdxl:a00d0b7d9efcabdc1227070...',
//     //     'input': {
//     //       'prompt':           prompt.finalPrompt,
//     //       'negative_prompt':  prompt.negativePrompt,
//     //       'num_outputs':      3,
//     //       'num_inference_steps': prompt.steps,
//     //       'guidance_scale':   prompt.guidance,
//     //       'width':  1344,
//     //       'height':  768,
//     //     },
//     //   }),
//     // );
//     // ─────────────────────────────────────────────────────────────────────────

//     // Abhi fake delay — UI test ke liye
//     await Future.delayed(const Duration(seconds: 6));
//     return [
//       'placeholder://design1',
//       'placeholder://design2',
//       'placeholder://design3',
//     ];
//   }

//   /// Interior design generate karo
//   /// Agar user ne photo upload ki hai to ControlNet use hoga
//   static Future<List<String>> generateInterior({
//     required PromptResult prompt,
//     String? referenceImagePath,
//   }) async {
//     // ─────────────────────────────────────────────────────────────────────────
//     // TODO: Real API call
//     //
//     // If referenceImagePath != null:
//     //   → ControlNet model use karo (user ki room photo reference hai)
//     //   → 'adirik/controlnet-interior-design' model
//     // Else:
//     //   → Standard SDXL use karo
//     // ─────────────────────────────────────────────────────────────────────────

//     await Future.delayed(const Duration(seconds: 6));
//     return [
//       'placeholder://interior1',
//       'placeholder://interior2',
//       'placeholder://interior3',
//     ];
//   }
// }

// ─────────────────────────────────────────────────────────────────────────────
// prompt_generator.dart — Smart AI Prompt Generator
// User inputs → Optimized AI prompt (fully automatic)
// ─────────────────────────────────────────────────────────────────────────────

// ─── Plot Unit Converter ──────────────────────────────────────────────────────
class PlotUnitConverter {
  PlotUnitConverter._();

  // Standard conversions (Pakistan standard)
  // 1 Marla = 272.25 sq ft
  // 1 Kanal = 20 Marla = 5445 sq ft
  // 1 Sq Yard = 9 sq ft
  // 1 Sq Meter = 10.764 sq ft

  static const double marlaToSqFt = 272.25;
  static const double kanalToMarla = 20.0;
  static const double kanalToSqFt = 5445.0; // 20 * 272.25
  static const double sqYardToSqFt = 9.0;
  static const double sqMeterToSqFt = 10.7639;

  /// Convert any unit to sq ft for AI prompt context
  static String toReadableSize(String? size, String? unit) {
    if (size == null || size.isEmpty) return '';

    final val = double.tryParse(size);
    if (val == null) return '$size ${unit ?? ""}';

    final u = (unit ?? 'marla').toLowerCase().trim();

    switch (u) {
      case 'marla':
        final sqft = (val * marlaToSqFt).round();
        if (val >= 20) {
          final kanal = val / 20;
          return '${val.toStringAsFixed(0)} marla '
              '(${kanal.toStringAsFixed(1)} kanal, ~$sqft sq ft)';
        }
        return '${val.toStringAsFixed(0)} marla (~$sqft sq ft)';

      case 'kanal':
        final marla = val * kanalToMarla;
        final sqft = (val * kanalToSqFt).round();
        return '${val.toStringAsFixed(0)} kanal '
            '(${marla.toStringAsFixed(0)} marla, ~$sqft sq ft)';

      case 'sq. ft.':
      case 'sq ft':
        if (val >= marlaToSqFt) {
          final marla = val / marlaToSqFt;
          return '${val.toStringAsFixed(0)} sq ft '
              '(~${marla.toStringAsFixed(1)} marla)';
        }
        return '${val.toStringAsFixed(0)} sq ft';

      case 'sq. yard':
      case 'sq yard':
        final sqft = (val * sqYardToSqFt).round();
        return '${val.toStringAsFixed(0)} sq yards (~$sqft sq ft)';

      case 'sq. meter':
      case 'sq meter':
        final sqft = (val * sqMeterToSqFt).round();
        return '${val.toStringAsFixed(0)} sq meters (~$sqft sq ft)';

      default:
        return '$size $unit';
    }
  }

  /// Get size category for prompt style hints
  static String getSizeCategory(String? size, String? unit) {
    if (size == null || size.isEmpty) return 'standard';
    final val = double.tryParse(size) ?? 0;
    final u = (unit ?? 'marla').toLowerCase();

    double marlaEquiv = 0;
    switch (u) {
      case 'marla':
        marlaEquiv = val;
        break;
      case 'kanal':
        marlaEquiv = val * 20;
        break;
      case 'sq. ft.':
        marlaEquiv = val / marlaToSqFt;
        break;
      case 'sq. yard':
        marlaEquiv = (val * sqYardToSqFt) / marlaToSqFt;
        break;
      case 'sq. meter':
        marlaEquiv = (val * sqMeterToSqFt) / marlaToSqFt;
        break;
    }

    if (marlaEquiv <= 5) return 'small compact';
    if (marlaEquiv <= 10) return 'medium standard';
    if (marlaEquiv <= 20) return 'large spacious';
    return 'grand estate';
  }
}

// ─── Architecture Inputs ──────────────────────────────────────────────────────
class ArchitectureInputs {
  const ArchitectureInputs({
    this.plotSize,
    this.plotUnit,
    this.plotType,
    this.location,
    this.floors = 1,
    this.rooms = 2,
    this.bathrooms = 1,
    this.hasParking = false,
    this.hasGarden = false,
    this.hasBasement = false,
    this.hasRoofTop = false,
    this.extraRooms = const [],
    this.style = 'Modern',
  });

  final String? plotSize;
  final String? plotUnit;
  final String? plotType;
  final String? location;
  final int floors;
  final int rooms;
  final int bathrooms;
  final bool hasParking;
  final bool hasGarden;
  final bool hasBasement;
  final bool hasRoofTop;
  final List<String> extraRooms;
  final String style;
}

// ─── Interior Inputs ──────────────────────────────────────────────────────────
class InteriorInputs {
  const InteriorInputs({
    required this.roomType,
    required this.style,
    this.uploadedImagePath,
    this.location,
  });
  final String roomType;
  final String style;
  final String? uploadedImagePath;
  final String? location;
}

// ─── Prompt Result ────────────────────────────────────────────────────────────
class PromptResult {
  const PromptResult({
    required this.finalPrompt,
    required this.negativePrompt,
    required this.recommendedModel,
    required this.steps,
    required this.guidance,
    required this.aspectRatio,
  });
  final String finalPrompt;
  final String negativePrompt;
  final String recommendedModel;
  final int steps;
  final double guidance;
  final String aspectRatio;
}

// ─────────────────────────────────────────────────────────────────────────────
// PROMPT GENERATOR — Fully Automatic
// ─────────────────────────────────────────────────────────────────────────────
class PromptGenerator {
  PromptGenerator._();

  // ══════════════════════════════════════════════════════════════════════════
  // ARCHITECTURE
  // ══════════════════════════════════════════════════════════════════════════
  static PromptResult architecture({required ArchitectureInputs i}) {
    // ── Plot size with unit conversion ───────────────────────────────────────
    final plotSize = PlotUnitConverter.toReadableSize(i.plotSize, i.plotUnit);
    final sizeCategory =
        PlotUnitConverter.getSizeCategory(i.plotSize, i.plotUnit);

    // ── Plot type ─────────────────────────────────────────────────────────────
    String plotTypeDesc = '';
    switch ((i.plotType ?? '').toLowerCase()) {
      case 'corner plot':
        plotTypeDesc = 'corner plot with dual road exposure, '
            'wide frontage, excellent street visibility';
        break;
      case 'center plot':
        plotTypeDesc = 'center plot with neighbors on both sides';
        break;
      case 'end plot':
        plotTypeDesc = 'end plot with extra open side space';
        break;
      case 'irregular':
        plotTypeDesc = 'creative solution for irregular shaped plot';
        break;
      default:
        plotTypeDesc = i.plotType?.toLowerCase() ?? '';
    }

    // ── Structure ─────────────────────────────────────────────────────────────
    final structParts = <String>[];
    if (i.floors == 1) {
      structParts.add('single story bungalow');
    } else if (i.floors == 2)
      structParts.add('double story house');
    else if (i.floors == 3)
      structParts.add('triple story house');
    else
      structParts.add('${i.floors} story building');

    structParts.add('${i.rooms} bedroom${i.rooms > 1 ? "s" : ""}');
    structParts.add('${i.bathrooms} bathroom${i.bathrooms > 1 ? "s" : ""}');
    if (i.hasParking) structParts.add('covered car parking');
    if (i.hasGarden) structParts.add('lush front garden and lawn');
    if (i.hasBasement) structParts.add('basement');
    if (i.hasRoofTop) structParts.add('rooftop terrace');
    if (i.extraRooms.isNotEmpty) {
      structParts.add(i.extraRooms.take(3).join(', ').toLowerCase());
    }
    final structure = structParts.join(', ');

    // ── Location ──────────────────────────────────────────────────────────────
    final loc = (i.location != null && i.location!.isNotEmpty)
        ? i.location!.split(',').take(2).join(',').trim()
        : 'Pakistan';

    // ── Style specific ────────────────────────────────────────────────────────
    String styleDesc;
    switch (i.style.toLowerCase()) {
      case 'luxury':
        styleDesc = 'luxury grand mansion, '
            'Italian marble cladding, grand double-height entrance with columns, '
            'arched windows with gold frames, manicured garden with water fountain, '
            'premium stone and brass, sweeping driveway, palatial scale, '
            'opulent $sizeCategory facade';
        break;
      case 'minimal':
        styleDesc = 'minimalist $sizeCategory house, '
            'pure white render, clean box form, no ornamentation, '
            'thin window frames, strategic voids, '
            'natural wood accent panels, zen gravel garden, '
            'flush details, calm and serene';
        break;
      case 'colonial':
        styleDesc = 'colonial style $sizeCategory house, '
            'symmetrical brick facade, white columns, arched entrance, '
            'heritage proportions, classical detailing, '
            'ornate cornice and window treatments';
        break;
      default: // Modern
        styleDesc = 'modern contemporary $sizeCategory house exterior, '
            'clean geometric lines, flat or low-pitched roof, '
            'large floor-to-ceiling glass windows, '
            'white and grey concrete facade, '
            'wide cantilever balcony with glass railing, '
            'recessed LED strip lighting, open plan layout';
    }

    // ── Build final prompt ────────────────────────────────────────────────────
    final parts = <String>[
      styleDesc,
      if (plotSize.isNotEmpty) plotSize,
      if (plotTypeDesc.isNotEmpty) plotTypeDesc,
      structure,
      'located in $loc',
    ];

    final finalPrompt = parts.where((p) => p.isNotEmpty).join(', ');

    return PromptResult(
      finalPrompt: finalPrompt,
      negativePrompt: _archNegative,
      recommendedModel: 'stabilityai/stable-diffusion-2-1',
      steps: 25,
      guidance: 7.5,
      aspectRatio: '16:9',
    );
  }

  // ══════════════════════════════════════════════════════════════════════════
  // INTERIOR
  // ══════════════════════════════════════════════════════════════════════════
  static PromptResult interior({required InteriorInputs i}) {
    // ── Room description ──────────────────────────────────────────────────────
    String roomDesc;
    switch (i.roomType.toLowerCase()) {
      case 'tv lounge':
        roomDesc = 'TV lounge with large wall-mounted smart TV, '
            'comfortable L-shaped sectional sofa, '
            'entertainment unit, ambient mood lighting';
        break;
      case 'bedroom':
        roomDesc = 'master bedroom with king size bed, '
            'upholstered headboard, bedside tables, built-in wardrobe';
        break;
      case 'kitchen':
        roomDesc = 'modern kitchen with island seating, '
            'floor to ceiling cabinets, integrated appliances, '
            'pendant lights';
        break;
      case 'bathroom':
        roomDesc = 'luxury bathroom with freestanding bathtub, '
            'double vanity, backlit mirror, walk-in rain shower, marble tiles';
        break;
      case 'living room':
        roomDesc = 'living room with sofa set, coffee table, '
            'decorative shelving, feature wall, area rug';
        break;
      case 'home office':
        roomDesc = 'home office with built-in desk, monitors, '
            'bookshelf wall, ergonomic chair, task lighting';
        break;
      case 'kids room':
        roomDesc = 'kids bedroom with single bed, study desk, '
            'colorful playful decor, toy storage';
        break;
      case 'dining room':
        roomDesc = '6-seater dining room with pendant chandelier, '
            'upholstered chairs, sideboard';
        break;
      default:
        roomDesc = '${i.roomType} interior, well-furnished and decorated';
    }

    // ── Style description ─────────────────────────────────────────────────────
    String styleDesc;
    switch (i.style.toLowerCase()) {
      case 'luxury':
        styleDesc = 'luxury interior with rich jewel tones, '
            'velvet upholstery, crystal chandelier, '
            'marble floors with gold inlay, custom built-ins, '
            'gold brass hardware, floor-to-ceiling silk curtains';
        break;
      case 'minimal':
        styleDesc = 'minimalist interior with pure white walls, '
            'hidden storage, natural linen, single statement plant, '
            'diffused indirect lighting, monochromatic palette';
        break;
      case 'boho':
        styleDesc = 'bohemian interior with warm terracotta and mustard tones, '
            'rattan furniture, layered Persian rugs, '
            'macrame wall hangings, lush indoor plants, brass accents';
        break;
      case 'industrial':
        styleDesc = 'industrial loft with exposed red brick accent wall, '
            'concrete ceiling, Edison bulb pendants, '
            'dark metal pipes, reclaimed wood, leather sofa';
        break;
      case 'scandinavian':
        styleDesc = 'Scandinavian hygge interior with light blonde wood, '
            'white walls, chunky knit throws, sheepskin rugs, '
            'candles, soft warm lighting, sage green accents';
        break;
      default: // Modern
        styleDesc = 'modern contemporary interior with neutral palette, '
            'clean lined geometric furniture, statement pendant lighting, '
            'polished hardwood floors, open shelving, natural daylight';
    }

    final locPart = (i.location != null && i.location!.isNotEmpty)
        ? ', ${i.location!.split(',').first.trim()}'
        : '';

    final finalPrompt = '$roomDesc, $styleDesc$locPart';

    return PromptResult(
      finalPrompt: finalPrompt,
      negativePrompt: _interiorNegative,
      recommendedModel: 'stabilityai/stable-diffusion-xl-base-1.0',
      steps: 25,
      guidance: 7.5,
      aspectRatio: '4:3',
    );
  }

  // ─── Negative Prompts ─────────────────────────────────────────────────────
  static const String _archNegative =
      'blurry, low quality, distorted, deformed, ugly, '
      'bad proportions, cartoon, sketch, watermark, text, '
      'people, cars blocking view, interior view, '
      'unfinished, under construction, dark, underexposed';

  static const String _interiorNegative =
      'blurry, low quality, distorted, dark room, '
      'cluttered mess, dirty, bad lighting, '
      'cartoon, watermark, text, people, '
      'unrealistic scale, oversaturated';
}
