import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/empresa.dart';

class StorageService {
  static const String _keyEmpresas = '@lista_empresas_pagos';
  static const String _keyEliminadas = '@lista_empresas_eliminadas';

  Future<List<Empresa>> getEmpresas() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyEmpresas);
    
    final hoy = DateTime.now();
    final hoyIso = hoy.toIso8601String();
    
    final demoCompanies = [
      Empresa(id: '1', nombre: 'Logística Global', representante: 'Juan Pérez', telefono: '525512345678', correo: 'logistica@global.com', logo: 'https://cdn-icons-png.flaticon.com/128/2830/2830305.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '2', nombre: 'Cervezas Artesanales', representante: 'Ana López', telefono: '525587654321', correo: 'ventas@cervezas.com', logo: 'https://cdn-icons-png.flaticon.com/128/761/761767.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '3', nombre: 'Sistemas TechNode', representante: 'Carlos Ruiz', telefono: '525511223344', correo: 'admin@technode.com', logo: 'https://cdn-icons-png.flaticon.com/128/606/606203.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '4', nombre: 'Restaurante El Sabor', representante: 'María García', telefono: '525544332211', correo: 'contacto@elsabor.com', logo: 'https://cdn-icons-png.flaticon.com/128/1046/1046747.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '5', nombre: 'Gimnasio IronBody', representante: 'Pedro Sola', telefono: '525566778899', correo: 'gym@ironbody.com', logo: 'https://cdn-icons-png.flaticon.com/128/2964/2964514.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '6', nombre: 'Panadería Delicia', representante: 'Sofía Lara', telefono: '525599887766', correo: 'info@delicia.com', logo: 'https://cdn-icons-png.flaticon.com/128/992/992747.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '7', nombre: 'Clínica SaludPlus', representante: 'Dr. Mendez', telefono: '525533445566', correo: 'recepcion@saludplus.com', logo: 'https://cdn-icons-png.flaticon.com/128/2966/2966327.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '8', nombre: 'Boutique Elegance', representante: 'Elena Rose', telefono: '525522334455', correo: 'moda@elegance.com', logo: 'https://cdn-icons-png.flaticon.com/128/3081/3081559.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '9', nombre: 'Café Aroma', representante: 'Luis Vaca', telefono: '525512121212', correo: 'cafe@aroma.com', logo: 'https://cdn-icons-png.flaticon.com/128/3121/3121768.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '10', nombre: 'Taller Mecánico Pro', representante: 'Roberto M.', telefono: '525545454545', correo: 'taller@pro.com', logo: 'https://cdn-icons-png.flaticon.com/128/1048/1048953.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '11', nombre: 'Consultoría Estratégica', representante: 'Felipe J.', telefono: '525578787878', correo: 'consultoria@j.com', logo: 'https://cdn-icons-png.flaticon.com/128/3121/3121809.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '12', nombre: 'Agencia de Viajes Sky', representante: 'Marta S.', telefono: '525590909090', correo: 'viajes@sky.com', logo: 'https://cdn-icons-png.flaticon.com/128/201/201623.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '13', nombre: 'Supermercado Express', representante: 'Hugo T.', telefono: '525530303030', correo: 'express@super.com', logo: 'https://cdn-icons-png.flaticon.com/128/3081/3081648.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '14', nombre: 'Florería Pétalos', representante: 'Rosa L.', telefono: '525520202020', correo: 'flores@petalos.com', logo: 'https://cdn-icons-png.flaticon.com/128/616/616430.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '15', nombre: 'Inmobiliaria Home', representante: 'David K.', telefono: '525540404040', correo: 'ventas@home.com', logo: 'https://cdn-icons-png.flaticon.com/128/609/609803.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '16', nombre: 'Barbería Classic', representante: 'Oscar W.', telefono: '525550505050', correo: 'barber@classic.com', logo: 'https://cdn-icons-png.flaticon.com/128/2571/2571556.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '17', nombre: 'Tienda Mascotas Paw', representante: 'Gaby G.', telefono: '525560606060', correo: 'paw@mascotas.com', logo: 'https://cdn-icons-png.flaticon.com/128/616/616408.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '18', nombre: 'Ferretería El Clavo', representante: 'Ignacio P.', telefono: '525570707070', correo: 'ferreteria@clavo.com', logo: 'https://cdn-icons-png.flaticon.com/128/3050/3050212.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '19', nombre: 'Lavandería Clean', representante: 'Sara M.', telefono: '525580808080', correo: 'clean@lavanderia.com', logo: 'https://cdn-icons-png.flaticon.com/128/2975/2975175.png', categoria: 'Básico', estado: 'Activo', proximoPago: hoyIso, pagos: []),
      Empresa(id: '20', nombre: 'Idiomas Learn', representante: 'Kevin B.', telefono: '525591919191', correo: 'info@learn.com', logo: 'https://cdn-icons-png.flaticon.com/128/2436/2436633.png', categoria: 'Premium', estado: 'Activo', proximoPago: hoyIso, pagos: []),
    ];

    List<Empresa> currentList = [];
    if (data != null) {
      final List decoded = json.decode(data);
      currentList = decoded.map((e) => Empresa.fromMap(e)).toList();
    }

    // Combinar con demos si no existen (como en React Native)
    final existingIds = currentList.map((e) => e.id).toSet();
    final missingDemos = demoCompanies.where((demo) => !existingIds.contains(demo.id)).toList();
    
    if (missingDemos.isNotEmpty) {
      currentList.addAll(missingDemos);
      await saveEmpresas(currentList);
    }
    
    return currentList;
  }

  Future<void> saveEmpresas(List<Empresa> lista) async {
    final prefs = await SharedPreferences.getInstance();
    final String data = json.encode(lista.map((e) => e.toMap()).toList());
    await prefs.setString(_keyEmpresas, data);
  }

  Future<List<Empresa>> getEliminadas() async {
    final prefs = await SharedPreferences.getInstance();
    final String? data = prefs.getString(_keyEliminadas);
    if (data == null) return [];
    final List decoded = json.decode(data);
    return decoded.map((e) => Empresa.fromMap(e)).toList();
  }

  Future<void> saveEliminadas(List<Empresa> lista) async {
    final prefs = await SharedPreferences.getInstance();
    final String data = json.encode(lista.map((e) => e.toMap()).toList());
    await prefs.setString(_keyEliminadas, data);
  }
}
