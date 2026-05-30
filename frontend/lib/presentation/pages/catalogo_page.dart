// lib/presentation/pages/catalogo_page.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../viewmodels/producto_viewmodel.dart';
import '../viewmodels/producto_state.dart';
import '../widgets/nav_drawer.dart';

class CatalogoPage extends StatefulWidget {
  const CatalogoPage({super.key});

  @override
  State<CatalogoPage> createState() => _CatalogoPageState();
}

class _CatalogoPageState extends State<CatalogoPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductoViewModel>().cargarProductos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<ProductoViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Catálogo de Productos'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      drawer: const NavDrawer(),
      body: _buildBody(vm),
    );
  }

  Widget _buildBody(ProductoViewModel vm) {
    switch (vm.state.status) {
      case ProductoStatus.loading:
        return const Center(child: CircularProgressIndicator());

      case ProductoStatus.error:
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: Colors.red),
              const SizedBox(height: 8),
              Text(vm.state.errorMessage),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => vm.cargarProductos(),
                child: const Text('Reintentar'),
              ),
            ],
          ),
        );

      case ProductoStatus.success:
        if (vm.state.productos.isEmpty) {
          return const Center(child: Text('No hay productos disponibles.'));
        }
        return ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          itemCount: vm.state.productos.length,
          separatorBuilder: (_, __) => const SizedBox(height: 6),
          itemBuilder: (ctx, i) {
            final p = vm.state.productos[i];
            return Card(
              elevation: 2,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.indigo,
                  child: Text(
                    p.nombre[0].toUpperCase(),
                    style: const TextStyle(color: Colors.white),
                  ),
                ),
                title: Text(
                  p.nombre,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${p.categoria} | Código: ${p.codigo} | Stock: ${p.stock}',
                ),
                trailing: Text(
                  'S/ ${p.precio.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.indigo,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            );
          },
        );

      default:
        return const SizedBox.shrink();
    }
  }
}
