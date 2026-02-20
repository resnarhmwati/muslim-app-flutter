import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/doa_viewmodel.dart';
import 'doa_detail.dart';

class DoaListPage extends StatefulWidget {
  const DoaListPage({super.key});

  @override
  State<DoaListPage> createState() => _DoaListPageState();
}

class _DoaListPageState extends State<DoaListPage> {
  String query = '';

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => DoaViewModel()..loadDoa(),
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F4FB),
        appBar: AppBar(
          title: const Text('Doa Harian', style: TextStyle(fontWeight: FontWeight.bold)),
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF5A189A),
          elevation: 0,
        ),
        body: Column(
          children: [
            // Search Bar
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
              ),
              child: TextField(
                onChanged: (v) => setState(() => query = v.toLowerCase()),
                decoration: const InputDecoration(
                  hintText: 'Cari doa...',
                  border: InputBorder.none,
                  icon: Icon(Icons.search, color: Color(0xFF5A189A)),
                ),
              ),
            ),
            // Content
            Expanded(
              child: Consumer<DoaViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) return const Center(child: CircularProgressIndicator());
                  if (vm.error.isNotEmpty) return Center(child: Text(vm.error, textAlign: TextAlign.center));

                  final filtered = vm.doaList.where((d) {
                    return d.doa.toLowerCase().contains(query);
                  }).toList();

                  return ListView.builder(
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final d = filtered[i];
                      return Card(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                        child: ListTile(
                          title: Text(d.doa, style: const TextStyle(fontWeight: FontWeight.w600)),
                          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DoaDetailPage(doa: d)),
                          ),
                        ),
                      );
                    },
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