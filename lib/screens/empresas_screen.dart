import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import '../models/empresa.dart';
import '../theme/app_styles.dart';
import '../components/empresa_card.dart';
import 'gestion_screen.dart';

class EmpresasScreen extends StatefulWidget {
  final List<Empresa> listaEmpresas;
  final Function(Empresa) onDelete;
  final Function(Empresa) onUpdate;
  final VoidCallback onAddPressed;
  const EmpresasScreen({super.key, required this.listaEmpresas, required this.onDelete, required this.onUpdate, required this.onAddPressed});

  @override
  State<EmpresasScreen> createState() => _EmpresasScreenState();
}

class _EmpresasScreenState extends State<EmpresasScreen> {
  String filtro = "";

  // Función para confirmar la eliminación (Sync con React Native)
  void _confirmarEliminacion(Empresa empresa) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        title: const Text('Mover a Papelera', style: TextStyle(fontWeight: FontWeight.w900)),
        content: Text('¿Deseas enviar a "${empresa.nombre}" a la papelera?', style: const TextStyle(fontWeight: FontWeight.w500, color: AppStyles.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx), 
            child: const Text('Cancelar', style: TextStyle(color: AppStyles.textSecondary, fontWeight: FontWeight.bold))
          ),
          TextButton(
            onPressed: () {
              widget.onDelete(empresa);
              Navigator.pop(ctx);
            }, 
            child: const Text('Mover', style: TextStyle(color: AppStyles.danger, fontWeight: FontWeight.w900))
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtradas = widget.listaEmpresas.where((e) => e.nombre.toLowerCase().contains(filtro.toLowerCase())).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('Empresas', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w900, fontSize: 24)),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: const CircleAvatar(radius: 20, backgroundImage: NetworkImage('https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100'))
          )
        ]
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24),
            child: TextField(
              onChanged: (v) => setState(() => filtro = v),
              decoration: InputDecoration(hintText: "Buscar empresa por nombre...", hintStyle: const TextStyle(color: Color(0xFF94A3B8)), prefixIcon: const Icon(LucideIcons.search, size: 20), filled: true, fillColor: const Color(0xFFF1F5F9), border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none)),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 100),
              itemCount: filtradas.length,
              itemBuilder: (context, index) {
                final emp = filtradas[index];
                return EmpresaCard(
                  empresa: emp,
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => GestionScreen(empresa: emp, onUpdate: widget.onUpdate))),
                  onDelete: () => _confirmarEliminacion(emp),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}