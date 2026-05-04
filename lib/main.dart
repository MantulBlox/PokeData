import 'package:flutter/material.dart';
import 'menu.dart'; // Import file menu.dart

void main() {
  runApp(const PokedexApp());
}

// Global Notifier untuk mengatur Light/Dark Mode
final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(ThemeMode.light);

// 1. STRUKTUR DATA
class Pokemon {
  final String id;
  final String name;
  final String type;
  final String imageUrl;
  final String description;
  final String ability;
  final String weakness;
  final String role;
  final String partners;
  final Map<String, int> stats;

  Pokemon({
    required this.id,
    required this.name,
    required this.type,
    required this.imageUrl,
    required this.description,
    required this.ability,
    required this.weakness,
    required this.role,
    required this.partners,
    required this.stats,
  });

  List<String> get typeList => type.split(' / ');
}

// 2. FUNGSI PEWARNAAN DINAMIS BERDASARKAN TIPE
Color getTypeColor(String type) {
  switch (type.trim().toLowerCase()) {
    case 'fire': return Colors.redAccent;
    case 'water': return Colors.blueAccent;
    case 'grass': return Colors.green;
    case 'electric': return Colors.amber[700]!;
    case 'poison': return Colors.purpleAccent;
    case 'flying': return Colors.indigo[300]!;
    case 'ghost': return Colors.deepPurple;
    case 'dragon': return Colors.deepPurpleAccent;
    case 'normal': return Colors.brown[400]!;
    case 'steel': return Colors.blueGrey;
    case 'dark': return Colors.grey[800]!;
    case 'fighting': return Colors.orange[800]!;
    case 'psychic': return Colors.pinkAccent;
    case 'rock': return Colors.brown;
    case 'bug': return Colors.lightGreen;
    case 'fairy': return Colors.pinkAccent[100]!;
    default: return Colors.grey;
  }
}

