import 'package:flutter/material.dart';
import 'main.dart'; // Import main.dart untuk memanggil data Pokemon dan fungsi warna

// ----------------------------------------------------
// HOMESCREEN
// ----------------------------------------------------
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Pokemon> displayedPokemon = [];
  final TextEditingController searchController = TextEditingController();
  String selectedType = 'All';

  final List<String> filterTypes = [
    'All', 'Fire', 'Water', 'Grass', 'Electric', 'Ghost', 'Dragon', 'Normal', 'Fighting', 'Psychic', 'Rock'
  ];

  @override
  void initState() {
    super.initState();
    displayedPokemon = masterPokemonList;
  }

  void filterData() {
    String query = searchController.text.toLowerCase();
    setState(() {
      displayedPokemon = masterPokemonList.where((p) {
        final matchName = p.name.toLowerCase().contains(query);
        final matchType = selectedType == 'All' || p.type.contains(selectedType);
        return matchName && matchType;
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final primaryColor = Theme.of(context).primaryColor;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        title: const Text('PokeData', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5)),
        centerTitle: true,
        backgroundColor: isDark ? Colors.grey[900] : primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
            },
          )
        ],
      ),
      body: Column(
        children: [
          Container(
            color: bgColor,
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              children: [
                TextField(
                  controller: searchController,
                  onChanged: (value) => filterData(),
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                  decoration: InputDecoration(
                    hintText: 'Search Pokémon...',
                    hintStyle: TextStyle(color: Colors.grey[500]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[500]),
                    filled: true,
                    fillColor: isDark ? Colors.grey[800] : Colors.grey[200],
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 0),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 35,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: filterTypes.length,
                    itemBuilder: (context, index) {
                      final type = filterTypes[index];
                      final isSelected = type == selectedType;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8),
                        child: ChoiceChip(
                          label: Text(type),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              selectedType = type;
                              filterData();
                            });
                          },
                          backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                          selectedColor: primaryColor,
                          labelStyle: TextStyle(
                            color: isSelected ? Colors.white : (isDark ? Colors.grey[300] : Colors.grey[700]),
                            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                          ),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20), side: BorderSide.none),
                          showCheckmark: false,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: displayedPokemon.isEmpty
                ? Center(child: Text('Data tidak ditemukan.', style: TextStyle(color: isDark ? Colors.white : Colors.black)))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 0.72,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemCount: displayedPokemon.length,
                    itemBuilder: (context, index) {
                      final p = displayedPokemon[index];
                      return GestureDetector(
                        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailScreen(pokemon: p))),
                        child: Container(
                          decoration: BoxDecoration(
                            color: isDark ? Colors.grey[800] : Colors.grey[200],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: Stack(
                                  fit: StackFit.expand, // Supaya gambar memenuhi Grid Card
                                  children: [
                                    // MENGGUNAKAN IMAGE.ASSET DAN BOXFIT.COVER
                                    Image.asset(p.imageUrl, fit: BoxFit.cover),
                                    Positioned(
                                      top: 10,
                                      left: 10,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: isDark ? Colors.black54 : Colors.white70, // Background tipis biar ID kebaca
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: Text(p.id, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: isDark ? Colors.white : Colors.black)),
                                      ),
                                    ),
                                    Positioned(
                                      bottom: 8,
                                      left: 8,
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: p.typeList.map((t) => Container(
                                          margin: const EdgeInsets.only(top: 4),
                                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(color: getTypeColor(t), borderRadius: BorderRadius.circular(4)),
                                          child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
                                        )).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                color: primaryColor,
                                padding: const EdgeInsets.symmetric(vertical: 12),
                                child: Center(
                                  child: Text(p.name, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// DETAIL SCREEN 
// ----------------------------------------------------
class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;
  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final primaryColor = Theme.of(context).primaryColor;
    
    final boxBgColor = isDark ? Colors.grey[800]! : Colors.grey[300]!; 
    final textColor = isDark ? Colors.white : Colors.black87;
    final subTextColor = isDark ? Colors.grey[400]! : Colors.black54;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Gambar Pokemon (Box Abu-abu, Full Cover)
            Container(
              height: 260,
              width: double.infinity,
              decoration: BoxDecoration(
                color: boxBgColor,
                borderRadius: BorderRadius.circular(24),
              ),
              clipBehavior: Clip.antiAlias, // Penting agar ujung gambar terpotong bulat
              child: Hero(
                tag: pokemon.imageUrl,
                // MENGGUNAKAN IMAGE.ASSET DAN BOXFIT.COVER
                child: Image.asset(pokemon.imageUrl, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 20),

            // 2. Baris Judul & Badge Tipe
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // NAMA POKEMON CAPITAL DAN BOLD
                      Text(pokemon.name.toUpperCase(), style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor)),
                      const SizedBox(height: 4),
                      Text(pokemon.id, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: textColor)),
                    ],
                  ),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: pokemon.typeList.map((t) => Container(
                    margin: const EdgeInsets.only(bottom: 6),
                    width: 90, 
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: getTypeColor(t), 
                      borderRadius: BorderRadius.circular(20), 
                    ),
                    child: Center(
                      child: Text(t, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                  )).toList(),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // 3. Grid Tengah (Description & Stats dengan Header Capital & Bold)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Kotak Kiri: Description 
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: boxBgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      clipBehavior: Clip.antiAlias, 
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            color: primaryColor, 
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: const Text('DESCRIPTION', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Center(
                                child: Text(pokemon.description, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, height: 1.5, color: textColor)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  
                  // Kotak Kanan: Stats 
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: boxBgColor,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            color: primaryColor, 
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            child: const Text('STATS', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold)),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 12.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: pokemon.stats.entries.map((e) => Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 3),
                                  child: Row(
                                    children: [
                                      SizedBox(
                                        width: 32, 
                                        child: Text(e.key, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: subTextColor))
                                      ),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(10),
                                          child: LinearProgressIndicator(
                                            value: e.value / 160,
                                            backgroundColor: isDark ? Colors.grey[600] : Colors.grey[400],
                                            color: primaryColor, 
                                            minHeight: 5,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                )).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // 4. Grid Bawah (Combat Info & Strategy Box Lebar dengan Header)
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: boxBgColor, 
                borderRadius: BorderRadius.circular(24)
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  // HEADER BARU SEPERTI STATS & DESCRIPTION
                  Container(
                    color: primaryColor,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text('COMBAT INFO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                        Text('STRATEGY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14)),
                      ],
                    ),
                  ),
                  // ISI KONTEN
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Kolom Combat Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Ability:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor)),
                              Text(pokemon.ability, style: TextStyle(fontSize: 12, color: subTextColor)),
                              const SizedBox(height: 12),
                              Text('Weakness:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor)),
                              Text(pokemon.weakness, style: TextStyle(fontSize: 12, color: subTextColor)),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Kolom Strategy
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Role:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor)),
                              Text(pokemon.role, style: TextStyle(fontSize: 12, color: subTextColor)),
                              const SizedBox(height: 12),
                              Text('Partners:', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: textColor)),
                              Text(pokemon.partners, style: TextStyle(fontSize: 12, color: subTextColor)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}