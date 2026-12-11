# Swift `..<` range is bumped to exclude the new version

## Current behavior

`Package.swift` declares:

```swift
.package(url: "https://github.com/apple/swift-argument-parser.git", "1.0.0"..<"2.0.0"),
```

With the default `rangeStrategy` (`auto`, which the `swift` manager maps to `bump`), Renovate proposes:

```swift
.package(url: "https://github.com/apple/swift-argument-parser.git", "1.0.0"..<"1.8.2"),
```

for `newVersion` `1.8.2`.
`..<` is a half-open range in SwiftPM, so the new requirement **excludes** `1.8.2`, the version the PR is meant to update to, and narrows the original range.

## Expected behavior

The new requirement includes the new version and does not narrow the range, for example:

- `"1.8.2"..<"2.0.0"` (raise the lower bound, like `bump` does for npm `>=1.0.0 <2.0.0`), or
- `"1.0.0"..<"2.0.0"` left unchanged, since `1.8.2` already satisfies it.

## Link to the Renovate Discussion

https://github.com/renovatebot/renovate/discussions/48858
