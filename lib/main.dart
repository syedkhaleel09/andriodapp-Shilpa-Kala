import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const kIvory = Color(0xFFFAF7F0);
const kPaper = Color(0xFFFFFCF6);
const kCharcoal = Color(0xFF20201D);
const kOlive = Color(0xFF47624F);
const kTerracotta = Color(0xFFB96F48);
const kGold = Color(0xFFD6A84F);

void main() {
  runApp(const ShilpaKalaApp());
}

class ShilpaKalaApp extends StatelessWidget {
  const ShilpaKalaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Shilpa Kalla',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kOlive,
          brightness: Brightness.light,
          surface: kIvory,
        ),
        scaffoldBackgroundColor: kIvory,
        appBarTheme: const AppBarTheme(
          backgroundColor: kIvory,
          foregroundColor: kCharcoal,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: kPaper,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
            side: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: kOlive,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kPaper,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: kOlive, width: 1.4),
          ),
        ),
        useMaterial3: true,
      ),
      home: const GalleryHomePage(),
    );
  }
}

class Artwork {
  const Artwork({
    required this.id,
    required this.title,
    required this.category,
    required this.artist,
    required this.location,
    required this.material,
    required this.price,
    required this.imageUrl,
    required this.description,
    required this.timeline,
    required this.palette,
    required this.icon,
    required this.featured,
  });

  final String id;
  final String title;
  final String category;
  final String artist;
  final String location;
  final String material;
  final String price;
  final String imageUrl;
  final String description;
  final List<String> timeline;
  final List<Color> palette;
  final IconData icon;
  final bool featured;
}

const categories = <String>[
  'All',
  'Stone Sculptures',
  'Wood Carvings',
  'Traditional Designs',
];

