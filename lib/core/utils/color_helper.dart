import 'package:flutter/material.dart';

extension ProductColorExtension on String {
  Color toProductColor() {
  final cleanName = trim().toLowerCase();

  switch (cleanName) {
   
    case 'red':
      return Colors.red;
    case 'blue':
      return Colors.blue;
    case 'green':
      return Colors.green;
    case 'yellow':
      return Colors.yellow;
    case 'orange':
      return Colors.orange;
    case 'purple':
      return Colors.purple;
    case 'pink':
      return Colors.pink;
    case 'brown':
      return Colors.brown;
    case 'black':
      return Colors.black;
    case 'white':
      return Colors.white;
    case 'grey':
    case 'gray':
      return Colors.grey;

    case 'off white':
    case 'off-white':
    case 'ivory':
    case 'cream':
      return const Color(0xFFFFFDD0);
    case 'beige':
      return const Color(0xFFF5F5DC);
    case 'khaki':
      return const Color(0xFFC3B091);
    case 'tan':
      return const Color(0xFFD2B48C);
    case 'camel':
      return const Color(0xFFC19A6B);
    case 'taupe':
      return const Color(0xFF483C32);
    case 'charcoal':
    case 'anthracite':
      return const Color(0xFF36454F);
    case 'slate':
    case 'slate grey':
      return const Color(0xFF708090);
    case 'light grey':
    case 'light gray':
      return Colors.grey.shade300;
    case 'dark grey':
    case 'dark gray':
      return Colors.grey.shade800;

   
    case 'silver':
      return const Color(0xFFC0C0C0);
    case 'space grey':
    case 'space gray':
    case 'graphite':
      return const Color(0xFF4A4A4A);
    case 'titanium':
    case 'natural titanium':
      return const Color(0xFF878681);
    case 'gold':
      return const Color(0xFFFFD700);
    case 'rose gold':
      return const Color(0xFFB76E79);
    case 'champagne':
      return const Color(0xFFF7E7CE);
    case 'bronze':
      return const Color(0xFFCD7F32);
    case 'copper':
      return const Color(0xFFB87333);


    case 'maroon':
      return const Color(0xFF800000);
    case 'burgundy':
    case 'wine':
      return const Color(0xFF722F37);
    case 'crimson':
      return const Color(0xFFDC143C);
    case 'scarlet':
      return const Color(0xFFFF2400);
    case 'coral':
      return const Color(0xFFFF7F50);
    case 'salmon':
      return const Color(0xFFFA8072);
    case 'peach':
      return const Color(0xFFFFE5B4);
    case 'magenta':
      return const Color(0xFFFF00FF);
    case 'fuchsia':
      return const Color(0xFFFF00FF);
    case 'hot pink':
      return const Color(0xFFFF69B4);
    case 'baby pink':
    case 'light pink':
      return const Color(0xFFFFB6C1);
    case 'blush':
      return const Color(0xFFDE5D83);

    
    case 'navy':
    case 'navy blue':
      return const Color(0xFF000080);
    case 'royal blue':
      return const Color(0xFF4169E1);
    case 'sky blue':
    case 'light blue':
      return const Color(0xFF87CEEB);
    case 'baby blue':
      return const Color(0xFF89CFF0);
    case 'cobalt':
    case 'cobalt blue':
      return const Color(0xFF0047AB);
    case 'denim':
      return const Color(0xFF1560BD);
    case 'cyan':
      return Colors.cyan;
    case 'aqua':
      return const Color(0xFF00FFFF);
    case 'turquoise':
      return const Color(0xFF40E0D0);
    case 'teal':
      return Colors.teal;
    case 'indigo':
      return Colors.indigo;
    case 'midnight blue':
      return const Color(0xFF191970);

    
    case 'olive':
    case 'olive green':
      return const Color(0xFF808000);
    case 'army green':
    case 'military green':
      return const Color(0xFF4B5320);
    case 'forest green':
    case 'dark green':
      return const Color(0xFF228B22);
    case 'emerald':
    case 'emerald green':
      return const Color(0xFF50C878);
    case 'mint':
    case 'mint green':
      return const Color(0xFF98FF98);
    case 'sage':
    case 'sage green':
      return const Color(0xFF9DC183);
    case 'lime':
    case 'lime green':
      return Colors.lime;
    case 'sea green':
      return const Color(0xFF2E8B57);
    case 'bottle green':
      return const Color(0xFF006A4E);

    
    case 'amber':
      return Colors.amber;
    case 'mustard':
    case 'mustard yellow':
      return const Color(0xFFFFDB58);
    case 'lemon':
    case 'lemon yellow':
      return const Color(0xFFFFF44F);
    case 'ochre':
      return const Color(0xFFCC7722);
    case 'rust':
      return const Color(0xFFB7410E);
    case 'terracotta':
      return const Color(0xFFE2725B);
    case 'apricot':
      return const Color(0xFFFBCEB1);


    case 'lavender':
      return const Color(0xFFE6E6FA);
    case 'lilac':
      return const Color(0xFFC8A2C8);
    case 'violet':
      return const Color(0xFFEE82EE);
    case 'plum':
      return const Color(0xFF8E4585);
    case 'mauve':
      return const Color(0xFFE0B0FF);

    
    case 'chocolate':
    case 'dark brown':
      return const Color(0xFF3E2723);
    case 'coffee':
    case 'espresso':
      return const Color(0xFF4B3621);
    case 'caramel':
      return const Color(0xFFFFD59A);
    case 'chestnut':
      return const Color(0xFF954535);
    case 'sand':
      return const Color(0xFFC2B280);

    
    case 'transparent':
    case 'clear':
      return Colors.transparent;
    case 'multicolor':
    case 'multi-color':
    case 'multi':
      return Colors.deepPurpleAccent; 

    default:
    
      if (cleanName.startsWith('#') && (cleanName.length == 7 || cleanName.length == 9)) {
        try {
          String hex = cleanName.replaceAll('#', '');
          if (hex.length == 6) hex = 'FF$hex';
          return Color(int.parse(hex, radix: 16));
        } catch (_) {
          return Colors.grey;
        }
      }
      return Colors.grey;
  }
}
}