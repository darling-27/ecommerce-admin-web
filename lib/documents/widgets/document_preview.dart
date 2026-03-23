import 'package:flutter/material.dart';

class DocumentPreview extends StatelessWidget {
  final String documentType;
  final String documentUrl;

  const DocumentPreview({
    super.key,
    required this.documentType,
    required this.documentUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 200,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.network(
          documentUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(
                Icons.error_outline,
                size: 64,
                color: Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }
}