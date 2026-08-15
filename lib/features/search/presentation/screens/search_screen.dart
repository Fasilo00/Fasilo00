import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_dimensions.dart';
import '../../../../shared/widgets/empty_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Padding(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search courses, books, notes...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _isSearching = false);
                      }
                    )
                  : null,
              ),
              onChanged: (val) {
                setState(() {
                  _isSearching = val.isNotEmpty;
                });
              },
            ),
            const SizedBox(height: AppDimensions.spacing24),
            Expanded(
              child: _isSearching
                  ? const EmptyState(
                      icon: Icons.search_off,
                      title: 'No resources found',
                      message: 'Try a different keyword or remove filters.',
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Recent Searches', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: AppDimensions.spacing12),
                        Wrap(
                          spacing: AppDimensions.spacing8,
                          runSpacing: AppDimensions.spacing8,
                          children: [
                            ActionChip(label: const Text('Digital Logic'), onPressed: () {}),
                            ActionChip(label: const Text('Physics Notes'), onPressed: () {}),
                            ActionChip(label: const Text('Boolean Algebra'), onPressed: () {}),
                          ],
                        ),
                        const SizedBox(height: AppDimensions.spacing32),
                        const Text('Categories', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        const SizedBox(height: AppDimensions.spacing12),
                        ListTile(leading: const Icon(Icons.menu_book), title: const Text('Courses'), onTap: (){}, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), tileColor: Colors.white),
                        const SizedBox(height: 8),
                        ListTile(leading: const Icon(Icons.edit_document), title: const Text('Lecture Notes'), onTap: (){}, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), tileColor: Colors.white),
                        const SizedBox(height: 8),
                        ListTile(leading: const Icon(Icons.play_circle), title: const Text('Videos'), onTap: (){}, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)), tileColor: Colors.white),
                      ],
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
