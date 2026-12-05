import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

const _background = Color(0xFFFFF8FA);
const _surface = Color(0xFFFFFDFD);
const _ink = Color(0xFF34252C);
const _accent = Color(0xFF9C315C);
const _muted = Color(0xFF6F5460);
const _border = Color(0xFFEFDCE4);

const _headline = TextStyle(
  fontFamily: 'Georgia',
  fontSize: 38,
  color: _ink,
  height: 1.08,
);
const _brandStyle = TextStyle(
  color: _accent,
  fontSize: 12,
  fontWeight: FontWeight.w700,
  letterSpacing: 2,
);

const _bags = {
  '42': Bag(
    brand: 'Chanel',
    name: 'Classic Flap',
    image: 'assets/images/chanel-classic-flap.jpg',
    description:
        'Нежно-розовая стёганая сумка на золотистой цепочке. '
        'Шёлковый бант дополняет образ.',
  ),
  '43': Bag(
    brand: 'Hermès',
    name: 'Birkin 30',
    image: 'assets/images/hermes-birkin.jpg',
    description:
        'Ярко-розовая сумка с короткими ручками, серебристой '
        'фурнитурой и шёлковой лентой на ручке.',
  ),
};

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const CatalogScreen(),
      routes: [
        GoRoute(
          path: 'products/:id',
          builder: (context, state) {
            final id = state.pathParameters['id']!;
            final bag = _bags[id];

            if (bag == null) {
              return UnavailableScreen(
                title: 'Сумка не найдена',
                message: 'В каталоге нет сумки с артикулом $id.',
              );
            }

            return BagScreen(id: id, bag: bag);
          },
        ),
      ],
    ),
  ],
  errorBuilder: (context, state) => const UnavailableScreen(
    title: 'Ссылка не найдена',
    message: 'Открой каталог, чтобы посмотреть сумки.',
  ),
);

void main() => runApp(const BagCatalogApp());

class BagCatalogApp extends StatelessWidget {
  const BagCatalogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Каталог сумок',
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _accent,
          surface: _surface,
        ),
        scaffoldBackgroundColor: _background,
        appBarTheme: const AppBarThemeData(
          backgroundColor: _background,
          foregroundColor: _ink,
          scrolledUnderElevation: 0,
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: _accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
        ),
      ),
    );
  }
}

class Bag {
  const Bag({
    required this.brand,
    required this.name,
    required this.image,
    required this.description,
  });

  final String brand;
  final String name;
  final String image;
  final String description;
}

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 496),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
              children: [
                const Text('Каталог сумок', style: _headline),
                const SizedBox(height: 14),
                const Divider(color: _border, height: 1),
                const SizedBox(height: 20),
                for (final entry in _bags.entries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: BagTile(id: entry.key, bag: entry.value),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BagTile extends StatelessWidget {
  const BagTile({super.key, required this.id, required this.bag});

  final String id;
  final Bag bag;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: _surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: _border),
      ),
      child: InkWell(
        onTap: () => context.push('/products/$id'),
        child: Row(
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 1,
                child: Ink.image(
                  image: AssetImage(bag.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(bag.brand, style: _brandStyle),
                    const SizedBox(height: 6),
                    Text(bag.name, style: _headline.copyWith(fontSize: 24)),
                    const SizedBox(height: 12),
                    const Icon(Icons.chevron_right_rounded, color: _accent),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BagScreen extends StatelessWidget {
  const BagScreen({super.key, required this.id, required this.bag});

  final String id;
  final Bag bag;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Карточка сумки')),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 496),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Image.asset(
                      bag.image,
                      fit: BoxFit.cover,
                      semanticLabel: '${bag.brand} ${bag.name}',
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Text(bag.brand, style: _brandStyle),
                const SizedBox(height: 6),
                Text(bag.name, style: _headline),
                const SizedBox(height: 14),
                Text(
                  bag.description,
                  style: const TextStyle(
                    color: _ink,
                    fontSize: 16,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 16),
                Text('Артикул $id', style: const TextStyle(color: _muted)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class UnavailableScreen extends StatelessWidget {
  const UnavailableScreen({
    super.key,
    required this.title,
    required this.message,
  });

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        top: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 32,
                  backgroundColor: _border,
                  child: Icon(Icons.shopping_bag_outlined, color: _accent),
                ),
                const SizedBox(height: 20),
                Text(
                  title,
                  style: _headline.copyWith(fontSize: 28),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                Text(
                  message,
                  style: const TextStyle(color: _muted),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () => context.go('/'),
                  child: const Text('В каталог'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
