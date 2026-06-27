import 'dart:math';

import 'package:flutter/material.dart';

import '../../../data/models/category_model.dart';
import '../../../../categories/presentation/widgets/category/category_card.dart';

class CategoryList extends StatefulWidget {
  const CategoryList({
    super.key,
    required this.categories,
  });

  final List<CategoryModel> categories;

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  late final PageController _pageController;

  int _page = 0;

  static const int _itemsPerPage = 6;

  @override
  void initState() {
    super.initState();

    _pageController = PageController(
      viewportFraction: .99,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.categories.isEmpty) {
      return const SizedBox.shrink();
    }

    final totalPages =
        (widget.categories.length / _itemsPerPage).ceil();

    return Column(
      children: [
        SizedBox(
          height: 345,
          child: PageView.builder(
            controller: _pageController,
            physics: const BouncingScrollPhysics(),
            padEnds: false,
            itemCount: totalPages,
            onPageChanged: (page) {
              setState(() => _page = page);
            },
            itemBuilder: (_, pageIndex) {
              final start = pageIndex * _itemsPerPage;

              final end = min(
                start + _itemsPerPage,
                widget.categories.length,
              );

              final items = widget.categories.sublist(
                start,
                end,
              );

              return GridView.builder(
                padding: const EdgeInsets.symmetric(
                  horizontal: 2,
                  vertical: 2,
                ),
                physics:
                    const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 10,
                  childAspectRatio: .76,
                ),
                itemBuilder: (_, index) {
                  return CategoryCard(
                    category: items[index],
                    onTap: () {
                      // Home handles navigation
                    },
                  );
                },
              );
            },
          ),
        ),

        const SizedBox(height: 10),

        AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          child: Row(
            key: ValueKey(_page),
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              totalPages,
              (index) {
                final selected = index == _page;

                return AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 3,
                  ),
                  width: selected ? 18 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.black
                        : Colors.grey.shade300,
                    borderRadius:
                        BorderRadius.circular(100),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}