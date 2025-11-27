import 'package:flutter/material.dart';
import 'package:atlas_geo_hiba/models/country.dart'; 
import 'country_detail_page.dart'; 

class CountriesPage extends StatelessWidget {
  const CountriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Country> countries = [
      Country(
        name: "France",
        capital: "Paris",
        population: "67 millions",
        area: "643 801",
        language: "Français",
        flag: "assets/france.png",
      ),
      Country(
        name: "Tunisie",
        capital: "Tunis",
        population: "12 millions",
        area: "163 610",
        language: "Arabe",
        flag: "assets/Tunisia_Big.png",
      ),
      Country(
        name: "Brésil",
        capital: "Brasília",
        population: "215 millions",
        area: "8 515 767",
        language: "Portugais",
        flag: "assets/bresil.png",
      ),
      Country(
        name: "Italie",
        capital: "Rome",
        population: "59 millions",
        area: "301 340",
        language: "Italien",
        flag: "assets/italy.png",
      ),
      Country(
        name: "Canada",
        capital: "Ottawa",
        population: "39 millions",
        area: "9 984 670",
        language: "Anglais, Français",
        flag: "assets/canada.png",
      ),
      Country(
        name: "Australie",
        capital: "Canberra",
        population: "26 millions",
        area: "7 692 024",
        language: "Anglais",
        flag: "assets/australia.png",
      ),
      Country(
        name: "Allemagne",
        capital: "Berlin",
        population: "84 millions",
        area: "357 022",
        language: "Allemand",
        flag: "assets/germany.png",
      ),
      Country(
        name: "Espagne",
        capital: "Madrid",
        population: "47 millions",
        area: "505 990",
        language: "Espagnol",
        flag: "assets/spain.png",
      ),
      Country(
        name: "Afrique du Sud",
        capital: "Pretoria",
        population: "60 millions",
        area: "1 219 090",
        language: "Afrikaans, Anglais, Zoulou, Xhosa",
        flag: "assets/south.png",
      )
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        title: const Text(
          "Liste des Pays",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF2C3E50),
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: _buildDrawer(context),
      body: _buildCountryList(countries, context),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF5B7FD8), Color(0xFF4A6FC8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.public, size: 60, color: Colors.white),
                SizedBox(height: 15),
                Text(
                  "Atlas Géographique",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "Découvrez le monde",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(vertical: 10),
              children: [
                _buildDrawerItem(
                  context,
                  icon: Icons.home_outlined,
                  title: "Accueil",
                  onTap: () {
                    Navigator.pushNamed(context, '/');
                  },
                  isSelected: false,
                ),
                _buildDrawerItem(
                  context,
                  icon: Icons.info_outline,
                  title: "À propos",
                  onTap: () {
                    Navigator.pushNamed(context, '/about');
                  },
                  isSelected: false,
                ),
                const Divider(height: 30, indent: 20, endIndent: 20),
                _buildDrawerItem(
                  context,
                  icon: Icons.exit_to_app,
                  title: "Quitter",
                  onTap: () => _showExitDialog(context),
                  isSelected: false,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    required bool isSelected,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFFE8F0FE) : Colors.transparent,
        borderRadius: BorderRadius.circular(10),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isSelected ? const Color(0xFF5B7FD8) : const Color(0xFF6C757D),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isSelected ? const Color(0xFF5B7FD8) : const Color(0xFF2C3E50),
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }

  Widget _buildCountryList(List<Country> countries, BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: countries.length,
      itemBuilder: (context, index) {
        final country = countries[index];
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: _buildFlagImage(country.flag),
            title: Text(
              country.name,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Color(0xFF2C3E50),
              ),
            ),
            trailing: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                size: 14,
                color: Color(0xFF5B7FD8),
              ),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CountryDetailPage(country: country),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildFlagImage(String flagPath) {
    return Container(
      width: 50,
      height: 50,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.grey.shade200, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Image.asset(
          flagPath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: Colors.grey.shade100,
              child: const Center(
                child: Icon(Icons.flag, size: 24, color: Colors.grey),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showExitDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          "Quitter l'application",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Color(0xFF2C3E50),
          ),
        ),
        content: const Text(
          "Voulez-vous vraiment quitter ?",
          style: TextStyle(color: Color(0xFF6C757D)),
        ),
        actions: [
          TextButton(
            child: const Text(
              "Annuler",
              style: TextStyle(color: Color(0xFF6C757D)),
            ),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF5B7FD8),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Quitter"),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}