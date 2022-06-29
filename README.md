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
