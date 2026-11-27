## Improvements

1. Add watermark to images/postcards that use filters and postcards to the free version of 
the app.

2. Camera roll -> Keepsakes (postcards, stamps, scrapbook pages)

3. Postcard: Can have both Front and Back sides. 
	- Postmark with date and place, stamp styles, paper textures.

4. No more filters, maybe improve the current ones.

5. Drawer -> Collection : Album / Scrapbook / Monthly Roll Recap.

6. Introduce Camera Mode (as one of the tabs (with filters)).
	- Dont keep the camera tab as first.


## Questions

- Attention in first 30 seconds: howw??
- Make the postcard main feature: In that case, how would the opening screen look like?

### Answers (Claude, 2026-11-27)

**First 30 seconds:** get people to a finished postcard of their own photo before asking them anything.
1. One screen: a short animation of a plain photo turning into a postcard that flips over. Button: "Make your first postcard".
2. Photo picker (the system picker needs no permission). They choose one photo.
3. The result appears immediately with a strong look already applied, framed as a postcard with today's postmark, flipping once.
4. Two buttons: "Save" and "Try another look".
Ask for camera, account, notifications and analytics consent later, only when needed.
The one number to track is time to first postcard; aim for under 20 seconds.
Full onboarding + paywall design: see `GROWTH_PLAN.md` → "Onboarding & paywall design".

**Opening screen:** a desk, not a camera.

```
┌──────────────────────────────────┐
│  tumble.                      ⚙︎ │
│  ┌────────────────────────────┐  │
│  │   [postcard preview]       │  │
│  │   Make a postcard          │  │  ← main button, opens photo picker
│  └────────────────────────────┘  │
│  [Stamp] [Photo dump] [Scrapbook]│  ← other keepsakes
│  Recent keepsakes                │
│  ▢ ▢ ▢ ▢  →                      │  ← tap to reopen
├──────────────────────────────────┤
│   Make     Camera    Collection  │  ← tabs
└──────────────────────────────────┘
```

### Feedback on the lists above (Claude)

- **Improvement 1 (watermark):** yes, but make it a small postmark on the card ("Posted with Tumble · 27 NOV 2026"), not a corner logo. Put it only on postcards and stamps; plain photo exports with the 6 free looks stay clean so people see value before hitting a limit. Removing it is a Complete benefit. Update the "no watermark" wording in the App Store description, `marketing/PRODUCT.md` and `marketing/CLAIMS.md`.
- **Improvement 3 + New feature 3:** build together. Once a card has a back, the flip video comes almost for free. For "place", read the photo's location data or let people type it; never ask for location permission at startup.
- **Improvement 4:** improve the looks people actually use (needs analytics). Make sure the 6 free looks include some of the strongest.
- **Improvement 5 + New feature 4:** one system. The Collection is where keepsakes live (albums, monthly roll); a scrapbook page is something you export from it.
- **New feature 1 (photo dump):** keep the order photos were picked in; export as one set to the share sheet so it posts to Instagram as a single carousel.
- **New feature 2 (stamps):** "save as sticker" is worth doing; stickers work in iMessage and Instagram stories without extra effort.
- **Missing: free vs paid.**
  - **Free:** 6 looks, 2 postcard styles, front only, postmark on postcards.
  - **Complete:** all looks, all styles, the back side + flip video, stamps, photo dump, scrapbook pages, no postmark.
- **Missing: build order.** One at a time, posting a reel of each before building it:
  1. Analytics fix
  2. Onboarding + home
  3. Postcard front/back + postmark + flip video
  4. Free/paid split + paywall
  5. Photo dump
  6. Stamps
  7. Collection + scrapbook


## New Features

1. Photo dump batch: 
	- Pick 10 photos
	- Apply one look/filter
	- Export it as 4:5 Instagram

2. Stamp Maker:
	- Serrated edge stamps -> Save as photos or Stickers.

3. Postcard flip video:
	- Export short video of card flipping from photo to handwritten back.
	- Renders to phone

4. Scrapbook page:
	- Arrange several postcards and stamps on one 9:16 page
	- export for stories