final artworks = <Artwork>[
  Artwork(
    id: 'nandi',
    title: 'Nandi Temple Guardian',
    category: 'Stone Sculptures',
    artist: 'Ravi Shilpi',
    location: 'Shivarapatna',
    material: 'Granite stone',
    price: 'Starts from Rs. 18,000',
    imageUrl: commonsImage(
      'Ornate wall panel relief and molding frieze in Hoysaleshwara temple, Halebidu.jpg',
    ),
    featured: true,
    icon: Icons.temple_hindu,
    palette: const [Color(0xFF5A5B54), Color(0xFF8B8C7B), Color(0xFFD8D0B8)],
    description:
        'A hand-carved Nandi sculpture with balanced posture, polished horns, and detailed ornamental lines inspired by South Indian temple craft.',
    timeline: const [
      'Stone block selected for grain strength',
      'Primary shape marked with charcoal lines',
      'Face, ornaments, and posture carved by hand',
      'Surface polished and inspected for finishing',
    ],
  ),
  Artwork(
    id: 'ganesha',
    title: 'Blessing Ganesha Panel',
    category: 'Traditional Designs',
    artist: 'Meena Arts Collective',
    location: 'Karnataka',
    material: 'Soapstone relief',
    price: 'Starts from Rs. 12,500',
    imageUrl: commonsImage(
      'Carvings, Hoysaleswara Temple 16, Halebidu, Karnataka 15.jpg',
    ),
    featured: false,
    icon: Icons.auto_awesome,
    palette: const [Color(0xFF7A6048), Color(0xFFB58B5B), Color(0xFFE7CFA2)],
    description:
        'A compact wall panel showing Ganesha with traditional borders, suitable for homes, cultural spaces, and gifting.',
    timeline: const [
      'Reference sketch approved with buyer',
      'Relief depth planned for wall display',
      'Fine border details chiselled',
      'Oil finish applied for contrast',
    ],
  ),
  Artwork(
    id: 'peacock',
    title: 'Peacock Door Crest',
    category: 'Wood Carvings',
    artist: 'Lakshmi Wood Studio',
    location: 'Mysuru',
    material: 'Teak wood',
    price: 'Starts from Rs. 9,800',
    imageUrl: commonsImage('Wood carving art.jpg'),
    featured: false,
    icon: Icons.forest,
    palette: const [Color(0xFF3B6E65), Color(0xFF9A713F), Color(0xFFDDBE75)],
    description:
        'A carved teak crest with peacock feather rhythm and floral detailing for doors, mandirs, and decorative interiors.',
    timeline: const [
      'Seasoned teak plank prepared',
      'Pattern traced and shallow cuts made',
      'Feather and floral details refined',
      'Natural polish added for long life',
    ],
  ),
  Artwork(
    id: 'buddha',
    title: 'Meditation Buddha Bust',
    category: 'Stone Sculptures',
    artist: 'Arun Stone Works',
    location: 'Shivarapatna',
    material: 'Black granite',
    price: 'Starts from Rs. 22,000',
    imageUrl: commonsImage(
      'Sculptures at the Hoysaleswara Temple, Halebidu, Hassan, Karnataka, India (2009) 20 reliefs.jpg',
    ),
    featured: false,
    icon: Icons.spa,
    palette: const [Color(0xFF252525), Color(0xFF62605B), Color(0xFFC6BCA5)],
    description:
        'A calm Buddha bust shaped for meditation rooms, gardens, and gallery displays with smooth polish and soft expression.',
    timeline: const [
      'Granite inspected for cracks',
      'Bust profile cut from block',
      'Facial expression shaped gradually',
      'Final wet polish completed',
    ],
  ),
  Artwork(
    id: 'hoysala-lotus',
    title: 'Hoysala Lotus Frieze',
    category: 'Traditional Designs',
    artist: 'Vishwakarma Heritage Studio',
    location: 'Belur',
    material: 'Soapstone',
    price: 'Starts from Rs. 16,500',
    imageUrl: commonsImage(
      '12th century Hoysaleshwara temple Halebidu outer wall reliefs and friezes 01.jpg',
    ),
    featured: false,
    icon: Icons.account_balance,
    palette: const [Color(0xFF6D6A58), Color(0xFF9F9572), Color(0xFFE1D7B7)],
    description:
        'A repeating lotus frieze inspired by Hoysala temple walls, carved for heritage interiors and gallery installations.',
    timeline: const [
      'Motif grid drafted from temple references',
      'Soapstone face levelled for relief carving',
      'Lotus rhythm and borders chiselled',
      'Edges softened with hand polish',
    ],
  ),
  Artwork(
    id: 'veena-saraswati',
    title: 'Veena Saraswati Idol',
    category: 'Stone Sculptures',
    artist: 'Shivarapatna Kala Kendra',
    location: 'Shivarapatna',
    material: 'White granite',
    price: 'Starts from Rs. 28,000',
    imageUrl: commonsImage(
      'Reliefs, Sculptures, Interior and Outer Wall of Hoysaleswara Temple Halebidu DSCN6349 10.jpg',
    ),
    featured: false,
    icon: Icons.music_note,
    palette: const [Color(0xFFEEE7D2), Color(0xFFB9A875), Color(0xFF6F6754)],
    description:
        'A graceful Saraswati idol with veena detailing, shaped for educational institutions, homes, and temple spaces.',
    timeline: const [
      'Posture approved through clay mockup',
      'Instrument and hands carved slowly',
      'Facial features refined with fine tools',
      'Polish completed after ritual inspection',
    ],
  ),
  Artwork(
    id: 'mandapa-pillar',
    title: 'Mini Mandapa Pillar',
    category: 'Traditional Designs',
    artist: 'Nagara Craft House',
    location: 'Hassan',
    material: 'Granite',
    price: 'Starts from Rs. 14,000',
    imageUrl: commonsImage(
      '1150 CE Hoysaleswara temple Halebidu Karnataka, relief styles and signed blocks.jpg',
    ),
    featured: false,
    icon: Icons.view_column,
    palette: const [Color(0xFF3C3C37), Color(0xFF777364), Color(0xFFD6CCB0)],
    description:
        'A compact decorative pillar with temple geometry, suitable for entryways, pooja rooms, and cultural exhibitions.',
    timeline: const [
      'Column proportions marked',
      'Base and capital shaped',
      'Band patterns carved around the shaft',
      'Stone sealed for indoor display',
    ],
  ),
  Artwork(
    id: 'dancing-shiva',
    title: 'Dancing Shiva Relief',
    category: 'Stone Sculptures',
    artist: 'Pracheena Shilpa Works',
    location: 'Tamil Nadu',
    material: 'Black stone',
    price: 'Starts from Rs. 24,500',
    imageUrl: commonsImage(
      'Reliefs, Sculptures, Interior and Outer Wall of Hoysaleswara Temple Halebidu DSCN6328 10.jpg',
    ),
    featured: false,
    icon: Icons.self_improvement,
    palette: const [Color(0xFF25211F), Color(0xFF755C49), Color(0xFFC19A6B)],
    description:
        'A dynamic Shiva relief panel with rhythmic movement, halo details, and traditional symbolic composition.',
    timeline: const [
      'Movement lines sketched on stone',
      'Main figure raised from background',
      'Halo and ornaments detailed',
      'Depth cleaned for gallery lighting',
    ],
  ),
  Artwork(
    id: 'yaksha-face',
    title: 'Yaksha Guardian Face',
    category: 'Wood Carvings',
    artist: 'Malnad Wood Guild',
    location: 'Chikkamagaluru',
    material: 'Rosewood',
    price: 'Starts from Rs. 11,000',
    imageUrl: commonsImage('Single Wood carving.jpg'),
    featured: false,
    icon: Icons.theater_comedy,
    palette: const [Color(0xFF4E2F24), Color(0xFF8A5B3E), Color(0xFFD0A15F)],
    description:
        'A protective Yaksha face carved in rosewood, bringing folk theatre energy into home and gallery decor.',
    timeline: const [
      'Wood grain direction selected',
      'Facial massing carved deeply',
      'Eyes, crown, and moustache refined',
      'Wax polish layered by hand',
    ],
  ),
  Artwork(
    id: 'elephant-bracket',
    title: 'Elephant Bracket Pair',
    category: 'Wood Carvings',
    artist: 'Kaveri Carving Studio',
    location: 'Mandya',
    material: 'Jackwood',
    price: 'Starts from Rs. 13,500',
    imageUrl: commonsImage('Wood carving art.jpg'),
    featured: false,
    icon: Icons.deck,
    palette: const [Color(0xFF6E4F32), Color(0xFFBC894D), Color(0xFFE7C984)],
    description:
        'A pair of carved elephant brackets for doors, shelves, and traditional interior frames.',
    timeline: const [
      'Matched wood pieces selected',
      'Bracket load shape cut',
      'Elephant forms carved as a pair',
      'Protective finish applied',
    ],
  ),
  Artwork(
    id: 'jain-tirthankara',
    title: 'Tirthankara Meditation Idol',
    category: 'Stone Sculptures',
    artist: 'Arhat Stone Atelier',
    location: 'Shravanabelagola',
    material: 'Grey granite',
    price: 'Starts from Rs. 26,000',
    imageUrl: commonsImage(
      'Reliefs, Sculptures, Interior and Outer Wall of Hoysaleswara Temple Halebidu DSCN6328 13.jpg',
    ),
    featured: false,
    icon: Icons.circle,
    palette: const [Color(0xFF55595C), Color(0xFF92908A), Color(0xFFD9D3C2)],
    description:
        'A serene Tirthankara idol with symmetrical posture and minimal ornamentation for contemplative spaces.',
    timeline: const [
      'Symmetry axis drawn on block',
      'Seated posture brought forward',
      'Expression and shoulders refined',
      'Matte finish completed',
    ],
  ),
  Artwork(
    id: 'door-lintel',
    title: 'Temple Door Lintel',
    category: 'Traditional Designs',
    artist: 'Sthapati Design Works',
    location: 'Karnataka',
    material: 'Teak wood',
    price: 'Starts from Rs. 19,500',
    imageUrl: commonsImage('Wood carving art.jpg'),
    featured: false,
    icon: Icons.door_front_door,
    palette: const [Color(0xFF593922), Color(0xFF9D6839), Color(0xFFE3B873)],
    description:
        'A carved lintel with floral bands and auspicious centre motif for traditional entrances.',
    timeline: const [
      'Door size measured',
      'Central motif positioned',
      'Side bands carved evenly',
      'Final varnish matched to frame',
    ],
  ),
  Artwork(
    id: 'krishna-flute',
    title: 'Krishna Flute Figure',
    category: 'Wood Carvings',
    artist: 'Vrindavana Wood Arts',
    location: 'Mysuru',
    material: 'Sandalwood',
    price: 'Starts from Rs. 21,000',
    imageUrl: commonsImage('Single Wood carving.jpg'),
    featured: false,
    icon: Icons.graphic_eq,
    palette: const [Color(0xFFB58E5C), Color(0xFFE0C28B), Color(0xFF5A6E67)],
    description:
        'A sandalwood Krishna figure with delicate flute pose and soft ornamental detailing.',
    timeline: const [
      'Pose transferred from sketch',
      'Body and flute line carved',
      'Crown and clothing detailed',
      'Fragrance-safe finish applied',
    ],
  ),
  Artwork(
    id: 'lion-capital',
    title: 'Lion Capital Accent',
    category: 'Stone Sculptures',
    artist: 'Bharata Stone Craft',
    location: 'Bengaluru Rural',
    material: 'Sandstone',
    price: 'Starts from Rs. 17,500',
    imageUrl: commonsImage(
      '12th-century Kama Artha Dharma Moksha reliefs at Shaivism Hindu temple Hoysaleswara arts Halebidu Karnataka India.jpg',
    ),
    featured: false,
    icon: Icons.shield,
    palette: const [Color(0xFF8B6C4A), Color(0xFFC29A63), Color(0xFFE8D5A8)],
    description:
        'A national-pride inspired lion capital accent for offices, institutions, and cultural displays.',
    timeline: const [
      'Reference profile scaled',
      'Lion faces blocked out',
      'Mane and base rings chiselled',
      'Surface brushed for sandstone texture',
    ],
  ),
  Artwork(
    id: 'garuda-panel',
    title: 'Garuda Wall Panel',
    category: 'Traditional Designs',
    artist: 'Veda Relief Studio',
    location: 'Udupi',
    material: 'Copper-toned wood',
    price: 'Starts from Rs. 15,500',
    imageUrl: commonsImage('Wood carving art.jpg'),
    featured: false,
    icon: Icons.air,
    palette: const [Color(0xFF80563A), Color(0xFFC4834E), Color(0xFF3E5F58)],
    description:
        'A wall panel presenting Garuda with symmetrical wings and traditional ornamental borders.',
    timeline: const [
      'Wing symmetry grid prepared',
      'Main form cut in low relief',
      'Feather rows carved',
      'Copper-toned finish rubbed in',
    ],
  ),
  Artwork(
    id: 'village-deity',
    title: 'Village Deity Shrine Idol',
    category: 'Stone Sculptures',
    artist: 'Grama Devata Shilpis',
    location: 'Kolar',
    material: 'Local granite',
    price: 'Starts from Rs. 20,000',
    imageUrl: commonsImage(
      'Reliefs, Sculptures, Interior and Outer Wall of Hoysaleswara Temple Halebidu DSCN6349 6.jpg',
    ),
    featured: false,
    icon: Icons.home_work,
    palette: const [Color(0xFF4E5049), Color(0xFF807A68), Color(0xFFCDBE94)],
    description:
        'A shrine idol preserving local village deity iconography through durable granite craftsmanship.',
    timeline: const [
      'Community style references gathered',
      'Granite chosen for outdoor strength',
      'Icon details carved respectfully',
      'Base prepared for shrine placement',
    ],
  ),
  Artwork(
    id: 'lotus-jali',
    title: 'Lotus Jali Screen',
    category: 'Wood Carvings',
    artist: 'Aalaya Interiors Craft',
    location: 'Bengaluru',
    material: 'Engineered teak',
    price: 'Starts from Rs. 18,500',
    imageUrl: commonsImage('Single Wood carving.jpg'),
    featured: false,
    icon: Icons.grid_view,
    palette: const [Color(0xFF67462A), Color(0xFFC0874F), Color(0xFFEBC785)],
    description:
        'A decorative jali screen with lotus geometry for partitions, pooja rooms, and gallery ambience.',
    timeline: const [
      'Panel dimensions confirmed',
      'Lotus grid cut and opened',
      'Edges hand-finished',
      'Protective coat added',
    ],
  ),
  Artwork(
    id: 'temple-bell',
    title: 'Temple Bell Stone Motif',
    category: 'Traditional Designs',
    artist: 'Nandi Valley Artisans',
    location: 'Nandi Hills',
    material: 'Soapstone',
    price: 'Starts from Rs. 8,500',
    imageUrl: commonsImage(
      'Reliefs, Sculptures, Interior and Outer Wall of Hoysaleswara Temple Halebidu DSCN6455 18.jpg',
    ),
    featured: false,
    icon: Icons.notifications,
    palette: const [Color(0xFF68624F), Color(0xFFB7A36C), Color(0xFFE4D9B6)],
    description:
        'A compact bell motif panel used as a cultural accent for small spaces and gift collections.',
    timeline: const [
      'Motif outline transferred',
      'Bell curve carved in shallow relief',
      'Rope and border details added',
      'Soft polish completed',
    ],
  ),
  Artwork(
    id: 'dashavatara-strip',
    title: 'Dashavatara Story Strip',
    category: 'Wood Carvings',
    artist: 'Purana Story Carvers',
    location: 'Karnataka',
    material: 'Teak wood',
    price: 'Starts from Rs. 32,000',
    imageUrl: commonsImage('Wood carving art.jpg'),
    featured: false,
    icon: Icons.menu_book,
    palette: const [Color(0xFF5D3D26), Color(0xFFB77742), Color(0xFFE5BD78)],
    description:
        'A long-form narrative strip depicting the Dashavatara sequence with compact storytelling details.',
    timeline: const [
      'Sequence planned across panel',
      'Ten forms roughed out',
      'Scene details carved section by section',
      'Panel sealed for display',
    ],
  ),
  Artwork(
    id: 'deepa-stambha',
    title: 'Deepa Stambha Miniature',
    category: 'Stone Sculptures',
    artist: 'Jyothi Stone Studio',
    location: 'Karnataka',
    material: 'Granite',
    price: 'Starts from Rs. 10,500',
    imageUrl: commonsImage(
      'Ornate wall panel relief and molding frieze in Hoysaleshwara temple at Halebidu.jpg',
    ),
    featured: false,
    icon: Icons.local_fire_department,
    palette: const [Color(0xFF393B38), Color(0xFF7A7668), Color(0xFFD2C39B)],
    description:
        'A miniature lamp pillar for festive interiors, cultural displays, and traditional gifting.',
    timeline: const [
      'Pillar height marked',
      'Lamp tiers shaped',
      'Decorative rings carved',
      'Base balanced and polished',
    ],
  ),
];

