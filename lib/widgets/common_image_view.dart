import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CommonImageView extends StatelessWidget {
  const CommonImageView({
    Key? key,
    this.imagePath,
    this.svgPath,
    this.height,
    this.width,
    this.fit,
  }) : super(key: key);

  final String? imagePath;
  final String? svgPath;
  final double? height;
  final double? width;
  final BoxFit? fit;

  @override
  Widget build(BuildContext context) {
    if (svgPath != null && svgPath!.isNotEmpty) {
      return FutureBuilder<bool>(
        future: _assetExists(svgPath!),
        builder: (context, snapshot) {
          if (snapshot.data == true) {
            return SvgPicture.asset(
              svgPath!,
              height: height,
              width: width,
              fit: fit ?? BoxFit.contain,
            );
          }
          return SizedBox(height: height, width: width);
        },
      );
    }

    if (imagePath != null && imagePath!.isNotEmpty) {
      return Image.asset(
        imagePath!,
        height: height,
        width: width,
        fit: fit,
        errorBuilder: (context, error, stackTrace) {
          return SizedBox(height: height, width: width);
        },
      );
    }

    return SizedBox(
      height: height,
      width: width,
    );
  }

  Future<bool> _assetExists(String path) async {
    try {
      await rootBundle.load(path);
      return true;
    } catch (_) {
      return false;
    }
  }
}

