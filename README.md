# Record Crate

I have two records with the same title. I wanted to put one aside and keep digging through the crate without losing my pick.

<img src="Docs/RecordCrate.png" width="285" alt="Record sleeves with a title and artist search field">

Search for **First Light**. Tap the Paper Isles record to move it to **Set aside**.
Type **rio** and only the Río Norte record should remain. Clear the search to see your pick again.
Tap it once more to put it back.

## Why the numbers matter

Both records have the same title. Their [catalogue numbers](App/Album.swift) stay different even
when they move between shelves. I use those numbers in the [table snapshot](App/CrateDataSource.swift)
and look up the tapped item before changing the list.

The [search tests](Tests/CrateTests.swift) cover accents, blank input and a hidden pick.
All seven records are fictional. Picks last until the app closes.

Reconstructed coursework from June 2022. Author dates follow the lessons. Committer dates record the rebuild.

## Run and test

Open `RecordCrate.xcodeproj`, select the RecordCrate scheme and an iPhone simulator, then press ⌘R.
Press ⌘U to run the tests. No packages, account or network connection are required.

## Versions

- Study target for June 16–30, 2022 · [Xcode 13.4](https://xcodereleases.com/), Swift 5.6.1, iOS 15.5 SDK, iOS 15 minimum.
- Rebuild · Xcode 26.3, Swift 6.2.4 in Swift 5 mode, iOS 26.2 SDK. Six XCTest cases passed
  on an iPhone 15 Pro simulator running iOS 18.6. I haven't run the original compiler.
- Screenshot · iPhone 17 Pro on iOS 26.3 simulator.
- Rebuild tools · SwiftFormat 0.64.1, SwiftLint 0.65.1 and XcodeGen 2.46.0.
  The project is checked in using Xcode 13 format. No generation step is needed.
