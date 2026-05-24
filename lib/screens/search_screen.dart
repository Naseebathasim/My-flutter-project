import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import '../core/app_actions.dart';
import '../core/app_colors.dart';
import '../widgets/app_logo.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  final List<String> _recentSearches = ['Moto Jacket', 'Cargo Skirts', 'Denim'];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lavender,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Symbols.arrow_back, color: AppColors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const AppBarLogo(),
        actions: [
          IconButton(
            icon: const Icon(Symbols.shopping_bag, color: AppColors.black),
            onPressed: () => goToMainTab(context, 3),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(color: AppColors.black, height: 1.5),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            // Search Input
            Container(
              decoration: BoxDecoration(
                color: AppColors.white,
                border: Border.all(color: AppColors.black, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: TextField(
                controller: _searchController,
                onSubmitted: _runSearch,
                decoration: InputDecoration(
                  hintText: 'Search for styles...',
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  suffixIcon: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Symbols.photo_camera,
                          color: AppColors.black,
                        ),
                        onPressed: () => showAppSnackBar(
                          context,
                          'Image search is ready for demo capture.',
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Symbols.mic, color: AppColors.black),
                        onPressed: () => showAppSnackBar(
                          context,
                          'Voice search is ready for demo input.',
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Bento Grid for Recent and Trending
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Recent Searches
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'RECENT',
                              style: TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                            TextButton(
                              onPressed: _recentSearches.isEmpty
                                  ? null
                                  : () {
                                      setState(_recentSearches.clear);
                                      showAppSnackBar(
                                        context,
                                        'Recent searches cleared.',
                                      );
                                    },
                              child: const Text(
                                'Clear',
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.black45,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        if (_recentSearches.isEmpty)
                          const Text(
                            'No recent searches',
                            style: TextStyle(
                              color: Colors.black45,
                              fontSize: 12,
                            ),
                          )
                        else
                          for (final search in _recentSearches)
                            _buildRecentItem(search),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                // Trending
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      border: Border.all(color: AppColors.black, width: 1.5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'TRENDING',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildTrendTag('Retro'),
                            _buildTrendTag('Oversized'),
                            _buildTrendTag('Utility'),
                            _buildTrendTag('Mesh'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 48),
            Text(
              'STYLES OF THE WEEK',
              style: Theme.of(context).textTheme.headlineLarge,
            ),
            const SizedBox(height: 24),

            // Editorial Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 0.75,
              children: [
                _buildEditorialCard(
                  context,
                  'Hyper-Street',
                  'NEW ARRIVALS',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAoYkGnLuahe5-rd8TsZM_YMYsFmJ6xAglBpVErDfkU1VQVJo-gzO-HSjuzaVEGwirSbRU1UniSJWwMq0rFOIagv0i1lJzlV5V86BK6ZhfF1p3y2O5WKDiJY1WZgg-sWhv-1-1SXkrbuXYb3QYv_p1fNyBmyG2ciTEiA4mLp0bLpN1vnDqGrtBxiMwRw3FCXRNhwL-j_YHrp581yJwtBkh2TlWDC8Ib8z77T3p5eLJaeJL4HznFrE3sPny91E-aFvdLgfjbCRA3V20',
                ),
                _buildEditorialCard(
                  context,
                  'Retro Remix',
                  'EDITORS PICK',
                  'https://lh3.googleusercontent.com/aida-public/AB6AXuAY2UtcLVKMOSAjoAQwgG4gxMXbpJhZVl2VXOGcg7DSptt1L0QbcGT6Vxd3FyHlKBJm1A1-P_le_x2VQkdIZTLhhDGE_bBVI1anLE0jtRStkBn0rj2oEntJtu7pu1O5FR8sVFgATwnLfbkjJBxWiD_i6qS7YCN4m6R-UWqbwPW05rYAEB0L5pNr-HQpGEHwwVHNPXzzRdUZRtWmna4tuFPKDiZggztUvdosGx9JnuOVoW0q3misFR9pEKRUQg80rfW7Xui3QhTJmZg',
                ),
              ],
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  void _runSearch(String query) {
    final trimmedQuery = query.trim();
    if (trimmedQuery.isEmpty) {
      return;
    }

    setState(() {
      _recentSearches.remove(trimmedQuery);
      _recentSearches.insert(0, trimmedQuery);
    });
    showAppSnackBar(context, 'Searching for $trimmedQuery.');
  }

  Widget _buildRecentItem(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: InkWell(
        onTap: () {
          _searchController.text = text;
          _runSearch(text);
        },
        borderRadius: BorderRadius.circular(8),
        child: Row(
          children: [
            const Icon(Symbols.history, size: 14, color: Colors.black26),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTrendTag(String text) {
    return InkWell(
      onTap: () {
        _searchController.text = text;
        _runSearch(text);
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.lavender,
          border: Border.all(color: AppColors.black, width: 1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  Widget _buildEditorialCard(
    BuildContext context,
    String title,
    String subtitle,
    String imageUrl,
  ) {
    return InkWell(
      onTap: () => goToMainTab(context, 1),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.black, width: 1.5),
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 12,
              left: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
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