String commonsImage(String fileName) {
  return 'https://commons.wikimedia.org/wiki/Special:FilePath/'
      '${Uri.encodeComponent(fileName)}?width=1400';
}

class GalleryHomePage extends StatefulWidget {
  const GalleryHomePage({super.key});

  @override
  State<GalleryHomePage> createState() => _GalleryHomePageState();
}

class _GalleryHomePageState extends State<GalleryHomePage> {
  String selectedCategory = 'All';
  String searchText = '';
  final favoriteIds = <String>{};

  List<Artwork> get filteredArtworks {
    return artworks.where((artwork) {
      final matchesCategory =
          selectedCategory == 'All' || artwork.category == selectedCategory;
      final query = searchText.trim().toLowerCase();
      final matchesSearch = query.isEmpty ||
          artwork.title.toLowerCase().contains(query) ||
          artwork.artist.toLowerCase().contains(query) ||
          artwork.material.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void toggleFavorite(String id) {
    setState(() {
      favoriteIds.contains(id) ? favoriteIds.remove(id) : favoriteIds.add(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    final featured = artworks.firstWhere((artwork) => artwork.featured);
    final results = filteredArtworks;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Shilpa Kalla',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            icon: const Icon(Icons.bookmark),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => FavoritesPage(
                  favoriteIds: favoriteIds,
                  onToggleFavorite: toggleFavorite,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            const GalleryIntro(),
            const SizedBox(height: 14),
            GalleryStats(
              totalItems: artworks.length,
              savedItems: favoriteIds.length,
            ),
            const SizedBox(height: 18),
            FeaturedArtworkCard(
              artwork: featured,
              isFavorite: favoriteIds.contains(featured.id),
              onFavorite: () => toggleFavorite(featured.id),
              onOpen: () => openDetails(featured),
            ),
            const SizedBox(height: 18),
            TextField(
              onChanged: (value) => setState(() => searchText = value),
              decoration: InputDecoration(
                hintText: 'Search artwork, artisan, or material',
                prefixIcon: const Icon(Icons.search),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 42,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: categories.length,
                separatorBuilder: (context, index) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final category = categories[index];
                  final selected = category == selectedCategory;
                  return FilterChip(
                    label: Text(category),
                    selected: selected,
                    showCheckmark: false,
                    onSelected: (_) =>
                        setState(() => selectedCategory = category),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            SectionHeader(
              title: 'Gallery',
              trailing: '${results.length} items',
            ),
            const SizedBox(height: 10),
            if (results.isEmpty)
              const EmptyState(message: 'No artworks match your search.')
            else
              ...results.map(
                (artwork) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: ArtworkCard(
                    artwork: artwork,
                    isFavorite: favoriteIds.contains(artwork.id),
                    onFavorite: () => toggleFavorite(artwork.id),
                    onOpen: () => openDetails(artwork),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  void openDetails(Artwork artwork) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArtworkDetailPage(
          artwork: artwork,
          isFavorite: favoriteIds.contains(artwork.id),
          onToggleFavorite: () => toggleFavorite(artwork.id),
        ),
      ),
    );
  }
}

class GalleryIntro extends StatelessWidget {
  const GalleryIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Traditional artisan gallery',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
                color: kCharcoal,
              ),
        ),
        const SizedBox(height: 8),
        Text(
          'Discover stone sculptures, wood carvings, and heritage designs from skilled Indian artisans.',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.black.withValues(alpha: 0.64),
                height: 1.35,
              ),
        ),
      ],
    );
  }
}

class GalleryStats extends StatelessWidget {
  const GalleryStats({
    super.key,
    required this.totalItems,
    required this.savedItems,
  });

  final int totalItems;
  final int savedItems;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: MetricTile(
            value: '$totalItems',
            label: 'artworks',
            icon: Icons.collections,
          ),
        ),
        const SizedBox(width: 8),
        const Expanded(
          child: MetricTile(
            value: '3',
            label: 'categories',
            icon: Icons.tune,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: MetricTile(
            value: '$savedItems',
            label: 'saved',
            icon: Icons.bookmark,
          ),
        ),
      ],
    );
  }
}

