import 'package:m_kemet/core/extensions/context_extension.dart';
import 'package:m_kemet/core/extensions/sized_box_helper.dart';
import 'package:m_kemet/core/widgets/inputs/default_text_field.dart';
import 'package:m_kemet/core/widgets/sheets/bottom_sheet_drag_handle.dart';
import 'package:m_kemet/generated/l10n.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showSearchableSingleSelectSheet<T>(
  BuildContext context, {
  required String title,
  required List<T> items,
  required String Function(T item) labelBuilder,
  required bool Function(T item) isSelected,
  required ValueChanged<T> onSelected,
  String? searchHint,
  String? emptyText,
  String Function(T item)? subtitleBuilder,
  String Function(T item)? leadingEmojiBuilder,
  bool showSearch = true,
  bool showDividers = false,
  bool Function(T item, String query)? filterMatcher,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: showSearch,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
  ),
  backgroundColor: context.colors.onPrimary,
  builder: (_) => SearchableSingleSelectSheet<T>(
    title: title,
    items: items,
    labelBuilder: labelBuilder,
    isSelected: isSelected,
    onSelected: onSelected,
    searchHint: searchHint,
    emptyText: emptyText,
    subtitleBuilder: subtitleBuilder,
    leadingEmojiBuilder: leadingEmojiBuilder,
    showSearch: showSearch,
    showDividers: showDividers,
    filterMatcher: filterMatcher,
  ),
);

/// Small stateful sheet host solely to own the live search query string.
class SearchableSingleSelectSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final String Function(T item) labelBuilder;
  final bool Function(T item) isSelected;
  final ValueChanged<T> onSelected;
  final String? searchHint;
  final String? emptyText;
  final String Function(T item)? subtitleBuilder;
  final String Function(T item)? leadingEmojiBuilder;
  final bool showSearch;
  final bool showDividers;
  final bool Function(T item, String query)? filterMatcher;

  const SearchableSingleSelectSheet({
    required this.title,
    required this.items,
    required this.labelBuilder,
    required this.isSelected,
    required this.onSelected,
    super.key,
    this.searchHint,
    this.emptyText,
    this.subtitleBuilder,
    this.leadingEmojiBuilder,
    this.showSearch = true,
    this.showDividers = false,
    this.filterMatcher,
  });

  @override
  State<SearchableSingleSelectSheet<T>> createState() =>
      _SearchableSingleSelectSheetState<T>();
}

class _SearchableSingleSelectSheetState<T>
    extends State<SearchableSingleSelectSheet<T>> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final normalizedQuery = _query.trim().toLowerCase();
    final filtered = widget.showSearch && normalizedQuery.isNotEmpty
        ? widget.items.where((item) {
            if (widget.filterMatcher != null) {
              return widget.filterMatcher!(item, normalizedQuery);
            }
            return widget
                .labelBuilder(item)
                .toLowerCase()
                .contains(normalizedQuery);
          }).toList()
        : widget.items;

    final maxHeight =
        MediaQuery.sizeOf(context).height * (widget.showSearch ? 0.7 : 0.55);

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: maxHeight,
            minHeight: widget.showSearch ? maxHeight : 0,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Column(
              mainAxisSize: widget.showSearch
                  ? MainAxisSize.max
                  : MainAxisSize.min,
              children: [
                const BottomSheetDragHandle(),
                12.szH,
                Text(
                  widget.title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (widget.showSearch) ...[
                  16.szH,
                  DefaultTextField(
                    hint: widget.searchHint,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: context.colors.onSurfaceVariant,
                      size: 20,
                    ),
                    onChanged: (val) => setState(() => _query = val ?? ''),
                  ),
                ],
                12.szH,
                Flexible(
                  child: filtered.isEmpty
                      ? Padding(
                          padding: const EdgeInsets.symmetric(vertical: 24),
                          child: Center(
                            child: Text(
                              widget.emptyText ??
                                  S.of(context).noSearchResultsFound,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color: context.colors.onSurfaceVariant,
                              ),
                            ),
                          ),
                        )
                      : CustomScrollView(
                          physics: const BouncingScrollPhysics(),
                          slivers: [
                            if (widget.showDividers)
                              SliverList.separated(
                                itemCount: filtered.length,
                                separatorBuilder: (_, _) =>
                                    const Divider(height: 1),
                                itemBuilder: (context, index) =>
                                    _SelectOptionTile<T>(
                                      item: filtered[index],
                                      labelBuilder: widget.labelBuilder,
                                      isSelected: widget.isSelected,
                                      onSelected: widget.onSelected,
                                      subtitleBuilder: widget.subtitleBuilder,
                                      leadingEmojiBuilder:
                                          widget.leadingEmojiBuilder,
                                      showDividers: widget.showDividers,
                                    ),
                              )
                            else
                              SliverList.builder(
                                itemCount: filtered.length,
                                itemBuilder: (context, index) =>
                                    _SelectOptionTile<T>(
                                      item: filtered[index],
                                      labelBuilder: widget.labelBuilder,
                                      isSelected: widget.isSelected,
                                      onSelected: widget.onSelected,
                                      subtitleBuilder: widget.subtitleBuilder,
                                      leadingEmojiBuilder:
                                          widget.leadingEmojiBuilder,
                                      showDividers: widget.showDividers,
                                    ),
                              ),
                          ],
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SelectOptionTile<T> extends StatelessWidget {
  final T item;
  final String Function(T item) labelBuilder;
  final bool Function(T item) isSelected;
  final ValueChanged<T> onSelected;
  final String Function(T item)? subtitleBuilder;
  final String Function(T item)? leadingEmojiBuilder;
  final bool showDividers;

  const _SelectOptionTile({
    required this.item,
    required this.labelBuilder,
    required this.isSelected,
    required this.onSelected,
    required this.showDividers,
    this.subtitleBuilder,
    this.leadingEmojiBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final selected = isSelected(item);
    final leadingEmoji = leadingEmojiBuilder?.call(item);
    final subtitle = subtitleBuilder?.call(item);

    return ListTile(
      dense: !showDividers,
      contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      leading: leadingEmoji != null
          ? Text(leadingEmoji, style: context.textTheme.headlineSmall)
          : null,
      title: Text(
        labelBuilder(item),
        style: selected
            ? context.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              )
            : context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle,
              style: context.textTheme.bodySmall?.copyWith(
                color: context.colors.onSurfaceVariant,
              ),
            )
          : null,
      trailing: selected
          ? Icon(Icons.check_circle_rounded, color: context.colors.primary)
          : null,
      onTap: () {
        onSelected(item);
        Navigator.pop(context);
      },
    );
  }
}
