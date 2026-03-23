import 'package:flutter/material.dart';
import 'widgets/document_preview.dart';
import 'widgets/approve_reject_buttons.dart';

class Document {
  final String id;
  final String riderId;
  final String riderName;
  final String type;
  final String status;
  final String uploadDate;

  Document({
    required this.id,
    required this.riderId,
    required this.riderName,
    required this.type,
    required this.status,
    required this.uploadDate,
  });
}

class DocumentVerificationScreen extends StatefulWidget {
  const DocumentVerificationScreen({super.key});

  @override
  State<DocumentVerificationScreen> createState() => _DocumentVerificationScreenState();
}

class _DocumentVerificationScreenState extends State<DocumentVerificationScreen> {
  final List<Document> _documents = [
    Document(
      id: 'DOC-001',
      riderId: 'R001',
      riderName: 'John Smith',
      type: 'Driver License',
      status: 'pending',
      uploadDate: '2023-06-10',
    ),
    Document(
      id: 'DOC-002',
      riderId: 'R002',
      riderName: 'Emma Johnson',
      type: 'Insurance',
      status: 'verified',
      uploadDate: '2023-06-08',
    ),
    Document(
      id: 'DOC-003',
      riderId: 'R003',
      riderName: 'Michael Brown',
      type: 'Vehicle Registration',
      status: 'rejected',
      uploadDate: '2023-06-05',
    ),
    Document(
      id: 'DOC-004',
      riderId: 'R004',
      riderName: 'Sarah Davis',
      type: 'ID Card',
      status: 'pending',
      uploadDate: '2023-06-12',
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
            TextField(
              decoration: InputDecoration(
                hintText: 'Search documents...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: _documents.length,
                itemBuilder: (context, index) {
                  final document = _documents[index];
                  if (document.status != 'pending') {
                    // Skip non-pending documents
                    return Container();
                  }
                  
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ExpansionTile(
                      title: Row(
                        children: [
                          Text(
                            document.type,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '(${document.riderName})',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      subtitle: Text('Rider ID: ${document.riderId} • Uploaded: ${document.uploadDate}'),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DocumentPreview(
                                documentType: document.type,
                                documentUrl: 'https://via.placeholder.com/300x200.png?text=${document.type}',
                              ),
                              const SizedBox(height: 16),
                              ApproveRejectButtons(
                                onApprove: () {
                                  _approveDocument(context, document);
                                },
                                onReject: () {
                                  _rejectDocument(context, document);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _approveDocument(BuildContext context, Document document) {
    // Show approval confirmation dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Approve Document'),
        content: Text('Are you sure you want to approve ${document.type} for ${document.riderName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Update document status
              setState(() {
                final docIndex = _documents.indexWhere((d) => d.id == document.id);
                if (docIndex != -1) {
                  _documents[docIndex] = Document(
                    id: document.id,
                    riderId: document.riderId,
                    riderName: document.riderName,
                    type: document.type,
                    status: 'verified',
                    uploadDate: document.uploadDate,
                  );
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${document.type} approved for ${document.riderName}'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Approve'),
          ),
        ],
      ),
    );
  }

  void _rejectDocument(BuildContext context, Document document) {
    final TextEditingController reasonController = TextEditingController();
    
    // Show rejection dialog with reason
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Reject Document'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Reason for rejecting ${document.type} from ${document.riderName}:'),
            const SizedBox(height: 16),
            TextField(
              controller: reasonController,
              maxLines: 3,
              decoration: const InputDecoration(
                hintText: 'Enter rejection reason...',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // Update document status
              setState(() {
                final docIndex = _documents.indexWhere((d) => d.id == document.id);
                if (docIndex != -1) {
                  _documents[docIndex] = Document(
                    id: document.id,
                    riderId: document.riderId,
                    riderName: document.riderName,
                    type: document.type,
                    status: 'rejected',
                    uploadDate: document.uploadDate,
                  );
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${document.type} rejected for ${document.riderName}. Reason: ${reasonController.text}'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            child: const Text('Reject'),
          ),
        ],
      ),
    );
  }
}