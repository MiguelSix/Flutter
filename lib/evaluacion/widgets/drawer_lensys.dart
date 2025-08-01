// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:lensysapp/custom/appcolors.dart';
import 'package:lensysapp/evaluacion/screens/dashboard_screen.dart';
import 'package:lensysapp/evaluacion/screens/empresas_screen.dart';
import 'package:lensysapp/evaluacion/screens/tablas_screen.dart';
import 'package:lensysapp/perfil.dart';
import 'package:lensysapp/auth/loader.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../screens/detalles_evaluacion.dart';
import '../screens/historial_screen.dart';

class DrawerLensys extends StatelessWidget {
  const DrawerLensys({super.key});

  Future<Map<String, dynamic>> _getUserData() async {
    final user = Supabase.instance.client.auth.currentUser;
    if (user == null) return {'nombre': 'Usuario', 'foto_url': null};
    final data = await Supabase.instance.client
        .from('usuarios')
        .select('nombre, foto_url')
        .eq('id', user.id)
        .single();
    return {
      'nombre': data['nombre'] ?? 'Usuario',
      'foto_url': data['foto_url'],
    };
  }

  @override
  Widget build(BuildContext context) {
    final user = Supabase.instance.client.auth.currentUser;
    final userEmail = user?.email ?? 'usuario@ejemplo.com';
    final textSizeProvider = Provider.of<TextSizeProvider>(context);
    final double scaleFactor = textSizeProvider.fontSize / 14.0;

    return Drawer(
      child: Container(
        color: Theme.of(context).scaffoldBackgroundColor,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            FutureBuilder<Map<String, dynamic>>(
              future: _getUserData(),
              builder: (context, snapshot) {
                final nombre = snapshot.data?['nombre'] ?? 'Usuario';
                final fotoUrl = snapshot.data?['foto_url'];
                return UserAccountsDrawerHeader(
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                  ),
                  accountName: Text(
                    nombre,
                    style: TextStyle(
                      fontSize: 18 * scaleFactor,
                    color: AppColors.white,
                    ),
                  ),
                  accountEmail: Text(
                    userEmail,
                    style: TextStyle(
                      fontSize: 14 * scaleFactor,
                    color: AppColors.white.withOpacity(0.8),
                    ),
                  ),
                  currentAccountPicture: (fotoUrl != null && fotoUrl.isNotEmpty)
                      ? CircleAvatar(backgroundImage: NetworkImage(fotoUrl), radius: 30 * scaleFactor)
                      : CircleAvatar(
                          backgroundColor: AppColors.white,
                          radius: 30 * scaleFactor,
                          child: Icon(
                            Icons.person,
                            size: 40 * scaleFactor,
                            color: AppColors.primary,
                          ),
                        ),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.home, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Inicio", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const EmpresasScreen()),
                  (route) => false,
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.table_chart, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Resultados", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TablasDimensionScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.insert_chart, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Detalle Evaluación", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DetallesEvaluacionScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.history, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Historial", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const HistorialScreen(empresas: [], empresasHistorial: [],)),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.manage_accounts, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Ajustes y Perfil", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PerfilScreen()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.dashboard, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Dashboard", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DashboardScreen()),
                );
              },
            ),
            const Divider(),
            ListTile(
              leading: Icon(Icons.chat, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text("Chat", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () {
                Navigator.of(context).pop();
                // Si tienes un drawer principal, puedes abrirlo aquí si es necesario
              },
            ),
            const Divider(),
            // Selector de tamaño de letra
            ListTile(
              leading: Icon(Icons.text_fields, color: AppColors.primary, size: 24 * scaleFactor),
              title: Text('Letra', style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              trailing: DropdownButton<double>(
                value: textSizeProvider.fontSize,
                iconSize: 24 * scaleFactor,
                items: [
                  DropdownMenuItem(value: 12.0, child: Text('CH', style: TextStyle(fontSize: 12 * scaleFactor))),
                  DropdownMenuItem(value: 14.0, child: Text('M', style: TextStyle(fontSize: 14 * scaleFactor))),
                  DropdownMenuItem(value: 16.0, child: Text('G', style: TextStyle(fontSize: 16 * scaleFactor))),
                ],
                onChanged: (size) {
                  if (size != null) {
                    textSizeProvider.setOption(size == 12.0
                        ? TextSizeOption.ch
                        : size == 14.0
                            ? TextSizeOption.m
                            : TextSizeOption.g);
                  }
                },
              ),
            ),
            const Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red, size: 24 * scaleFactor),
              title: Text("Cerrar sesión", style: TextStyle(fontSize: 14 * scaleFactor, color: AppColors.primary)),
              onTap: () async {
                await Supabase.instance.client.auth.signOut();
                Navigator.pushAndRemoveUntil(
                  // ignore: use_build_context_synchronously
                  context,
                  MaterialPageRoute(builder: (_) => const LoaderScreen()),
                  (route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}