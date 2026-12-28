import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/theme/responsive.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ResponsiveCardSliverList<T> extends StatelessWidget {
  final List<T> items;
  final Widget Function(BuildContext context, T item, int index) itemBuilder;
  final bool isLoading;
  final bool isLoadingMore;
  final double spacing;
  final Key? Function(T item, int index)? itemKeyBuilder;
  final double bottomPadding;

  const ResponsiveCardSliverList({
    required this.items,
    required this.itemBuilder,
    super.key,
    this.isLoading = false,
    this.isLoadingMore = false,
    this.spacing = 14.0,
    this.itemKeyBuilder,
    this.bottomPadding = 0.0,
  });

  @override
  Widget build(BuildContext context) {
    final isTablet = Responsive.isTabletOrWider(
      MediaQuery.sizeOf(context).width,
    );
    final rowCount = isTablet ? (items.length + 1) ~/ 2 : items.length;

    final listSliver = SliverList.separated(
      itemCount: rowCount,
      separatorBuilder: (_, _) => SizedBox(height: spacing),
      itemBuilder: (context, index) {
        Widget row;
        if (!isTablet) {
          final item = items[index];
          final child = itemBuilder(context, item, index);
          final key = itemKeyBuilder?.call(item, index);
          row = key != null ? KeyedSubtree(key: key, child: child) : child;
        } else {
          final firstIndex = index * 2;
          final secondIndex = firstIndex + 1;
          final firstItem = items[firstIndex];
          final hasSecond = secondIndex < items.length;
          row = Row(
            key: itemKeyBuilder != null
                ? ValueKey<String>(
                    '${itemKeyBuilder!(firstItem, firstIndex)}-'
                    '${hasSecond ? itemKeyBuilder!(items[secondIndex], secondIndex) : 'end'}',
                  )
                : null,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: spacing,
            children: [
              Expanded(child: itemBuilder(context, firstItem, firstIndex)),
              Expanded(
                child: hasSecond
                    ? itemBuilder(context, items[secondIndex], secondIndex)
                    : const SizedBox.shrink(),
              ),
            ],
          );
        }

        return isLoading ? RepaintBoundary(child: Skeletonizer(child: row)) : row;
      },
    );

    if (!isLoadingMore && bottomPadding <= 0) {
      return listSliver;
    }

    return SliverMainAxisGroup(
      slivers: [
        listSliver,
        if (isLoadingMore) const SliverToBoxAdapter(child: _LoadMoreFooter()),
        if (bottomPadding > 0)
          SliverToBoxAdapter(child: SizedBox(height: bottomPadding)),
      ],
    );
  }
}

class _LoadMoreFooter extends StatelessWidget {
  const _LoadMoreFooter();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 20),
    child: Center(
      child: SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          valueColor: AlwaysStoppedAnimation<Color>(context.colors.primary),
        ),
      ),
    ),
  );
}