class MetricTile extends StatelessWidget {
  const MetricTile({
    super.key,
    required this.value,
    required this.label,
    required this.icon,
  });

  final String value;
  final String label;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kPaper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: kTerracotta),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: kCharcoal,
                ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.black.withValues(alpha: 0.58),
                ),
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
  });

  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: kCharcoal,
              ),
        ),
        if (trailing != null)
          Text(
            trailing!,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Colors.black.withValues(alpha: 0.55),
                ),
          ),
      ],
    );
  }
}

class FeaturedArtworkCard extends StatelessWidget {
  const FeaturedArtworkCard({
    super.key,
    required this.artwork,
    required this.isFavorite,
    required this.onFavorite,
    required this.onOpen,
  });

  final Artwork artwork;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onOpen,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: SizedBox(
          height: 260,
          child: Stack(
            fit: StackFit.expand,
            children: [
              ArtworkIllustration(artwork: artwork),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.1),
                      Colors.black.withValues(alpha: 0.72),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const GalleryPill(
                          icon: Icons.star,
                          label: 'Featured Artwork',
                        ),
                        const Spacer(),
                        IconButton.filledTonal(
                          tooltip: isFavorite ? 'Remove favorite' : 'Save',
                          onPressed: onFavorite,
                          icon: Icon(
                            isFavorite
                                ? Icons.bookmark
                                : Icons.bookmark_border,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          artwork.title,
                          style:
                              Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w900,
                                  ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${artwork.artist}  |  ${artwork.material}',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color:
                                        Colors.white.withValues(alpha: 0.9),
                                  ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            GalleryPill(
                              icon: Icons.confirmation_number,
                              label: artwork.id,
                            ),
                            const SizedBox(width: 8),
                            GalleryPill(
                              icon: Icons.place,
                              label: artwork.location,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GalleryPill extends StatelessWidget {
  const GalleryPill({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 15, color: kOlive),
          const SizedBox(width: 5),
          Text(
            label,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: kCharcoal,
                ),
          ),
        ],
      ),
    );
  }
}

class ArtworkCard extends StatelessWidget {
  const ArtworkCard({
    super.key,
    required this.artwork,
    required this.isFavorite,
    required this.onFavorite,
    required this.onOpen,
  });

  final Artwork artwork;
  final bool isFavorite;
  final VoidCallback onFavorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: SizedBox(
                  width: 108,
                  height: 122,
                  child: ArtworkIllustration(artwork: artwork),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      artwork.category,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: kTerracotta,
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      artwork.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      artwork.artist,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(Icons.place, size: 15, color: kOlive),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            artwork.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                  color:
                                      Colors.black.withValues(alpha: 0.54),
                                ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 7),
                    Text(
                      artwork.price,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: kOlive,
                            fontWeight: FontWeight.w900,
                          ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  IconButton(
                    tooltip: isFavorite ? 'Remove favorite' : 'Save',
                    onPressed: onFavorite,
                    icon: Icon(
                      isFavorite ? Icons.bookmark : Icons.bookmark_border,
                      color: isFavorite ? kOlive : null,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Icon(Icons.chevron_right, color: kOlive),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailPanel extends StatelessWidget {
  const DetailPanel({
    super.key,
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kPaper,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.black.withValues(alpha: 0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: kCharcoal,
                ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }
}

class ProductIdBadge extends StatelessWidget {
  const ProductIdBadge({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: kGold.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: kGold.withValues(alpha: 0.45)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.confirmation_number, size: 16, color: kCharcoal),
          const SizedBox(width: 6),
          Text(
            id,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: kCharcoal,
                ),
          ),
        ],
      ),
    );
  }
}

class StickyEnquiryBar extends StatelessWidget {
  const StickyEnquiryBar({
    super.key,
    required this.artwork,
    required this.onPressed,
  });

  final Artwork artwork;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
        decoration: BoxDecoration(
          color: kIvory,
          border: Border(
            top: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                artwork.price,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w900,
                      color: kCharcoal,
                    ),
              ),
            ),
            const SizedBox(width: 12),
            FilledButton.icon(
              onPressed: onPressed,
              icon: const Icon(Icons.chat),
              label: const Text('Enquire'),
            ),
          ],
        ),
      ),
    );
  }
}

