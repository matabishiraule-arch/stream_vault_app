import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: StreamVault()));

class Serie {
  final String titre;
  final String affiche;
  final double note;
  final List<Map<String, String>> episodes;

  Serie({required this.titre, required this.affiche, required this.note, required this.episodes});
}

class StreamVault extends StatefulWidget {
  const StreamVault({super.key});
  @override
  State<StreamVault> createState() => _StreamVaultState();
}

class _StreamVaultState extends State<StreamVault> {
  bool afficheSplash = true;
  List<Serie> filtre = [];

  // BASE DE DONNÉES ÉTENDUE
  final List<Serie> bddSeries = [
    Serie(titre: 'The Chosen', note: 4.9, affiche: 'https://picsum.photos/400/600?random=1', episodes: [{'nom': 'S01 E01', 'desc': 'L\'Appel'}]),
    Serie(titre: 'Stranger Things', note: 4.8, affiche: 'https://picsum.photos/400/600?random=2', episodes: [{'nom': 'S01 E01', 'desc': 'La Disparition'}]),
    Serie(titre: 'Mercredi', note: 4.7, affiche: 'https://picsum.photos/400/600?random=3', episodes: [{'nom': 'S01 E01', 'desc': 'Nevermore'}]),
    Serie(titre: 'The Last of Us', note: 4.9, affiche: 'https://picsum.photos/400/600?random=4', episodes: [{'nom': 'S01 E01', 'desc': 'Ténèbres'}]),
    Serie(titre: 'One Piece', note: 4.6, affiche: 'https://picsum.photos/400/600?random=6', episodes: [{'nom': 'Épisode 1', 'desc': 'Luffy'}]),
    Serie(titre: 'Lupin', note: 4.5, affiche: 'https://picsum.photos/400/600?random=5', episodes: [{'nom': 'Chapitre 1', 'desc': 'Le Collier'}]),
    Serie(titre: 'Arcane', note: 4.9, affiche: 'https://picsum.photos/400/600?random=8', episodes: [{'nom': 'Épisode 1', 'desc': 'Piltover'}]),
    Serie(titre: 'Naruto', note: 4.4, affiche: 'https://picsum.photos/400/600?random=9', episodes: [{'nom': 'Épisode 1', 'desc': 'Le Ninja'}]),
    Serie(titre: 'Batman', note: 4.3, affiche: 'https://picsum.photos/400/600?random=10', episodes: [{'nom': 'S01 E01', 'desc': 'La Nuit'}]),
    Serie(titre: 'Vikings', note: 4.8, affiche: 'https://picsum.photos/400/600?random=11', episodes: [{'nom': 'S01 E01', 'desc': 'Ragnar'}]),
    Serie(titre: 'Elite', note: 4.1, affiche: 'https://picsum.photos/400/600?random=12', episodes: [{'nom': 'S01 E01', 'desc': 'L\'école'}]),
    Serie(titre: 'The Crown', note: 4.7, affiche: 'https://picsum.photos/400/600?random=13', episodes: [{'nom': 'S01 E01', 'desc': 'La Reine'}]),
  ];

  @override
  void initState() {
    super.initState();
    filtre = bddSeries;
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => afficheSplash = false);
    });
  }

  void chercher(String q) {
    setState(() => filtre = bddSeries.where((s) => s.titre.toLowerCase().contains(q.toLowerCase())).toList());
  }

  @override
  Widget build(BuildContext context) {
    if (afficheSplash) {
      return Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.security, size: 60, color: Colors.red),
              const Text("STREAMVAULT", style: TextStyle(color: Colors.red, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 3)),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text('STREAMVAULT', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 18)),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: SizedBox(
              height: 40,
              child: TextField(
                onChanged: chercher,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  hintText: "Rechercher...",
                  hintStyle: const TextStyle(color: Colors.grey),
                  prefixIcon: const Icon(Icons.search, color: Colors.red, size: 18),
                  fillColor: Colors.white10, filled: true,
                  contentPadding: const EdgeInsets.all(0),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                ),
              ),
            ),
          ),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(5),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6, // ULTRA PETIT : 6 colonnes
          childAspectRatio: 0.5,
          mainAxisSpacing: 5,
          crossAxisSpacing: 5,
        ),
        itemCount: filtre.length,
        itemBuilder: (context, index) => GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => EcranVideo(serie: filtre[index]))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: Image.network(filtre[index].affiche, fit: BoxFit.cover, width: double.infinity),
                ),
              ),
              const SizedBox(height: 2),
              Text(filtre[index].titre, style: const TextStyle(color: Colors.white, fontSize: 7, fontWeight: FontWeight.bold), maxLines: 1, overflow: TextOverflow.ellipsis),
              Text("⭐ ${filtre[index].note}", style: const TextStyle(color: Colors.red, fontSize: 6, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}

class EcranVideo extends StatelessWidget {
  final Serie serie;
  const EcranVideo({super.key, required this.serie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(serie.titre), backgroundColor: Colors.black),
      body: ListView.builder(
        itemCount: serie.episodes.length,
        itemBuilder: (context, index) => Container(
          margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(10)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(serie.episodes[index]['nom']!, style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              Text(serie.episodes[index]['desc']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                      onPressed: () => _notifier(context, "Lancement du streaming..."),
                      icon: const Icon(Icons.play_arrow, size: 18),
                      label: const Text("REGARDER", style: TextStyle(fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red), foregroundColor: Colors.red),
                      onPressed: () => _notifier(context, "Téléchargement démarré..."),
                      icon: const Icon(Icons.download, size: 18),
                      label: const Text("TÉLÉCHARGER", style: TextStyle(fontSize: 11)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _notifier(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg), backgroundColor: Colors.red, duration: const Duration(seconds: 1)));
  }
}