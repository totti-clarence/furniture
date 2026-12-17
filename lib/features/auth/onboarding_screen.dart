import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/app_widgets.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int _page = 0;

  static const int _totalPages = 4;

  void _goToPage(int index) {
    _controller.animateToPage(
      index,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _next() {
    if (_page < _totalPages - 1) {
      _goToPage(_page + 1);
    } else {
      context.push('/sign-up');
    }
  }

  void _previous() {
    if (_page > 0) _goToPage(_page - 1);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Barre "Skip" visible sur les écrans 1 à 3 (comme sur Behance)
            SizedBox(
              height: 40,
              child: _page == 0
                  ? const SizedBox.shrink()
                  : Align(
                      alignment: Alignment.centerRight,
                      child: Padding(
                        padding: const EdgeInsets.only(right: 24),
                        child: GestureDetector(
                          onTap: () => context.push('/sign-up'),
                          child: const Text(
                            'Skip',
                            style: TextStyle(
                              fontSize: 14,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => _page = i),
                children: const [
                  _WelcomePage(),
                  _PreviewPage(
                    title: 'Seamless Shopping\nExperience',
                    subtitle:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                    preview: _ShoppingPreview(),
                    dotIndex: 0,
                  ),
                  _PreviewPage(
                    title: 'Swift and Reliable\nDelivery',
                    subtitle:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                    preview: _DeliveryPreview(),
                    dotIndex: 1,
                  ),
                  _PreviewPage(
                    title: "Wishlist: Where Your\nHome's Dreams Begin",
                    subtitle:
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
                    preview: _WishlistPreview(),
                    dotIndex: 2,
                  ),
                ],
              ),
            ),
            // Bas de page : dots + flèches (sauf page 0 qui a son CTA)
            if (_page > 0)
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _CircleNavButton(
                      icon: Icons.arrow_back,
                      onTap: _previous,
                      outlined: true,
                    ),
                    _PageDots(count: 3, activeIndex: _page - 1),
                    _CircleNavButton(
                      icon: Icons.arrow_forward,
                      onTap: _next,
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PAGE 0 — Welcome ("Let's Get Started")
// ---------------------------------------------------------------------------
class _WelcomePage extends StatelessWidget {
  const _WelcomePage();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            flex: 6,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // Cercle décoratif en haut à gauche
                Positioned(
                  top: 0,
                  left: -40,
                  child: Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                  ),
                ),
                // Cercle décoratif bas droite
                Positioned(
                  bottom: 0,
                  right: -50,
                  child: Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColors.border, width: 1),
                    ),
                  ),
                ),
                // Grande image ovale centrale
                ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.elliptical(140, 175)),
                  child: Image.network(
                    'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=700',
                    width: 260,
                    height: 340,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      width: 260,
                      height: 340,
                      color: AppColors.surface,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.chair_outlined,
                        size: 80,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ),
                // Petite image flottante en haut à droite
                Positioned(
                  top: 8,
                  right: 4,
                  child: ClipOval(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=300',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 72,
                        height: 72,
                        color: AppColors.surface,
                      ),
                    ),
                  ),
                ),
                // Petite image flottante en bas à gauche
                Positioned(
                  bottom: 12,
                  left: 0,
                  child: ClipOval(
                    child: Image.network(
                      'https://images.unsplash.com/photo-1567538096630-e0c55bd6374c?w=300',
                      width: 64,
                      height: 64,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 64,
                        height: 64,
                        color: AppColors.surface,
                      ),
                    ),
                  ),
                ),
                // Bouton flèche diagonale vert
                Positioned(
                  bottom: 28,
                  right: 18,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.arrow_outward,
                      color: Colors.white,
                      size: 22,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'The Furniture App That\nElevates Your Home',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            label: "Let's Get Started",
            onPressed: () => context.push('/sign-up'),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Already have an account? ',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              GestureDetector(
                onTap: () => context.push('/sign-in'),
                child: const Text(
                  'Sign In',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// PAGE 1, 2, 3 — Template commun : aperçu téléphone + titre + sous-titre
// ---------------------------------------------------------------------------
class _PreviewPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget preview;
  final int dotIndex;

  const _PreviewPage({
    required this.title,
    required this.subtitle,
    required this.preview,
    required this.dotIndex,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            flex: 6,
            child: Center(
              child: _PhoneFrame(child: preview),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            subtitle,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
              color: AppColors.textSecondary,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Cadre téléphone (maquette)
// ---------------------------------------------------------------------------
class _PhoneFrame extends StatelessWidget {
  final Widget child;
  const _PhoneFrame({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(34),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Dynamic island / notch
              Container(
                width: 54,
                height: 12,
                decoration: BoxDecoration(
                  color: const Color(0xFF111111),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 8),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Maquette 1 : Seamless Shopping (Home)
// ---------------------------------------------------------------------------
class _ShoppingPreview extends StatelessWidget {
  const _ShoppingPreview();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Localisation
        Row(
          children: const [
            Icon(Icons.location_on, size: 10, color: AppColors.textSecondary),
            SizedBox(width: 2),
            Text(
              'New York, USA',
              style: TextStyle(fontSize: 7, color: AppColors.textSecondary),
            ),
            Spacer(),
            Icon(Icons.notifications_none, size: 10, color: AppColors.textPrimary),
          ],
        ),
        const SizedBox(height: 6),
        // Search bar
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: const [
              Icon(Icons.search, size: 10, color: AppColors.textSecondary),
              SizedBox(width: 4),
              Text(
                'Search Furniture...',
                style: TextStyle(fontSize: 7, color: AppColors.textSecondary),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        // New Collection
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'New Collection',
                      style: TextStyle(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Discount 50% for\nthe first transaction',
                      style: TextStyle(
                        fontSize: 6,
                        color: AppColors.textSecondary,
                        height: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        'Shop Now',
                        style: TextStyle(fontSize: 6, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 54,
                height: 46,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(
                  Icons.chair,
                  size: 28,
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Category
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Category',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Text(
              'See All',
              style: TextStyle(fontSize: 6, color: AppColors.textSecondary),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            _MiniCategory(icon: Icons.weekend, label: 'Sofa'),
            _MiniCategory(icon: Icons.chair_alt, label: 'Chair'),
            _MiniCategory(icon: Icons.light, label: 'Lamp'),
            _MiniCategory(icon: Icons.kitchen, label: 'Cupboard'),
          ],
        ),
      ],
    );
  }
}

class _MiniCategory extends StatelessWidget {
  final IconData icon;
  final String label;
  const _MiniCategory({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: const BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 14, color: AppColors.primary),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(fontSize: 6, color: AppColors.textSecondary),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------------------
// Maquette 2 : Swift and Reliable Delivery (Track Order)
// ---------------------------------------------------------------------------
class _DeliveryPreview extends StatelessWidget {
  const _DeliveryPreview();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.arrow_back, size: 10, color: AppColors.textPrimary),
            Spacer(),
            Text(
              'Track Order',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Spacer(),
            SizedBox(width: 10),
          ],
        ),
        const SizedBox(height: 8),
        // Produit
        Row(
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Icon(Icons.chair, size: 16, color: AppColors.primary),
            ),
            const SizedBox(width: 6),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  'Arm Chair',
                  style: TextStyle(
                    fontSize: 7,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  'Chair | Qty : 02 pcs',
                  style: TextStyle(fontSize: 6, color: AppColors.textSecondary),
                ),
                Text(
                  '\$180.00',
                  style: TextStyle(
                    fontSize: 7,
                    fontWeight: FontWeight.w700,
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Order Details
        const Text(
          'Order Details',
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Expected Delivery Date',
              style: TextStyle(fontSize: 6, color: AppColors.textSecondary),
            ),
            Text(
              '03 Sep 2023',
              style: TextStyle(
                fontSize: 6,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              'Tracking ID',
              style: TextStyle(fontSize: 6, color: AppColors.textSecondary),
            ),
            Text(
              'TRK452126542',
              style: TextStyle(
                fontSize: 6,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Order Status',
          style: TextStyle(
            fontSize: 7,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        const _TimelineRow(
          title: 'Order Placed',
          subtitle: '23 Sep 2023, 04:25 PM',
          icon: Icons.check_circle,
          active: true,
        ),
        const _TimelineRow(
          title: 'In Progress',
          subtitle: '23 Sep 2023, 03:54 PM',
          icon: Icons.radio_button_unchecked,
          active: true,
        ),
        const _TimelineRow(
          title: 'Shipped',
          subtitle: '23 Sep 2023',
          icon: Icons.local_shipping_outlined,
          active: false,
        ),
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool active;

  const _TimelineRow({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.active,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(
            icon,
            size: 12,
            color: active ? AppColors.primary : AppColors.textSecondary,
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 6.5,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(
                    fontSize: 5.5,
                    color: AppColors.textSecondary,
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

// ---------------------------------------------------------------------------
// Maquette 3 : Wishlist
// ---------------------------------------------------------------------------
class _WishlistPreview extends StatelessWidget {
  const _WishlistPreview();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Icon(Icons.arrow_back, size: 10, color: AppColors.textPrimary),
            Spacer(),
            Text(
              'My Wishlist',
              style: TextStyle(
                fontSize: 8,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            Spacer(),
            SizedBox(width: 10),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            _FilterChip(label: 'All', active: false),
            SizedBox(width: 4),
            _FilterChip(label: 'Chair', active: true),
            SizedBox(width: 4),
            _FilterChip(label: 'Sofa', active: false),
            SizedBox(width: 4),
            _FilterChip(label: 'Lamp', active: false),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: const [
            Expanded(
              child: _WishlistCard(
                name: 'Arm Chair',
                price: '\$180.00',
                rating: '4.9',
                icon: Icons.chair,
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              child: _WishlistCard(
                name: 'Sofa Chair',
                price: '\$120.00',
                rating: '5.0',
                icon: Icons.weekend,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Row(
          children: const [
            Expanded(
              child: _WishlistCard(
                name: 'Wood Chair',
                price: '\$110.00',
                rating: '4.9',
                icon: Icons.event_seat,
              ),
            ),
            SizedBox(width: 6),
            Expanded(
              child: _WishlistCard(
                name: 'Grey Chair',
                price: '\$200.00',
                rating: '5.0',
                icon: Icons.chair_alt,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  const _FilterChip({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: active ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 6,
          color: active ? Colors.white : AppColors.textSecondary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _WishlistCard extends StatelessWidget {
  final String name;
  final String price;
  final String rating;
  final IconData icon;

  const _WishlistCard({
    required this.name,
    required this.price,
    required this.rating,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.topRight,
            child: Icon(
              Icons.favorite_border,
              size: 9,
              color: AppColors.textSecondary,
            ),
          ),
          Center(
            child: Icon(icon, size: 26, color: AppColors.primary),
          ),
          const SizedBox(height: 4),
          Text(
            name,
            style: const TextStyle(
              fontSize: 6.5,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                price,
                style: const TextStyle(
                  fontSize: 6.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.primary,
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.star, size: 7, color: Colors.amber),
                  const SizedBox(width: 1),
                  Text(
                    rating,
                    style: const TextStyle(
                      fontSize: 5.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Dots + bouton rond de navigation
// ---------------------------------------------------------------------------
class _PageDots extends StatelessWidget {
  final int count;
  final int activeIndex;

  const _PageDots({required this.count, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final active = i == activeIndex;
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 10 : 8,
          height: active ? 10 : 8,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active ? AppColors.primary : AppColors.border,
          ),
        );
      }),
    );
  }
}

class _CircleNavButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool outlined;

  const _CircleNavButton({
    required this.icon,
    required this.onTap,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: outlined ? Colors.transparent : AppColors.primary,
          border: outlined ? Border.all(color: AppColors.border) : null,
        ),
        child: Icon(
          icon,
          size: 20,
          color: outlined ? AppColors.textPrimary : Colors.white,
        ),
      ),
    );
  }
}