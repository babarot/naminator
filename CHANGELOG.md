# Changelog

## [v0.3.2](https://github.com/babarot/naminator/compare/v0.3.1...v0.3.2) - 2026-12-09

## [v0.3.1](https://github.com/babarot/naminator/compare/v0.3.0...v0.3.1) - 2026-11-26

### Improvements
- Pin the screens with golden views by @babarot in https://github.com/babarot/naminator/pull/63
- Draw the interactive screen on the alternate screen by @babarot in https://github.com/babarot/naminator/pull/65
- Move the photos, the naming and the configuration into packages by @babarot in https://github.com/babarot/naminator/pull/66
- Move the screens and the command line into packages by @babarot in https://github.com/babarot/naminator/pull/67
- Bind keys to actions by name by @babarot in https://github.com/babarot/naminator/pull/69
- Keep the colors in a theme, and the styles in the models by @babarot in https://github.com/babarot/naminator/pull/70
- Show what happened for a moment, by kind by @babarot in https://github.com/babarot/naminator/pull/71
- Keep the interactive screen fast with thousands of photos by @babarot in https://github.com/babarot/naminator/pull/73

## [v0.3.0](https://github.com/babarot/naminator/compare/v0.2.7...v0.3.0) - 2026-11-23

### New Features
- Name photos with templates by @babarot in https://github.com/babarot/naminator/pull/50
- Rename sidecar files with their photos by @babarot in https://github.com/babarot/naminator/pull/52
- Add --format, --preset and a configuration file by @babarot in https://github.com/babarot/naminator/pull/53
- Add an interactive screen to preview and choose the format by @babarot in https://github.com/babarot/naminator/pull/54
- Show the photos as a tree in the interactive screen by @babarot in https://github.com/babarot/naminator/pull/55
- Rename photos without a shooting time by the file's time by @babarot in https://github.com/babarot/naminator/pull/57
- Open the interactive screen by default in a terminal by @babarot in https://github.com/babarot/naminator/pull/58
- Take the mouse on the interactive screen by @babarot in https://github.com/babarot/naminator/pull/60
- Polish the interactive screen from trying it by @babarot in https://github.com/babarot/naminator/pull/61
### Improvements
- Match the interactive screen to its design by @babarot in https://github.com/babarot/naminator/pull/56
- Size the interactive screen to what it shows by @babarot in https://github.com/babarot/naminator/pull/59
- Rewrite the README around the interactive screen by @babarot in https://github.com/babarot/naminator/pull/62

## [v0.2.7](https://github.com/babarot/naminator/compare/v0.2.6...v0.2.7) - 2026-11-22

### Bug fixes
- Keep the progress bar in place while the last photos are read by @babarot in https://github.com/babarot/naminator/pull/49
### Improvements
- Run the tasks with mise, lint, and test before releasing by @babarot in https://github.com/babarot/naminator/pull/45
- Show progress by phase by @babarot in https://github.com/babarot/naminator/pull/48

## [v0.2.6](https://github.com/babarot/naminator/compare/v0.2.5...v0.2.6) - 2026-10-10

### Bug fixes
- Fix overwriting photos taken in the same second and other bugs by @babarot in https://github.com/babarot/naminator/pull/36
- Remove empty subdirectories and ignore OS junk files in --clean by @babarot in https://github.com/babarot/naminator/pull/41
- Number photos taken in the same second in the order they were taken by @babarot in https://github.com/babarot/naminator/pull/43
### Improvements
- Reuse exiftool processes with a pool of workers by @babarot in https://github.com/babarot/naminator/pull/37
- Name photos by the clock time where they were taken by @babarot in https://github.com/babarot/naminator/pull/38
- Run golangci-lint and govulncheck in CI by @babarot in https://github.com/babarot/naminator/pull/40
- Predict what --clean would remove in dry-run by @babarot in https://github.com/babarot/naminator/pull/42
### Refactorings
- Fix small issues in renaming and the UI by @babarot in https://github.com/babarot/naminator/pull/39
### Others
- Remove label sync; labels are managed in github-config by @babarot in https://github.com/babarot/naminator/pull/28
- Use only kind/* labels for tagpr version bumps by @babarot in https://github.com/babarot/naminator/pull/30
- Sync shared files from github-config by @babarot in https://github.com/babarot/naminator/pull/31
- Use the shared PR labeler workflow by @babarot in https://github.com/babarot/naminator/pull/32

## [v0.2.5](https://github.com/babarot/naminator/compare/v0.2.4...v0.2.5) - 2026-09-27

### New Features
- Add Extension-First Grouping Feature by @babarot in https://github.com/babarot/naminator/pull/24
- Improve EXIF Date Handling with Fallback and Timezone Support by @babarot in https://github.com/babarot/naminator/pull/25

## [v0.2.4](https://github.com/babarot/naminator/compare/v0.2.3...v0.2.4) - 2025-02-16

## [v0.2.3](https://github.com/babarot/naminator/compare/v0.2.2...v0.2.3) - 2025-02-16

## [v0.2.2](https://github.com/babarot/naminator/compare/v0.2.1...v0.2.2) - 2025-02-16

## [v0.2.1](https://github.com/babarot/naminator/compare/v0.2.0...v0.2.1) - 2025-02-10

## [v0.2.0](https://github.com/babarot/naminator/compare/v0.1.8...v0.2.0) - 2025-02-06
### New Features
- Add brand new UI by @babarot in https://github.com/babarot/naminator/pull/19

## [v0.1.8](https://github.com/babarot/naminator/compare/v0.1.7...v0.1.8) - 2025-01-16
### Others
- Change goreleaser config by @babarot in https://github.com/babarot/naminator/pull/16

## [v0.1.7](https://github.com/babarot/naminator/compare/v0.1.6...v0.1.7) - 2025-01-16
### Others
- Add build workflow by @babarot in https://github.com/babarot/naminator/pull/15

## [v0.1.6](https://github.com/babarot/naminator/compare/v0.1.5...v0.1.6) - 2025-01-15
### Others
- Add repo management by @babarot in https://github.com/babarot/naminator/pull/13
