import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

/// Function type for building list items without selection state
typedef _ItemBuilder<T> = Widget Function(T item);

/// Function type for building list items with selection state
typedef _ItemBuilderWithSelectionState<T> = Widget Function(T item, bool isSelected);

/// A mixin that provides pagination, search, and selection functionality for lists.
///
/// This mixin should be used with GetxController to manage paginated lists with features like:
/// - Infinite scrolling (Pagination)
/// - Search functionality
/// - Item selection (single and multiple)
/// - Pull-to-refresh
///
/// Type parameter [T] represents the type of items in the list.
mixin ListPaginationState<T> on GetxController implements _PaginationRepository<T> {
  final PaginationStateData<T> state = PaginationStateData<T>(
    items: [],
    isLoading: false,
    currentPage: 1,
    hasMoreItems: true,
  );

  final PaginationStateData<T> searchState = PaginationStateData<T>(
    items: [],
    isLoading: false,
    currentPage: 1,
    hasMoreItems: true,
  );

  RxBool isSearchMode = false.obs;
  RxString searchQuery = "".obs;
  ScrollController scrollController = ScrollController();

  PaginationStateData<T> get currentState => isSearchMode.value ? searchState : state;
  RxList<T> get stateItems => currentState.items;
  RxBool get isLoading => currentState.isLoading;
  bool get hasMoreItems => currentState.hasMoreItems;
  int get currentPage => currentState.currentPage;

  RxBool isSelectionMode = false.obs;
  RxSet<T> selectedItems = RxSet();

  void selectItem(T item) {
    selectedItems.add(item);
    isSelectionMode.value = selectedItems.isNotEmpty;
    if (selectedItems.length == 1) HapticFeedback.vibrate();
  }

  void unselectItem(T item) {
    selectedItems.remove(item);
    isSelectionMode.value = selectedItems.isNotEmpty;
  }

  void toggleSelection(T item) {
    if (isSelected(item)) {
      unselectItem(item);
    } else {
      selectItem(item);
    }
    isSelectionMode.value = selectedItems.isNotEmpty;
  }

  void selectAll() {
    if (selectedItems.length == stateItems.length) return;
    HapticFeedback.vibrate();
    selectedItems.addAll([...stateItems]);
    isSelectionMode.value = true;
  }

  void unselectAll() {
    if (selectedItems.isEmpty) return;
    HapticFeedback.vibrate();
    selectedItems.clear();
    isSelectionMode.value = false;
  }

  bool isSelected(T item) => selectedItems.contains(item);

  @override
  void onInit() {
    scrollController.addListener(() {
      if (scrollController.position.pixels ==
          scrollController.position.maxScrollExtent) {
        fetchItems();
      }
    });

    fetchItems(resetPagination: true);
    super.onInit();
  }

  void setSearchMode(bool set) {
    isSearchMode.value = set;
    searchState.reset();
    unselectAll();
  }

  void search(String query) {
    searchQuery.value = query;
    fetchItems(resetPagination: true);
  }

  Future<void> fetchItems({bool resetPagination = false}) async {
    final bool isLoadMoreRequest = !resetPagination;

    if (currentState.isLoading.value) return;
    if (isLoadMoreRequest && !currentState.hasMoreItems) return;

    int pageToLoad = resetPagination ? 1 : currentPage + 1;

    if (resetPagination) currentState.reset();

    currentState.update(isLoading: true);
    final newItems = isSearchMode.value
        ? await searchItems(searchQuery.value, pageToLoad)
        : await loadItems(pageToLoad);

    if (newItems != null) {
      currentState.add(newItems);
      currentState.update(hasMoreItems: newItems.isNotEmpty, currentPage: pageToLoad);
    }

    currentState.update(isLoading: false);
  }

  void removeItem(T item) {
    searchState.items.remove(item);
    state.items.remove(item);
  }

  Widget list(
      Function itemBuilder, {
        bool reverse = false,
        Widget? listPrefix,
        Widget? noResultFoundState,
      }) {
    assert(itemBuilder is _ItemBuilder || itemBuilder is _ItemBuilderWithSelectionState);
    return Obx(() {
      List<Widget> children = [];
      if (listPrefix != null) children.add(listPrefix);

      if (stateItems.isNotEmpty) {
        children.addAll(
          stateItems.map((item) {
            if (itemBuilder is _ItemBuilder) return itemBuilder(item);
            if (itemBuilder is _ItemBuilderWithSelectionState) {
              return itemBuilder(item, isSelected(item));
            }
            throw UnimplementedError("Unsupported itemBuilder type");
          }),
        );
      }

      return RefreshIndicator(
        onRefresh: () async => fetchItems(resetPagination: true),
        child: Column(
          children: [
            if (stateItems.isEmpty && isLoading.value)
              const Expanded(child: Center(child: CircularProgressIndicator())),

            if (currentState.items.isEmpty && currentState.isLoading.isFalse)
              noResultFoundState ??
                  Expanded(child: Center(child: Text('No $entityNamePlural found'))),

            if (state.items.isNotEmpty)
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: Column(
                    children: reverse ? children.reversed.toList() : children,
                  ),
                ),
              ),

            if (state.items.isNotEmpty && state.isLoading.value)
              Container(
                padding: const EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    SizedBox(width: 8),
                    Text("Loading more..."),
                  ],
                ),
              ),
          ],
        ),
      );
    });
  }
}

/// Class to manage pagination state data
///
/// Handles the state of a paginated list including:
/// - List of items
/// - Loading state
/// - Current page
/// - Whether more items are available
class PaginationStateData<T> {
  /// List of items in the current view
  late final RxList<T> items;

  /// Loading state
  late final RxBool isLoading;

  /// Current page number
  int currentPage;

  /// Whether more items can be loaded
  bool hasMoreItems;

  /// Creates a new instance of PaginationStateData
  ///
  /// [items] Initial list of items
  /// [isLoading] Initial loading state
  /// [currentPage] Initial page number
  /// [hasMoreItems] Whether more items are available
  PaginationStateData({
    required List<T> items,
    required bool isLoading,
    required this.currentPage,
    required this.hasMoreItems,
  }) {
    this.items = items.obs;
    this.isLoading = isLoading.obs;
  }

  /// Updates the state properties
  ///
  /// [isLoading] New loading state
  /// [currentPage] New page number
  /// [hasMoreItems] New value for whether more items are available
  void update({bool? isLoading, int? currentPage, bool? hasMoreItems}) {
    this.isLoading.value = isLoading ?? this.isLoading.value;
    this.currentPage = currentPage ?? this.currentPage;
    this.hasMoreItems = hasMoreItems ?? this.hasMoreItems;
  }

  /// Adds new items to the list
  ///
  /// [items] List of items to add
  void add(List<T> items) {
    this.items.addAll(items);
  }

  /// Resets the state to initial values
  void reset() {
    items.clear();
    isLoading.value = false;
    currentPage = 1;
    hasMoreItems = true;
  }
}

/// Abstract class defining the required methods for pagination repository
///
/// Implementations must provide methods for loading items and searching
abstract class _PaginationRepository<T> {
  /// Loads items for the specified page number
  ///
  /// [pageNumber] The page number to load
  /// Returns a list of items or null if the load failed
  Future<List<T>?> loadItems(int pageNumber);

  /// Searches items with the given query and page number
  ///
  /// [query] The search term
  /// [pageNumber] The page number to load
  /// Returns a list of matching items or null if the search failed
  Future<List<T>?>? searchItems(String query, int pageNumber);

  /// The plural name of the entity being paginated
  /// Used in loading messages and empty state
  String get entityNamePlural;
}
