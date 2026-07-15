// lib/core/utils/load_status.dart
//
// PURPOSE
// -------
// Shared loading-state enum used by every provider (MovieProvider,
// WatchlistProvider, FavoritesProvider, ...). Previously each provider
// declared its own identical `enum LoadStatus`, which compiles fine in
// isolation but breaks the moment any single file imports two of those
// providers together (an "ambiguous import" error) — as movie_rail.dart
// now does. One shared definition avoids that entirely.

enum LoadStatus { initial, loading, loaded, error }
