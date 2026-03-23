import 'package:flutter/material.dart';

import 'document_preview_screen.dart';

class DocumentsScreen extends StatefulWidget {
  const DocumentsScreen({super.key});

  @override
  State<DocumentsScreen> createState() => _DocumentsScreenState();
}

class _DocumentsScreenState extends State<DocumentsScreen> {
  final List<Document> _documents = [
    Document(
      id: 'DOC001',
      riderName: 'John Smith',
      documentType: 'Driver License',
      status: 'pending',
      uploadDate: '2024-01-15',
      expiryDate: '2026-01-15',
    ),
    Document(
      id: 'DOC002',
      riderName: 'Emma Johnson',
      documentType: 'Vehicle Registration',
      status: 'approved',
      uploadDate: '2024-01-10',
      expiryDate: '2025-01-10',
    ),
    Document(
      id: 'DOC003',
      riderName: 'Michael Brown',
      documentType: 'Insurance Certificate',
      status: 'rejected',
      uploadDate: '2024-01-12',
      expiryDate: '2024-07-12',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Document Verification'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Pending Documents',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _documents.length,
                itemBuilder: (context, index) {
                  final document = _documents[index];
                  return _buildDocumentCard(document);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDocumentCard(Document document) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  document.riderName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(document.status).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    document.status.toUpperCase(),
                    style: TextStyle(
                      color: _getStatusColor(document.status),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  _getDocumentIcon(document.documentType),
                  size: 16,
                  color: Colors.grey,
                ),
                const SizedBox(width: 4),
                Text(
                  document.documentType,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Uploaded: ${document.uploadDate}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  'Expiry: ${document.expiryDate}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DocumentPreviewScreen(document: document),
                      ),
                    );
                  },
                  icon: const Icon(Icons.visibility, color: Colors.blue),
                  tooltip: 'View Document',
                ),
                if (document.status == 'pending') ...[
                  OutlinedButton(
                    onPressed: () => _rejectDocument(document),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                    ),
                    child: const Text('Reject'),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () => _approveDocument(document),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Approve'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _approveDocument(Document document) {
    setState(() {
      _documents[_documents.indexWhere((d) => d.id == document.id)].status = 'approved';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Document approved successfully'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _rejectDocument(Document document) {
    setState(() {
      _documents[_documents.indexWhere((d) => d.id == document.id)].status = 'rejected';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Document rejected'),
        backgroundColor: Colors.red,
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'pending':
        return Colors.orange;
      case 'approved':
        return Colors.green;
      case 'rejected':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  IconData _getDocumentIcon(String type) {
    switch (type) {
      case 'Driver License':
        return Icons.badge;
      case 'Vehicle Registration':
        return Icons.car_rental;
      case 'Insurance Certificate':
        return Icons.security;
      default:
        return Icons.description;
    }
  }
}

class Document {
  String id;
  String riderName;
  String documentType;
  String status;
  String uploadDate;
  String expiryDate;

  Document({
    required this.id,
    required this.riderName,
    required this.documentType,
    required this.status,
    required this.uploadDate,
    required this.expiryDate,
  });
}