class ArtworkDetailPage extends StatelessWidget {
  const ArtworkDetailPage({
    super.key,
    required this.artwork,
    required this.isFavorite,
    required this.onToggleFavorite,
  });

  final Artwork artwork;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(artwork.title),
        actions: [
          IconButton(
            tooltip: isFavorite ? 'Remove favorite' : 'Save',
            onPressed: onToggleFavorite,
            icon: Icon(isFavorite ? Icons.bookmark : Icons.bookmark_border),
          ),
        ],
      ),
      bottomNavigationBar: StickyEnquiryBar(
        artwork: artwork,
        onPressed: () => sendWhatsappEnquiry(context, artwork),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          GestureDetector(
            onTap: () => showDialog<void>(
              context: context,
              builder: (_) => Dialog.fullscreen(
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: InteractiveViewer(
                        minScale: 0.8,
                        maxScale: 4,
                        child: ArtworkIllustration(artwork: artwork),
                      ),
                    ),
                    Positioned(
                      top: 16,
                      right: 16,
                      child: IconButton.filled(
                        tooltip: 'Close',
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: AspectRatio(
                aspectRatio: 1.05,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    ArtworkIllustration(artwork: artwork),
                    Positioned(
                      left: 12,
                      right: 12,
                      bottom: 12,
                      child: Row(
                        children: [
                          ProductIdBadge(id: artwork.id),
                          const Spacer(),
                          const GalleryPill(
                            icon: Icons.zoom_in,
                            label: 'Zoom',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            artwork.title,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            artwork.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.42),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              InfoChip(icon: Icons.category, label: artwork.category),
              InfoChip(icon: Icons.construction, label: artwork.material),
              InfoChip(icon: Icons.place, label: artwork.location),
            ],
          ),
          const SizedBox(height: 20),
          DetailPanel(
            title: 'Heritage Story',
            child: Text(
              heritageStoryFor(artwork),
              style:
                  Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.42),
            ),
          ),
          const SizedBox(height: 14),
          DetailPanel(
            title: 'Artisan',
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFE7E0D1),
                child: Icon(Icons.person, color: kOlive),
              ),
              title: Text(
                artwork.artist,
                style: const TextStyle(fontWeight: FontWeight.w800),
              ),
              subtitle: Text('${artwork.location} | ${artwork.price}'),
              trailing: const Icon(Icons.verified, color: kOlive),
            ),
          ),
          const SizedBox(height: 14),
          DetailPanel(
            title: 'Creation Timeline',
            child: Column(
              children: artwork.timeline.asMap().entries.map(
                (entry) {
                  return TimelineRow(
                    number: entry.key + 1,
                    text: entry.value,
                    isLast: entry.key == artwork.timeline.length - 1,
                  );
                },
              ).toList(),
            ),
          ),
          const SizedBox(height: 14),
          DetailPanel(
            title: 'Buyer Note',
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.info, color: kTerracotta),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Enquiry messages include product ID ${artwork.id}, so the artisan can identify the exact work quickly.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyMedium
                        ?.copyWith(height: 1.35),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({
    super.key,
    required this.favoriteIds,
    required this.onToggleFavorite,
  });

  final Set<String> favoriteIds;
  final ValueChanged<String> onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final saved =
        artworks.where((artwork) => favoriteIds.contains(artwork.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Saved Collection')),
      body: saved.isEmpty
          ? const EmptyState(message: 'Saved artworks will appear here.')
          : ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              itemCount: saved.length + 1,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                if (index == 0) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Curated saved artworks',
                        style:
                            Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.w900,
                                  color: kCharcoal,
                                ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Review favorite works before sending an enquiry.',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.black.withValues(alpha: 0.62),
                            ),
                      ),
                    ],
                  );
                }

                final savedIndex = index - 1;
                final artwork = saved[savedIndex];
                return ArtworkCard(
                  artwork: artwork,
                  isFavorite: true,
                  onFavorite: () => onToggleFavorite(artwork.id),
                  onOpen: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ArtworkDetailPage(
                        artwork: artwork,
                        isFavorite: favoriteIds.contains(artwork.id),
                        onToggleFavorite: () => onToggleFavorite(artwork.id),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

class ArtworkIllustration extends StatelessWidget {
  const ArtworkIllustration({super.key, required this.artwork});

  final Artwork artwork;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          artwork.imageUrl,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) {
              return child;
            }

            return ArtworkPhotoFallback(artwork: artwork, showSpinner: true);
          },
          errorBuilder: (context, error, stackTrace) {
            return ArtworkPhotoFallback(artwork: artwork);
          },
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.transparent,
                Colors.black.withValues(alpha: 0.2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ArtworkPhotoFallback extends StatelessWidget {
  const ArtworkPhotoFallback({
    super.key,
    required this.artwork,
    this.showSpinner = false,
  });

  final Artwork artwork;
  final bool showSpinner;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: ArtworkPainter(artwork),
      child: Center(
        child: showSpinner
            ? const SizedBox(
                width: 26,
                height: 26,
                child: CircularProgressIndicator(strokeWidth: 2.5),
              )
            : Icon(
                artwork.icon,
                size: 58,
                color: Colors.white.withValues(alpha: 0.92),
              ),
      ),
    );
  }
}

