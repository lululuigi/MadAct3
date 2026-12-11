# mad_act3 — Kapampangan Dishes

A Flutter activity app that presents seven Kapampangan dishes in a responsive
card grid. Each card shows a Material icon, the dish name, a short description,
and a **View details** button that opens a dialog with the full description.

The app is built with Material 3, supports light and dark themes, adapts to
phones and tablets in both orientations, and scales up to 2.0 text without
overflow. All content is bundled locally; there are no network requests, API
keys, or external image assets.

## Requirements and running

- Flutter 3.47 or newer (Dart 3.13 or newer, per `pubspec.yaml`)
- No backend or environment variables are required

```sh
flutter pub get
flutter run
```

Static analysis and tests:

```sh
flutter analyze
flutter test
```

## Project structure

```text
lib/
  main.dart                      # App entry point and MaterialApp
  data/sample_items.dart         # Hard-coded list of the seven dishes
  models/item.dart               # Item model (title, description, icon, action label)
  screens/dish_grid_screen.dart  # Responsive GridView and About dialog
  theme/app_theme.dart           # Material 3 light/dark themes
  widgets/dish_card.dart         # Reusable card widget
  widgets/item_details_dialog.dart
test/widget_test.dart            # Data, layout, interaction, and accessibility tests
```

`DishCard` receives an `Item` and an `onActionPressed` callback. It does not
know how details are presented, so the card can be reused in another screen
without carrying dialog or navigation code.

## Why GridView instead of ListView

The seven dishes are peers with a similar amount of content: a short title, a
two-sentence description, and one action. A grid makes better use of horizontal
space, lets users scan several dishes at once on tablets, and keeps the cards
visually consistent. A `ListView` would stretch each card across the full width
and force more vertical scrolling.

Material Design's adaptive layout guidance recommends responding to available
window space rather than hard-coding device types. This app uses
`SliverGridDelegateWithMaxCrossAxisExtent` with a 420dp maximum tile width, so
the column count changes automatically:

- narrow phone portrait: 1 column
- small phone landscape: 2 columns
- tablet portrait: 2 columns
- tablet or large phone landscape: 3 columns

`GridView.builder` also creates tiles lazily, so only visible cards are built.
References:

- Material 3, applying layout / window size classes:
  https://m3.material.io/foundations/layout/applying-layout/window-size-classes
- Material 3, accessibility basics:
  https://m3.material.io/foundations/accessible-design/accessibility-basics

## Design decisions

- **Responsive tiles.** A 16dp page padding and 12dp gaps keep spacing
  consistent. `maxCrossAxisExtent: 420` gives readable line lengths on wide
  screens while still producing one comfortable column on a phone.
- **Stable card footprint.** Tiles use a `mainAxisExtent` computed from the
  active `TextScaler`: `310 + 150 * (scaledTextFactor - 1)`, clamped to a 1.0–2.0
  range. The extra height reserves room for wrapped titles and larger buttons.
  The description sits in an `Expanded` and is capped at four lines, so it
  shrinks or ellipsizes instead of pushing the button out of the card.
- **No overflow at large text.** Titles wrap to at most two lines with an
  ellipsis, action labels stay on one line with an ellipsis, and the details
  dialog is scrollable. The AppBar title is also constrained to one line. These
  choices keep content inside its bounds at a 2.0 text scale.
- **Clear hierarchy.** The dish name uses a bold `titleLarge` style, the
  description uses the lower-emphasis `onSurfaceVariant` color, and the primary
  action uses a filled button. The app bar title is smaller than card titles so
  the content remains the focus.
- **Contrast in both themes.** Light and dark `ColorScheme`s are generated from
  one warm seed color with `ColorScheme.fromSeed`. Components read semantic
  color roles (`primaryContainer`, `onSurfaceVariant`, `outlineVariant`,
  `surfaceContainerLow`) rather than hard-coded text colors. Theme mode follows
  the system setting.
- **Accessibility.** Each card exposes one semantics label containing the dish
  name and full description; the decorative icon is excluded from semantics.
  The action button announces "View details: <dish>". The icon-only About
  button has an "About this app" tooltip. Buttons and the icon button have at
  least 48dp tap targets, following Material's touch target guidance and WCAG
  target-size advice. Text does not rely on color alone for meaning.
- **Responsible content.** The data is a hard-coded `const` list. The only
  visual assets are built-in Material Icons. There are no network images,
  secrets, permissions, or third-party services.

