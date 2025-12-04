A tiny Apple music clone iOS app that fetches Apple’s Top 100 Most-Played Albums and shows a fast, cache-backed list with details, share, deep-link to Music, and favorites with filtering. Built to demonstrate SwiftUI + MVVM, typed networking, dependency injection, and basic XCTest.


Features

✅ List of albums showing artwork, title, artist, and genre chips

✅ Detail screen with large artwork + extra metadata (genres, release date, advisory, kind)

✅ Open in Music (universal/deep link to Apple Music landing page)

✅ Share album link (ShareLink)

✅ Favorite albums (persisted in UserDefaults)

✅ Filter to show “Favorites only”

✅ Lazy image loading + URLCache with a tiny CachedImageView + activity state

✅ Robust networking: generic Endpoint<Response>, NetworkServicing protocol, NetworkService impl

✅ Error surfacing with an alert helper (AppAlert) and retry

✅ XCTest: basic success & non-200 unit tests using URLProtocol stubbing

✅ Dark Mode & dynamic type friendly



Tech Stack

SwiftUI (navigation, share, async .task)

MVVM with protocol-based DI

URLSession + async/await

URLCache image/data caching

XCTest + URLProtocol stubs