class ArtworkPainter extends CustomPainter {
  ArtworkPainter(this.artwork);

  final Artwork artwork;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final paint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: artwork.palette,
      ).createShader(rect);
    canvas.drawRect(rect, paint);

    final linePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    for (var i = 0; i < 7; i++) {
      final y = size.height * (0.18 + i * 0.11);
      final path = Path()
        ..moveTo(-20, y)
        ..quadraticBezierTo(
          size.width * 0.34,
          y - 20,
          size.width * 0.72,
          y + 12,
        )
        ..quadraticBezierTo(size.width, y + 28, size.width + 20, y);
      canvas.drawPath(path, linePaint);
    }

    final basePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(size.width / 2, size.height * 0.73),
        width: size.width * 0.58,
        height: size.height * 0.12,
      ),
      basePaint,
    );
  }

  @override
  bool shouldRepaint(covariant ArtworkPainter oldDelegate) {
    return oldDelegate.artwork.id != artwork.id;
  }
}

class InfoChip extends StatelessWidget {
  const InfoChip({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: BorderSide(color: Colors.black.withValues(alpha: 0.08)),
      ),
    );
  }
}

class TimelineRow extends StatelessWidget {
  const TimelineRow({
    super.key,
    required this.number,
    required this.text,
    required this.isLast,
  });

