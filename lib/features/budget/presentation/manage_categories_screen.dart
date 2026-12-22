import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'budget_providers.dart';

class ManageCategoriesScreen extends ConsumerWidget {
  const ManageCategoriesScreen({super.key});

  Future<void> _addCategory(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    var kind = 'expense';
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Category'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Category Name'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: kind,
                decoration: const InputDecoration(labelText: 'Type'),
                items: const [
                  DropdownMenuItem(value: 'expense', child: Text('Expense')),
                  DropdownMenuItem(value: 'income', child: Text('Income')),
                  DropdownMenuItem(value: 'both', child: Text('Both')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => kind = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
    final name = nameController.text;
    nameController.dispose();
    if (saved != true || name.trim().isEmpty) return;

    await ref.read(budgetRepositoryProvider)?.saveCategory(
          name: name,
          kind: kind,
        );
  }

  Future<void> _addPaymentMethod(BuildContext context, WidgetRef ref) async {
    final nameController = TextEditingController();
    var type = 'ewallet';
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setState) => AlertDialog(
          title: const Text('New Payment Method'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                autofocus: true,
                decoration: const InputDecoration(labelText: 'Name (e.g., GCash)'),
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<String>(
                initialValue: type,
                decoration: const InputDecoration(labelText: 'Type'),
                items: const [
                  DropdownMenuItem(value: 'cash', child: Text('Cash')),
                  DropdownMenuItem(value: 'ewallet', child: Text('E-Wallet')),
                  DropdownMenuItem(value: 'debit', child: Text('Debit Card')),
                  DropdownMenuItem(value: 'credit', child: Text('Credit Card')),
                  DropdownMenuItem(
                    value: 'bank_transfer',
                    child: Text('Bank Transfer'),
                  ),
                  DropdownMenuItem(value: 'other', child: Text('Other')),
                ],
                onChanged: (v) {
                  if (v != null) setState(() => type = v);
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
    final name = nameController.text;
    nameController.dispose();
    if (saved != true || name.trim().isEmpty) return;

    await ref.read(budgetRepositoryProvider)?.savePaymentMethod(
          name: name,
          methodType: type,
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories =
        ref.watch(allBudgetCategoriesProvider).asData?.value ?? const [];
    final methods =
        ref.watch(allPaymentMethodsProvider).asData?.value ?? const [];

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Categories & Methods'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Categories'),
              Tab(text: 'Payment Methods'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            Scaffold(
              floatingActionButton: FloatingActionButton.extended(
                onPressed: () => _addCategory(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Category'),
              ),
              body: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: categories.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (ctx, i) {
                  final cat = categories[i];
                  final archived = cat.archivedAt != null;
                  return Card(
                    child: ListTile(
                      title: Text(
                        cat.name,
                        style: archived
                            ? const TextStyle(
                                decoration: TextDecoration.lineThrough,
                              )
                            : null,
                      ),
                      subtitle: Text(
                        '${cat.kind}${archived ? ' · Archived' : ''}',
                      ),
                      trailing: PopupMenuButton<String>(
                        onSelected: (action) async {
                          final repo = ref.read(budgetRepositoryProvider);
                          if (repo == null) return;
                          try {
                            if (action == 'archive') {
                              await repo.setCategoryArchived(cat.id, !archived);
                            } else if (action == 'delete') {
                              await repo.softDeleteCategory(cat.id);
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.toString())),
                              );
                            }
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(
                            value: 'archive',
                            child: Text(archived ? 'Unarchive' : 'Archive'),
                          ),
                          const PopupMenuItem(
                            value: 'delete',
                            child: Text('Delete (if unused)'),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            Scaffold(
              floatingActionButton: FloatingActionButton.extended(
                onPressed: () => _addPaymentMethod(context, ref),
                icon: const Icon(Icons.add),
                label: const Text('Method'),
              ),
              body: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: methods.length,
                separatorBuilder: (_, _) => const SizedBox(height: 8),
                itemBuilder: (ctx, i) {
                  final pm = methods[i];
                  final archived = pm.archivedAt != null;
                  return Card(
                    child: ListTile(
                      title: Text(
                        pm.name,
                        style: archived
                            ? const TextStyle(
                                decoration: TextDecoration.lineThrough,
                              )
                            : null,
                      ),
                      subtitle: Text(
                        '${pm.methodType}${archived ? ' · Archived' : ''}',
                      ),
                      trailing: IconButton(
                        tooltip: archived ? 'Unarchive' : 'Archive',
                        icon: Icon(
                          archived
                              ? Icons.unarchive_outlined
                              : Icons.archive_outlined,
                        ),
                        onPressed: () => ref
                            .read(budgetRepositoryProvider)
                            ?.setPaymentMethodArchived(pm.id, !archived),
                      ),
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
}
