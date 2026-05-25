import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../Core/Utils/app_text_styles.dart';
import '../../../../../Core/app_paddings/app_padding.dart';
import '../../../../../Core/Utils/app_sizes.dart';
import '../../View/wediget/article_list.dart';
import '../../View/wediget/filter.dart';
import '../../data/model_explore.dart';
import '../manager/search_cubit.dart';
import '../manager/search_state.dart';
import 'wediget/search_text_field.dart';
import 'wediget/search_empty_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _selectedCategory = 'All';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            _buildSearchBar(context),
            Expanded(
              child: BlocBuilder<SearchCubit, SearchState>(
                builder: (context, state) {
                  if (state is SearchInitial) {
                    return const SearchEmptyState();
                  }
                  if (state is SearchLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (state is SearchSuccess) {
                    return _buildSearchResults(state.articles);
                  }
                  if (state is SearchError) {
                    return SearchEmptyState(query: _controller.text);
                  }
                  return const SearchEmptyState();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
  Widget _buildSearchBar(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        final isResults = state is SearchSuccess;

        return Container(
          color: Colors.white,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            children: [
              if (isResults)
                IconButton(
                  onPressed: () {
                    context.read<SearchCubit>().clearSearch();
                    _controller.clear();
                    setState(() => _selectedCategory = 'All');
                  },
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                ),
              Expanded(
                child: isResults
                    ? Center(
                        child: Text(
                          'Search results',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            color: Colors.black,
                          ),
                        ),
                      )
                    : Padding(
                        padding: EdgeInsets.only(left: 8.w),
                        child: SearchTextField(
                          controller: _controller,
                          onChanged: (val) =>
                              context.read<SearchCubit>().onQueryChanged(val),
                          onClear: () {
                            _controller.clear();
                            context.read<SearchCubit>().clearSearch();
                          },
                        ),
                      ),
              ),
              if (!isResults)
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        color: const Color(0xFF2D5BD0),
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              else
                const SizedBox(width: 48), // Balancing back button
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchResults(List<ArticleModel> articles) {
    final Map<String, List<ArticleModel>> grouped = {
      'All': articles,
      'Travel': articles.where((a) => a.category == 'travel').toList(),
      'Technology': articles.where((a) => a.category == 'technology').toList(),
      'Science': articles.where((a) => a.category == 'science').toList(),
    };

    final displayed = grouped[_selectedCategory] ?? articles;

    final counts = grouped.map((k, v) => MapEntry(k, v.length));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        CategoryFilterBar(
          selectedCategory: _selectedCategory,
          onCategorySelected: (cat) => setState(() => _selectedCategory = cat),
          customCategories: const ['All', 'Travel', 'Technology', 'Science'],
          counts: counts,
        ),
        SizedBox(height: 16.h),
        Expanded(
          child: displayed.isEmpty
              ? SearchEmptyState(query: _controller.text)
              : ListView.separated(
            padding: AppPaddings.horizontal20,
            itemCount: displayed.length,
            separatorBuilder: (_, __) => Column(
              children: [
                SizedBox(height: 16.h),
                Divider(color: Colors.grey.shade100, height: 1),
                SizedBox(height: 16.h),
              ],
            ),
            itemBuilder: (context, index) =>
                ArticleListItem(article: displayed[index]),
          ),
        ),
      ],
    );
  }
}
