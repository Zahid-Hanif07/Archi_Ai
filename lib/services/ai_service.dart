import 'dart:convert';
import 'dart:typed_data';
import 'package:http/http.dart' as http;

// ─────────────────────────────────────────────────────────────────────────────
// ⚠️  APNA TOKEN YAHAN LAGAO
// ─────────────────────────────────────────────────────────────────────────────

// ─── ONLY NEW URL — Purana band ho gaya (410) ────────────────────────────────
const String _hfUrl = 'https://router.huggingface.co/hf-inference/models';

// ─── Models jo router par AVAILABLE hain (404 nahi dete) ─────────────────────
// Architecture
const String _archModel = 'black-forest-labs/FLUX.1-schnell';
const String _archBackup = 'stabilityai/stable-diffusion-xl-base-1.0';

// Interior
const String _interiorModel = 'black-forest-labs/FLUX.1-schnell';
const String _interiorBackup = 'stabilityai/stable-diffusion-xl-base-1.0';

// ─────────────────────────────────────────────────────────────────────────────
class AiImageResult {
  const AiImageResult({
    required this.success,
    required this.imageBytes,
    this.error,
  });
  final bool success;
  final List<Uint8List> imageBytes;
  final String? error;

  factory AiImageResult.ok(List<Uint8List> imgs) =>
      AiImageResult(success: true, imageBytes: imgs);
  factory AiImageResult.fail(String msg) =>
      AiImageResult(success: false, imageBytes: [], error: msg);

  List<String> get base64List =>
      imageBytes.map((b) => base64Encode(b)).toList();
}

// ─────────────────────────────────────────────────────────────────────────────
class HuggingFaceService {
  HuggingFaceService._();

  // ── Architecture ────────────────────────────────────────────────────────────
  static Future<AiImageResult> generateArchitectureWithBackup({
    required String prompt,
    required String negativePrompt,
    int count = 3,
  }) async {
    final p = 'photorealistic 3D architectural render, exterior house view, '
        '$prompt, hyperrealistic, 8k resolution, '
        'cinematic lighting, professional architectural photography, '
        'award winning design';

    // Try main model
    print('[AI] Arch main: $_archModel');
    var result = await _generate(
        model: _archModel, prompt: p, count: count, isFlux: true);
    if (result.success) return result;

    // Try backup
    print('[AI] Arch backup: $_archBackup');
    result = await _generate(
        model: _archBackup, prompt: p, count: count, isFlux: false);
    if (result.success) return result;

    return AiImageResult.fail(
      'Design generate nahi hui.\n'
      'Token check karo:\n'
      'HF → Settings → Access Tokens\n'
      '"Inference Providers" ON karo.',
    );
  }

  // ── Interior ─────────────────────────────────────────────────────────────────
  static Future<AiImageResult> generateInteriorWithBackup({
    required String prompt,
    required String negativePrompt,
    int count = 3,
  }) async {
    final p = 'photorealistic interior design photography, '
        'ultra detailed room, $prompt, '
        '8k resolution, perfect lighting, architectural digest quality';

    print('[AI] Interior main: $_interiorModel');
    var result = await _generate(
        model: _interiorModel, prompt: p, count: count, isFlux: true);
    if (result.success) return result;

    print('[AI] Interior backup: $_interiorBackup');
    result = await _generate(
        model: _interiorBackup, prompt: p, count: count, isFlux: false);
    if (result.success) return result;

    return AiImageResult.fail('Interior design generate nahi hui.');
  }

