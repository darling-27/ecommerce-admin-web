import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/admin_controller.dart';
import '../utils/formatters.dart';

class PaymentsScreen extends StatefulWidget {
  const PaymentsScreen({super.key});

  @override
  State<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends State<PaymentsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => context.read<AdminController>().loadPayments());
  }

  Future<void> _refundFull(BuildContext context, String id, double amount) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Refund Payment'),
        content: Text('Refund full amount ${formatCurrency(amount)}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Refund')),
        ],
      ),
    );
    if (ok ?? false) {
      await context.read<AdminController>().refundPayment(id);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Payment refunded')));
    }
  }

  Future<void> _partialRefund(BuildContext context, String id, double maxAmount) async {
    final amountController = TextEditingController();
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Partial Refund'),
        content: TextField(controller: amountController, decoration: InputDecoration(labelText: 'Amount (max ${formatCurrency(maxAmount)})'), keyboardType: TextInputType.number),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          ElevatedButton(onPressed: () => Navigator.pop(context, true), child: const Text('Refund')),
        ],
      ),
    );
    if (ok ?? false) {
      final amt = double.tryParse(amountController.text) ?? 0.0;
      if (amt <= 0 || amt > maxAmount) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid amount')));
        return;
      }
      await context.read<AdminController>().partialRefund(id, amt);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Partial refund processed')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<AdminController>();
    final payments = controller.payments;
    final loading = controller.paymentsLoading;

    return Scaffold(
      appBar: AppBar(title: const Text('Payments')),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: payments.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final p = payments[index];
                return Card(
                  child: ListTile(
                    title: Text('Order ${p.orderId}'),
                    subtitle: Text('${p.method.toUpperCase()} • ${p.status}'),
                    leading: CircleAvatar(child: Text(p.currency)),
                    trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(formatCurrency(p.amount), style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(width: 8),
                      PopupMenuButton<String>(
                        onSelected: (v) async {
                          if (v == 'refund') await _refundFull(context, p.id, p.amount);
                          if (v == 'partial') await _partialRefund(context, p.id, p.amount);
                        },
                        itemBuilder: (_) => [
                          const PopupMenuItem(value: 'refund', child: Text('Full Refund')),
                          const PopupMenuItem(value: 'partial', child: Text('Partial Refund')),
                        ],
                      ),
                    ]),
                  ),
                );
              },
            ),
    );
  }
}
