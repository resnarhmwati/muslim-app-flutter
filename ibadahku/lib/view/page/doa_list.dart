import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodels/doa_viewmodel.dart';
import '../../model/doa_model.dart';
import '..//widget/header.dart';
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
        backgroundColor: const Color(0xFFF6F2FF),
        body: Column(
          children: [
            const HeaderWidget(title: "Doa Harian"),

            Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                onChanged: (v) => setState(() => query = v.toLowerCase()),
                decoration: InputDecoration(
                  hintText: "Cari doa...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none),
                ),
              ),
            ),

            Expanded(
              child: Consumer<DoaViewModel>(
                builder: (context, vm, _) {
                  if (vm.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (vm.error.isNotEmpty) {
                    return Center(child: Text(vm.error));
                  }

                  final filtered = vm.doaList.where((d) {
                    return d.doa.toLowerCase().contains(query);
                  }).toList();

                  return RefreshIndicator(
                    onRefresh: vm.loadDoa,
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (context, i) {
                        final d = filtered[i];

                        return Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(
                              colors: [Color(0xFF7B2CBF), Color(0xFF9D4EDD)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.deepPurple.withOpacity(.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 6))
                            ],
                          ),
                          child: ListTile(
                            title: Text(d.doa,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold)),
                            trailing: const Icon(Icons.arrow_forward_ios,
                                color: Colors.white),
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => DoaDetailPage(doa: d)),
                            ),
                          ),
                        );
                      },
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