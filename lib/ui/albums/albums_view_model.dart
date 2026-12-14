import 'package:flutter_riverpod/flutter_riverpod.dart';

class AlbumsState {
  final bool isSearching;
  final String searchQuery;

  const AlbumsState({this.isSearching = false, this.searchQuery = ''});

  AlbumsState copyWith({bool? isSearching, String? searchQuery}) {
    return AlbumsState(
      isSearching: isSearching ?? this.isSearching,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class AlbumsViewModel extends Notifier<AlbumsState> {
  @override
  AlbumsState build() => const AlbumsState();

  void toggleSearch() {
    state = state.copyWith(isSearching: !state.isSearching, searchQuery: '');
  }

  void updateSearchQuery(String query) {
    state = state.copyWith(searchQuery: query);
  }
}

final collectionsViewModelProvider =
    NotifierProvider.autoDispose<AlbumsViewModel, AlbumsState>(
      AlbumsViewModel.new,
    );
