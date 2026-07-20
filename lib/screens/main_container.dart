import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'panel_screen.dart';
import 'empresas_screen.dart';
import 'anadir_cliente_screen.dart';
import 'recuperar_empresas_screen.dart';
import 'perfil_screen.dart';
import '../models/empresa.dart';
import '../services/storage_service.dart';
import '../theme/app_styles.dart';

class MainContainer extends StatefulWidget {
  const MainContainer({super.key});
  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _idx = 1;
  List<Empresa> _emps = [];
  List<Empresa> _del = [];
  final StorageService _storage = StorageService();

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final res = await _storage.getEmpresas();
    final del = await _storage.getEliminadas();
    setState(() {
      _emps = res;
      _del = del;
    });
  }

  Future<void> _save() async {
    await _storage.saveEmpresas(_emps);
    await _storage.saveEliminadas(_del);
  }

  void _onAgregar(Empresa e) {
    setState(() {
      _emps.add(e);
      _idx = 1;
    });
    _save();
  }

  void _onDelete(Empresa e) {
    setState(() {
      _emps.removeWhere((x) => x.id == e.id);
      _del.add(e);
    });
    _save();
  }

  void _onUpdate(Empresa e) {
    setState(() {
      int i = _emps.indexWhere((x) => x.id == e.id);
      if (i != -1) _emps[i] = e;
    });
    _save();
  }

  void _onRestaurar(Empresa e) {
    setState(() {
      _del.removeWhere((x) => x.id == e.id);
      _emps.add(e);
    });
    _save();
  }

  void _onVaciarPapelera() {
    setState(() {
      _del.clear();
    });
    _save();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _idx,
        children: [
          PanelScreen(listaEmpresas: _emps),
          EmpresasScreen(
            listaEmpresas: _emps, 
            onDelete: _onDelete, 
            onUpdate: _onUpdate,
            onAddPressed: () => setState(() => _idx = 2),
          ),
          AnadirClienteScreen(onAgregar: _onAgregar),
          RecuperarEmpresasScreen(eliminadas: _del, onRestaurar: _onRestaurar, onVaciar: _onVaciarPapelera),
          const PerfilScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        height: 100,
        padding: const EdgeInsets.only(bottom: 20),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(35)),
          boxShadow: [
            BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, -5))
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _tab(LucideIcons.layout_dashboard, 'Panel', 0),
            _tab(LucideIcons.briefcase, 'Empresas', 1),
            _tab(LucideIcons.building_2, 'Añadir', 2),
            _tab(LucideIcons.trash_2, 'Papelera', 3),
            _tab(LucideIcons.user, 'Perfil', 4),
          ],
        ),
      ),
    );
  }

  Widget _tab(IconData icon, String label, int index) {
    bool active = _idx == index;
    return GestureDetector(
      onTap: () => setState(() => _idx = index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: active ? AppStyles.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
              boxShadow: active ? [
                BoxShadow(color: AppStyles.primary.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 6))
              ] : [],
            ),
            child: Icon(
              icon, 
              color: active ? Colors.white : const Color(0xFF94A3B8), 
              size: 22,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label, 
            style: TextStyle(
              color: active ? AppStyles.primary : const Color(0xFF94A3B8), 
              fontSize: 9, 
              fontWeight: active ? FontWeight.w800 : FontWeight.w600
            )
          ),
        ],
      ),
    );
  }
}
