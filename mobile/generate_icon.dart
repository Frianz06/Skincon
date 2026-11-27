import 'dart:io';
import 'dart:math';
import 'package:image/image.dart' as img;

void main() {
  final size = 1024;
  final center = size ~/ 2;

  // ─── MAIN ICON (blue background + white design) ───
  final image = img.Image(width: size, height: size);
  img.fill(image, color: img.ColorRgba8(37, 99, 235, 255)); // #2563EB

  // Draw gradient overlay (darker at bottom for depth)
  for (int y = 0; y < size; y++) {
    double t = y / size;
    int darken = (t * 30).round();
    for (int x = 0; x < size; x++) {
      final p = image.getPixel(x, y);
      int r = (p.r.toInt() - darken).clamp(0, 255);
      int g = (p.g.toInt() - darken).clamp(0, 255);
      int b = (p.b.toInt() - darken).clamp(0, 255);
      image.setPixelRgba(x, y, r, g, b, 255);
    }
  }

  // ─── DRAW FILLED SHIELD ───
  // Shield: smooth shape with rounded top and pointed bottom
  void drawFilledShield(img.Image canvas, int cx, int cy, int w, int h,
      int r, int g, int b, int a) {
    int top = cy - h ~/ 2;
    int bottom = cy + h ~/ 2;
    int totalH = bottom - top;

    for (int y = top; y < bottom; y++) {
      double progress = (y - top) / totalH;
      double halfWidth;

      if (progress < 0.08) {
        // Rounded top - ease in
        double t = progress / 0.08;
        halfWidth = w / 2 * sqrt(t);
      } else if (progress < 0.55) {
        // Full width body
        halfWidth = w / 2.0;
      } else {
        // Taper to point
        double t = (progress - 0.55) / 0.45;
        // Smooth curve for bottom taper
        halfWidth = w / 2.0 * (1.0 - t * t);
      }

      for (int x = (cx - halfWidth).round(); x < (cx + halfWidth).round(); x++) {
        if (x >= 0 && x < size && y >= 0 && y < size) {
          canvas.setPixelRgba(x, y, r, g, b, a);
        }
      }
    }
  }

  // Draw white filled shield
  drawFilledShield(image, center, center + 20, 520, 620, 255, 255, 255, 255);

  // Draw inner blue shield (smaller, creating a white border effect)
  drawFilledShield(image, center, center + 20, 440, 540, 37, 85, 220, 255);

  // ─── DRAW SKIN/DERMA SYMBOL ───
  // A stylized "D" with a cross/plus inside — represents Dermatology
  // Using a clean checkmark inside the shield (medical verification)

  void drawCircle(img.Image canvas, int cx, int cy, int radius,
      int r, int g, int b, int a, {bool filled = true}) {
    for (int y = cy - radius; y <= cy + radius; y++) {
      for (int x = cx - radius; x <= cx + radius; x++) {
        double dist = sqrt((x - cx) * (x - cx) + (y - cy) * (y - cy));
        if (filled ? dist <= radius : (dist >= radius - 4 && dist <= radius)) {
          if (x >= 0 && x < size && y >= 0 && y < size) {
            canvas.setPixelRgba(x, y, r, g, b, a);
          }
        }
      }
    }
  }

  void drawRoundedLine(img.Image canvas, double x1, double y1, double x2, double y2,
      int thickness, int r, int g, int b, int a) {
    double dx = x2 - x1;
    double dy = y2 - y1;
    double length = sqrt(dx * dx + dy * dy);
    int steps = length.round();
    if (steps == 0) return;
    for (int i = 0; i <= steps; i++) {
      double t = i / steps;
      int px = (x1 + dx * t).round();
      int py = (y1 + dy * t).round();
      drawCircle(canvas, px, py, thickness, r, g, b, a);
    }
  }

  // Draw a bold, clean checkmark in the center of the shield
  // Positioned slightly above center for visual balance
  int checkCenterY = center + 5;

  // Checkmark stroke — thick and confident
  drawRoundedLine(image,
      center - 120, checkCenterY + 10.0,     // start left
      center - 30, checkCenterY + 100.0,      // bottom of check
      14, 255, 255, 255, 255);

  drawRoundedLine(image,
      center - 30, checkCenterY + 100.0,      // bottom of check
      center + 140, checkCenterY - 80.0,      // end right-up
      14, 255, 255, 255, 255);

  // ─── DRAW SMALL SKIN CELL DOTS (derma motif) ───
  // Three small dots above the checkmark to suggest skin cells
  drawCircle(image, center - 60, checkCenterY - 100, 10, 255, 255, 255, 180);
  drawCircle(image, center + 10, checkCenterY - 130, 7, 255, 255, 255, 140);
  drawCircle(image, center + 70, checkCenterY - 105, 9, 255, 255, 255, 160);

  // Save full icon
  File('assets/images/app_icon.png').writeAsBytesSync(img.encodePng(image));

  // ─── FOREGROUND ONLY (for adaptive icon on Android 12+) ───
  final fg = img.Image(width: size, height: size);

  // White shield on transparent
  drawFilledShield(fg, center, center + 20, 520, 620, 255, 255, 255, 255);

  // Inner colored shield
  drawFilledShield(fg, center, center + 20, 440, 540, 37, 85, 220, 255);

  // Checkmark
  drawRoundedLine(fg,
      center - 120, center + 15.0,
      center - 30, center + 105.0,
      14, 255, 255, 255, 255);
  drawRoundedLine(fg,
      center - 30, center + 105.0,
      center + 140, center - 75.0,
      14, 255, 255, 255, 255);

  // Skin dots
  drawCircle(fg, center - 60, center - 95, 10, 255, 255, 255, 180);
  drawCircle(fg, center + 10, center - 125, 7, 255, 255, 255, 140);
  drawCircle(fg, center + 70, center - 100, 9, 255, 255, 255, 160);

  File('assets/images/app_icon_foreground.png')
      .writeAsBytesSync(img.encodePng(fg));

  print('App icons generated successfully!');
}
