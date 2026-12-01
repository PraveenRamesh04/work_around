# work_around

A Flutter job finder that shows how far each opening is from you, or from any place you type.

![work_around: jobs sorted by distance](docs/banner.png)

## Features

- **List or map.** Jobs come sorted nearest first, each with a distance badge; the map tab shows them as pins with a preview card.
- **Search and filter.** Search by keyword and limit results to a radius.
- **Search from somewhere else.** Type a place and distances are measured from there.
- **No silent dead end.** When nothing falls inside the radius, the list shows broader results and says so. If a request fails, the last saved results appear with a retry banner.
- **Read, share, apply.** Open a job for its details, share it, or follow the apply link to the source site.

## Built with

Dart · Flutter · provider and state_notifier · go_router · built_value · flutter_map · geolocator · sembast · neopop

## Run it

Needs: Flutter 3.47 (tested with 3.47.5), Chrome, and your own key for the [JSearch API](https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch) on RapidAPI.

```bash
git clone https://github.com/PraveenRamesh04/work_around.git
cd work_around
flutter pub get
flutter run -d chrome --dart-define=RAPID_API_KEY=your_key
```

Without a valid key the app opens, but job requests are rejected and there is nothing to list.

Run the tests with `flutter test`.

## How it works

- The app asks for your position. If it cannot get one, it measures from a default point in Chennai until you type a place.
- Typed places are turned into coordinates with OpenStreetMap's Nominatim service.
- Job results come from JSearch. The app computes each distance on the device (haversine formula), drops jobs outside the radius and sorts the rest.
- Each non-empty result set replaces the local sembast cache (a file on native platforms, browser storage on the web).

## Highlights

Radius search on top of a request that carries no coordinates: the filtering happens on the device, and an empty radius triggers a second, keyword-only search that the screen labels as broader results. The cache is overwritten only when new results arrive, so an empty response does not wipe saved jobs.

## Not finished yet

- The search request asks for jobs "near me" without sending a location, so what comes back around a typed place depends on the API.
- Reloading the web app on any screen other than the start screen breaks searching, because services are set up only there. Open the app from its start screen again.
- Android and iOS do not declare location permission yet, so device location does not work there. Android release builds also lack the internet permission, and the macOS build lacks the network client entitlement. The steps above use the web build.
- The map shows no on-screen tile attribution; it needs adding before the app is deployed publicly.
- Arabic strings are included, but the app is fixed to English.
- No saved jobs, sign-in or push notifications. Some related interfaces, packages and placeholder pages are in the code but not used.

## Credits

- Job data: [JSearch](https://rapidapi.com/letscrape-6bRBa3QguO5/api/jsearch) on RapidAPI.
- Place search: [Nominatim](https://nominatim.org/), data © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors.
- Map tiles: [CARTO](https://carto.com/attributions) Dark Matter, data © OpenStreetMap contributors.
- Buttons: [neopop](https://github.com/CRED-CLUB/neopop-flutter) by CRED (Apache-2.0).
- App icons are the Flutter defaults. Screenshots use made-up jobs and companies.

## License

© 2026 Praveen Ramesh. All rights reserved.