  // ── Core generate ────────────────────────────────────────────────────────────
  static Future<AiImageResult> _generate({
    required String model,
    required String prompt,
    required int count,
    required bool isFlux,
  }) async {
    final List<Uint8List> images = [];

    for (int i = 0; i < count; i++) {
      final seed = (42 + i * 777) % 2147483647;
      print('[AI] Image ${i + 1}/$count...');

      final bytes = await _call(
        model: model,
        prompt: prompt,
        seed: seed,
        isFlux: isFlux,
      );

      if (bytes != null && bytes.length > 1000) {
        images.add(bytes);
        print('[AI] ✅ Image ${i + 1} — ${bytes.length} bytes');
      } else {
        print('[AI] ❌ Image ${i + 1} failed');
      }

      if (i < count - 1) await Future.delayed(const Duration(seconds: 3));
    }

    if (images.isEmpty) return AiImageResult.fail('No images from $model');
    return AiImageResult.ok(images);
  }

  // ── Single call — ONLY new URL ────────────────────────────────────────────────
  static Future<Uint8List?> _call({
    required String model,
    required String prompt,
    required int seed,
    required bool isFlux,
    int attempt = 0,
  }) async {
    if (attempt >= 3) return null;

    final url = Uri.parse('$_hfUrl/$model');

    // FLUX.1-schnell aur SDXL ke alag parameters hain
    final Map<String, dynamic> body = isFlux
        ? {
            'inputs': prompt,
            'parameters': {
              'num_inference_steps': 4, // FLUX sirf 4 steps mein kaam karta hai
              'seed': seed,
            },
          }
        : {
            'inputs': prompt,
            'parameters': {
              'negative_prompt':
                  'blurry, low quality, distorted, cartoon, watermark',
              'num_inference_steps': 20,
              'guidance_scale': 7.5,
              'seed': seed,
            },
          };

    try {
      print('[AI] POST $url');

      final response = await http
          .post(
            url,
            headers: {
              'Authorization': 'Bearer $_hfToken',
              'Content-Type': 'application/json',
              'x-wait-for-model': 'true',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 180));

      print('[AI] ${response.statusCode} | '
          'CT: ${response.headers['content-type']} | '
          'Size: ${response.bodyBytes.length}');

      // ✅ Success — image milgayi
      if (response.statusCode == 200 && response.bodyBytes.length > 1000) {
        return response.bodyBytes;
      }

      // Model load ho raha hai (503)
      if (response.statusCode == 503) {
        int w = 25;
        try {
          w = ((jsonDecode(response.body)['estimated_time'] as num?) ?? 25)
                  .toInt() +
              5;
        } catch (_) {}
        print('[AI] 503 — Model loading, wait ${w}s...');
        await Future.delayed(Duration(seconds: w));
        return _call(
            model: model,
            prompt: prompt,
            seed: seed,
            isFlux: isFlux,
            attempt: attempt + 1);
      }

      // Rate limit (429)
      if (response.statusCode == 429) {
        print('[AI] 429 — Rate limit, wait 30s...');
        await Future.delayed(const Duration(seconds: 30));
        return _call(
            model: model,
            prompt: prompt,
            seed: seed,
            isFlux: isFlux,
            attempt: attempt + 1);
      }

      // Token galat (401)
      if (response.statusCode == 401) {
        print('[AI] ❌ 401 — TOKEN GALAT!');
        print('[AI] HuggingFace → Settings → Access Tokens check karo');
        return null;
      }

      // Permission nahi (403)
      if (response.statusCode == 403) {
        print('[AI] ❌ 403 — "Inference Providers" permission ON karo!');
        print(
            '[AI] HuggingFace → Settings → Access Tokens → Edit → Inference Providers ✓');
        return null;
      }

      // Model 404
      if (response.statusCode == 404) {
        print('[AI] ❌ 404 — Model router par available nahi: $model');
        return null;
      }

      print(
          '[AI] Error ${response.statusCode}: ${response.body.substring(0, response.body.length.clamp(0, 200))}');
      return null;
    } on Exception catch (e) {
      print('[AI] Exception: $e');
      if (attempt < 2) {
        await Future.delayed(const Duration(seconds: 8));
        return _call(
            model: model,
            prompt: prompt,
            seed: seed,
            isFlux: isFlux,
            attempt: attempt + 1);
      }
      return null;
    }
  }
}