  final int number;
  final String text;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            CircleAvatar(
              radius: 14,
              backgroundColor: const Color(0xFF47624F),
              child: Text(
                '$number',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 42,
                color: const Color(0xFF47624F).withValues(alpha: 0.22),
              ),
          ],
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 3, bottom: 18),
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
      ],
    );
  }
}

class EmptyState extends StatelessWidget {
  const EmptyState({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.collections_bookmark_outlined, size: 44),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> sendWhatsappEnquiry(BuildContext context, Artwork artwork) async {
  const channel = MethodChannel('shilpa_kala/enquiry');
  final message =
      'Hello, I am interested in product ID ${artwork.id}: '
      '"${artwork.title}" by ${artwork.artist}. '
      'Please share availability and order details.';

  try {
    await channel.invokeMethod<void>('openWhatsApp', {
      'phone': '919876543210',
      'message': message,
    });
  } on PlatformException catch (_) {
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Could not open WhatsApp enquiry.')),
    );
  } on MissingPluginException catch (_) {
    if (!context.mounted) {
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('WhatsApp enquiry works on Android.')),
    );
  }
}

String heritageStoryFor(Artwork artwork) {
  return switch (artwork.category) {
    'Stone Sculptures' =>
      'Stone carving in Karnataka grew around temple towns where sthapatis shaped granite and soapstone into idols, pillars, and guardians. Each piece documents hand skills passed through families, from choosing the block to polishing the final expression.',
    'Wood Carvings' =>
      'Traditional wood carving connects domestic architecture with sacred craft. Teak, rosewood, jackwood, and sandalwood are shaped into doors, panels, brackets, and figures that carry regional motifs into modern homes.',
    _ =>
      'Hoysala-inspired design is known for layered borders, floral rhythm, and detailed relief work. Digital documentation helps preserve these rare patterns while giving artisans a modern way to reach buyers.',
  };
}
