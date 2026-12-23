# Menna Elwan portfolio (Flutter Web)

```sh
flutter pub get
flutter run -d chrome
flutter analyze && flutter test
flutter build web --release --no-web-resources-cdn --base-href /portfolio/
```

Every push to `main` is checked and published to <https://menna3lwan.github.io/portfolio/>
by `.github/workflows/deploy.yml` (it commits the build to the `gh-pages` branch). If
Actions is unavailable, run `sh scripts/publish.sh build/web` after building; pull requests run the same checks without publishing.
`--base-href` must match that path.

## Layout

| Folder | Contents |
| --- | --- |
| `lib/content/` | All copy in English and Arabic. Edit text here only. |
| `lib/theme/` | Colour tokens (light and dark) and text styles. |
| `lib/widgets/` | Shared pieces: paper, cards, handwriting, buttons. |
| `lib/features/` | One folder per part of the page. |
| `lib/app/` | App root and the visitor's theme and language choice. |

To update the CV, replace `assets/files/Menna-Elwan-CV.pdf`, its copy
`web/Menna-Elwan-CV.pdf` (the old public link) and its page render `assets/images/cv.png`.

Fonts are bundled under the SIL Open Font License (`assets/fonts/OFL-*.txt`).
