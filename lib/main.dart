import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Thème global de l'application
      theme: ThemeData(
        // Couleur primaire pour le background
        primaryColor: Colors.deepOrange,
        // Style du texte pour le body
        textTheme: const TextTheme(
          bodyLarge: TextStyle(
            fontSize: 24,
            color: Colors.teal, // Couleur du texte en teal
          ),
        ),
        // Couleur de l'AppBar
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      home: Scaffold(
        // AppBar avec titre
        appBar: AppBar(
          title: const Text('Acceuil'),
          backgroundColor: Colors.teal,
        ),
        // Drawer vraiment responsive
        drawer: Drawer(
          width: MediaQuery.of(context).size.width < 600 
              ? MediaQuery.of(context).size.width * 0.6  // Mobile: 60%
              : MediaQuery.of(context).size.width * 0.2, // Desktop: 20%
          backgroundColor: Colors.white,
          elevation: 8,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
            ),
          ),
          child: Column(
            children: [
              // Header simple
              Container(
                height: 80,
                padding: const EdgeInsets.all(16),
                child: const Row(
                  children: [
                    Icon(Icons.menu, color: Colors.teal, size: 24),
                    SizedBox(width: 12),
                    Text(
                      'Menu',
                      style: TextStyle(
                        color: Colors.teal,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              // Menu items avec scroll
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  children: [
                    // Section Banking
                    _buildSectionTitle('Banking', context),
                    _buildMenuItem(
                      icon: Icons.dashboard_outlined,
                      title: 'Dashboard',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.history_outlined,
                      title: 'History',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.analytics_outlined,
                      title: 'Analysis',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.swap_horiz_outlined,
                      title: 'Finances',
                      isSelected: true,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    const SizedBox(height: 10),
                    // Section Services
                    _buildSectionTitle('Services', context),
                    _buildMenuItem(
                      icon: Icons.message_outlined,
                      title: 'Messages',
                      isSelected: false,
                      badge: '9',
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.folder_outlined,
                      title: 'Documents',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.grid_view_outlined,
                      title: 'Products',
                      isSelected: true,
                      iconColor: Colors.green,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    const SizedBox(height: 10),
                    // Section Other
                    _buildSectionTitle('Other', context),
                    _buildMenuItem(
                      icon: Icons.help_outline,
                      title: 'Help',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                    _buildMenuItem(
                      icon: Icons.settings_outlined,
                      title: 'Settings',
                      isSelected: false,
                      onTap: () => Navigator.pop(context),
                      context: context,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        // Body responsive avec background blanc et texte centré
        body: Container(
          color: Colors.white, // Background blanc
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(MediaQuery.of(context).size.width < 600 ? 16 : 32),
          child: Text(
                'Le menu est organisé en boxes',
                style: TextStyle(
                  fontSize: MediaQuery.of(context).size.width < 600 ? 18 : 24,
                  color: Colors.teal,
                  fontWeight: FontWeight.w500,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Méthode pour créer les titres de section responsive
  Widget _buildSectionTitle(String title, BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        MediaQuery.of(context).size.width < 600 ? 12 : 16, 
        8, 
        MediaQuery.of(context).size.width < 600 ? 12 : 16, 
        4
      ),
      child: Text(
        title,
        style: TextStyle(
          fontSize: MediaQuery.of(context).size.width < 600 ? 12 : 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[600],
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  // Méthode pour créer les éléments du menu responsive
  Widget _buildMenuItem({
    required IconData icon,
    required String title,
    required bool isSelected,
    String? badge,
    Color? iconColor,
    required VoidCallback onTap,
    required BuildContext context,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width < 600 ? 8 : 12, 
        vertical: 0.5
      ),
      decoration: BoxDecoration(
        color: isSelected ? Colors.teal[50] : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      child: ListTile(
        dense: true,
        minLeadingWidth: 20,
        leading: Icon(
          icon,
          color: iconColor ?? (isSelected ? Colors.teal[600] : Colors.grey[600]),
          size: 18,
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? Colors.teal[700] : Colors.grey[800],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            fontSize: 14,
          ),
        ),
        trailing: badge != null
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.red[500],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              )
            : null,
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