// 3. DATABASE POKEMON 
final List<Pokemon> masterPokemonList = [
  Pokemon(id: '#001', name: 'Bulbasaur', type: 'Grass / Poison', imageUrl: 'assets/images/bulbasaur.png', ability: 'Overgrow', weakness: 'Fire, Ice, Flying, Psychic', role: 'Support / Tank', partners: 'Pikachu, Growlithe', description: 'Mengandalkan keseimbangan antara offense dan defense. Tanaman di punggungnya menyimpan energi matahari.', stats: {'HP': 45, 'Atk': 49, 'Def': 49, 'Sp.A': 65, 'Sp.D': 65, 'Spd': 45}),
  Pokemon(id: '#006', name: 'Charizard', type: 'Fire / Flying', imageUrl: 'assets/images/charizard.png', ability: 'Blaze', weakness: 'Rock (x4), Water, Electric', role: 'Special Attacker', partners: 'Blastoise, Jolteon', description: 'Attacker cepat dengan damage tinggi. Sangat berbahaya tapi lemah terhadap tipe Rock.', stats: {'HP': 78, 'Atk': 84, 'Def': 78, 'Sp.A': 109, 'Sp.D': 85, 'Spd': 100}),
  Pokemon(id: '#009', name: 'Blastoise', type: 'Water', imageUrl: 'assets/images/blastoise.png', ability: 'Torrent', weakness: 'Electric, Grass', role: 'Tank / Def Support', partners: 'Venusaur, Raichu', description: 'Tank kuat dengan defense tinggi. Cocok untuk bertahan lama dan menahan damage.', stats: {'HP': 79, 'Atk': 83, 'Def': 100, 'Sp.A': 85, 'Sp.D': 105, 'Spd': 78}),
  Pokemon(id: '#025', name: 'Pikachu', type: 'Electric', imageUrl: 'assets/images/pikachu.png', ability: 'Static', weakness: 'Ground', role: 'Fast Utility', partners: 'Charizard, Gyarados', description: 'Pokémon listrik cepat yang mematikan bagi tipe Water dan Flying, tapi sangat rapuh.', stats: {'HP': 35, 'Atk': 55, 'Def': 40, 'Sp.A': 50, 'Sp.D': 50, 'Spd': 90}),
  Pokemon(id: '#094', name: 'Gengar', type: 'Ghost / Poison', imageUrl: 'assets/images/gengar.png', ability: 'Cursed Body', weakness: 'Ghost, Dark, Psychic', role: 'Special Sweeper', partners: 'Snorlax, Tyranitar', description: 'Glass cannon dengan Special Attack tinggi dan kecepatan luar biasa untuk gaya hit & run.', stats: {'HP': 60, 'Atk': 65, 'Def': 60, 'Sp.A': 130, 'Sp.D': 75, 'Spd': 110}),
  Pokemon(id: '#149', name: 'Dragonite', type: 'Dragon / Flyigitng', imageUrl: 'assets/images/dragonite.png', ability: 'Inner Focus', weakness: 'Ice (x4), Rock, Fairy', role: 'All-rounder', partners: 'Heatran, Blastoise', description: 'Pseudo-legendary dengan stat tinggi di hampir semua aspek pertempuran.', stats: {'HP': 91, 'Atk': 134, 'Def': 95, 'Sp.A': 100, 'Sp.D': 100, 'Spd': 80}),
  Pokemon(id: '#143', name: 'Snorlax', type: 'Normal', imageUrl: 'assets/images/snorlax.png', ability: 'Thick Fat', weakness: 'Fighting', role: 'Tank / Wall', partners: 'Gengar, Togekiss', description: 'Tank dengan HP sangat besar. Sulit dikalahkan dan menjadi tembok pelindung tim.', stats: {'HP': 160, 'Atk': 110, 'Def': 65, 'Sp.A': 65, 'Sp.D': 110, 'Spd': 30}),
  Pokemon(id: '#133', name: 'Eevee', type: 'Normal', imageUrl: 'assets/images/eevee.png', ability: 'Adaptability', weakness: 'Fighting', role: 'Flexible Support', partners: 'Tergantung Evolusi', description: 'Sangat fleksibel dan dapat menyesuaikan kebutuhan tim karena potensi banyak evolusi.', stats: {'HP': 55, 'Atk': 55, 'Def': 50, 'Sp.A': 45, 'Sp.D': 65, 'Spd': 55}),
  Pokemon(id: '#134', name: 'Vaporeon', type: 'Water', imageUrl: 'assets/images/vaporeon.png', ability: 'Water Absorb', weakness: 'Electric, Grass', role: 'Special Tank', partners: 'Jolteon, Flareon', description: 'Tank spesial dengan HP besar dan kemampuan memulihkan diri melalui elemen air.', stats: {'HP': 130, 'Atk': 65, 'Def': 60, 'Sp.A': 110, 'Sp.D': 95, 'Spd': 65}),
  Pokemon(id: '#135', name: 'Jolteon', type: 'Electric', imageUrl: 'assets/images/jolteon.png', ability: 'Volt Absorb', weakness: 'Ground', role: 'Fast Sweeper', partners: 'Vaporeon, Charizard', description: 'Salah satu Pokémon tercepat di dunia. Sangat efektif untuk serangan kilat kejutan.', stats: {'HP': 65, 'Atk': 65, 'Def': 60, 'Sp.A': 110, 'Sp.D': 95, 'Spd': 130}),
  Pokemon(id: '#136', name: 'Flareon', type: 'Fire', imageUrl: 'assets/images/flareon.png', ability: 'Flash Fire', weakness: 'Water, Rock', role: 'Physical Attacker', partners: 'Jolteon, Tyranitar', description: 'Memiliki damage fisik yang sangat tinggi namun tingkat mobilitas yang lambat.', stats: {'HP': 65, 'Atk': 130, 'Def': 60, 'Sp.A': 95, 'Sp.D': 110, 'Spd': 65}),
  Pokemon(id: '#448', name: 'Lucario', type: 'Fighting / Steel', imageUrl: 'assets/images/lucario.png', ability: 'Inner Focus', weakness: 'Fire, Fighting', role: 'Mixed Sweeper', partners: 'Gengar, Garchomp', description: 'Petarung yang mengandalkan kekuatan aura. Bisa menyerang fisik maupun spesial sama baiknya.', stats: {'HP': 70, 'Atk': 110, 'Def': 70, 'Sp.A': 115, 'Sp.D': 70, 'Spd': 90}),
  Pokemon(id: '#658', name: 'Greninja', type: 'Water / Dark', imageUrl: 'assets/images/greninja.png', ability: 'Protean', weakness: 'Electric, Bug, Fairy', role: 'Speed Sweeper', partners: 'Talonflame', description: 'Ninja Pokémon super cepat. Dengan Protean, ia bisa mengubah tipenya kapan saja.', stats: {'HP': 72, 'Atk': 95, 'Def': 67, 'Sp.A': 103, 'Sp.D': 71, 'Spd': 122}),
  Pokemon(id: '#068', name: 'Machamp', type: 'Fighting', imageUrl: 'assets/images/machamp.png', ability: 'No Guard', weakness: 'Flying, Psychic', role: 'Phys Attacker', partners: 'Alakazam, Snorlax', description: 'Petarung kuat dengan empat tangan yang bisa melancarkan pukulan bertubi-tubi.', stats: {'HP': 90, 'Atk': 130, 'Def': 80, 'Sp.A': 65, 'Sp.D': 85, 'Spd': 55}),
  Pokemon(id: '#065', name: 'Alakazam', type: 'Psychic', imageUrl: 'assets/images/alakazam.png', ability: 'Synchronize', weakness: 'Bug, Ghost, Dark', role: 'Special Sweeper', partners: 'Machamp, Scizor', description: 'Pokémon dengan IQ super tinggi. Mematikan tapi sangat rapuh pertahanan fisiknya.', stats: {'HP': 55, 'Atk': 50, 'Def': 45, 'Sp.A': 135, 'Sp.D': 95, 'Spd': 120}),
  Pokemon(id: '#130', name: 'Gyarados', type: 'Water / Flying', imageUrl: 'assets/images/gyarados.png', ability: 'Intimidate', weakness: 'Electric (x4), Rock', role: 'Phys Sweeper', partners: 'Jolteon, Garchomp', description: 'Dikenal sangat agresif. Begitu ia mengamuk, sangat sulit untuk menghentikannya.', stats: {'HP': 95, 'Atk': 125, 'Def': 79, 'Sp.A': 60, 'Sp.D': 100, 'Spd': 81}),
  Pokemon(id: '#248', name: 'Tyranitar', type: 'Rock / Dark', imageUrl: 'assets/images/tyranitar.png', ability: 'Sand Stream', weakness: 'Fighting (x4), Water', role: 'Tank / Sweeper', partners: 'Excadrill, Rotom-W', description: 'Monster yang luar biasa kuat. Mampu memanggil badai pasir ke medan pertempuran.', stats: {'HP': 100, 'Atk': 134, 'Def': 110, 'Sp.A': 95, 'Sp.D': 100, 'Spd': 61}),
];

// 4. KONFIGURASI APLIKASI
class PokedexApp extends StatelessWidget {
  const PokedexApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (_, ThemeMode currentMode, _) {
        return MaterialApp(
          title: 'PokeData',
          debugShowCheckedModeBanner: false,
          themeMode: currentMode, 
          
          theme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.light,
            fontFamily: 'SpaceGrotesk', // <--- Setel Font Utama di sini
            primaryColor: const Color(0xFFF05B5B), 
            scaffoldBackgroundColor: Colors.white,
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF05B5B), brightness: Brightness.light),
          ),
          
          darkTheme: ThemeData(
            useMaterial3: true,
            brightness: Brightness.dark,
            fontFamily: 'SpaceGrotesk', // <--- Setel Font Utama di sini juga
            primaryColor: const Color(0xFFF05B5B), 
            scaffoldBackgroundColor: const Color(0xFF1E1E1E), 
            colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFF05B5B), brightness: Brightness.dark),
          ),
          
          home: const HomeScreen(),
        );
      },
    );
  }
}