Accessibility references:

- Material 3, accessibility basics (including 48dp touch targets):
  https://m3.material.io/foundations/accessible-design/accessibility-basics
- WCAG 2.2, target size minimum:
  https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- WCAG 2.2, resize text (200%):
  https://www.w3.org/WAI/WCAG22/Understanding/resize-text.html

## Testing

The automated suite in `test/widget_test.dart` covers:

- The data list contains exactly the seven required dishes, with non-empty
  descriptions and action labels and seven distinct icons.
- The grid renders and scrolls through every card without overflow at 1.0 and
  2.0 text scale on:
  - small phone: 320 × 568 portrait and 568 × 320 landscape
  - large phone: 430 × 932 portrait and 932 × 430 landscape
  - tablet: 800 × 1280 portrait and 1280 × 800 landscape
- The layout uses a `SliverGridDelegateWithMaxCrossAxisExtent` delegate.
- A card button opens the details dialog for the correct dish, and the dialog
  does not overflow at 2.0 text scale on a small phone.
- The icon-only About button has a tooltip, opens the About dialog, and meets
  the 48dp target size.
- Cards expose readable semantics labels, and the action button includes the
  dish name in its accessible label.

These are layout and behavior checks, not pixel-perfect visual tests. Use the
manual checklist below to verify appearance and assistive technology on a real
device or emulator. Suggested checks: switch between light and dark mode, set
the system font scale to 200%, rotate the device, activate every card button,
confirm the dialog scrolls, and test with TalkBack or VoiceOver.

### Manual checklist

| Device or emulator | Screen size | Orientation | Result |
| --- | --- | --- | --- |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |
|  |  |  |  |

## Credits

- Flutter framework: https://flutter.dev
- Material Icons, distributed with Flutter, are licensed under the Apache
  License 2.0: https://www.apache.org/licenses/LICENSE-2.0
- No other assets or third-party packages are used for the UI.

## Known limitations and possible fixes

| Limitation | Possible fix |
| --- | --- |
| Card descriptions are deliberately truncated after four lines on narrow screens or at 2.0 text scale. The full text is always available in the dialog. | Use a detail page or a bottom sheet with expandable text, or allow cards to size to their own content with a masonry layout. |
| Tile height is tuned for a text scale up to 2.0. Larger accessibility scales are not covered by the automated layout tests. | Measure each card with a `TextPainter` or use an adaptive grid package that supports intrinsic tile heights, then add tests at 2.5–3.0 scale. |
| The interface and dish descriptions are English-only. | Add `flutter_localizations`, extract strings to ARB files, and provide a Kapampangan or Filipino translation. |
| There is no persistence, search, or filtering; the content is a fixed sample list. | Add a repository layer and local storage, then introduce a search field and filters. |
| Layout tests check for overflow but do not compare screenshots, so color or spacing regressions could go unnoticed. | Add golden tests for representative light/dark, phone/tablet, and text-scale combinations. |
| Visual verification with a screen reader was not automated. | Run TalkBack/VoiceOver checks on a device and add integration tests with the accessibility guidelines in mind. |

## Reflection

My Kapampangan dishes app shows seven local dishes in reusable cards, which can help younger people and visitors learn about foods like sisig, bringhe, and buro. I chose GridView over ListView because the cards are short and a grid uses the space better on tablets and in landscape, with the column count adjusting to the screen width. For accessibility, I used Semantics labels, tooltips, 48dp tap targets, dark mode, and layouts tested at a 2.0 text scale so larger text does not cause overflow. I used only built-in Material Icons and no network images, so the app uses almost no data and should run on low-end phones, but the icons do not show what the real dishes look like. A risk is that short descriptions can oversimplify these dishes, and the app is no help to people without smartphones, so I checked the descriptions for accuracy myself. When I tested on emulator, I noticed that when the phone is stood up, the gridview layout isnt seen the cards are shown in a singular column but when you turn the phone sideways in a landscape the cards are shown in 3 colums per row, and one known limitation is that when the screen is smaller the gridview layout feature isnt used as expected since the screen is too narrow unless the user turn the phone sideways. To fix these, I would move the data to a JSON file or database, add properly credited photos, and ask Kapampangan locals to review the descriptions. All assets are credited, nothing sensitive is hard-coded, and my Git commits show how the app was built, so I take responsibility for any remaining problems.
