# Mock design answer — 2026-11-24

Target: mobile, 390x844. Light is the base; dark remains a variant to prove later.

`lib/core/design/tokens.dart` is the authoritative token source for production. This
mock carries the same values as CSS variables only so the owner can review pixels before
Flutter UI code is written. It is never imported and is deleted when the mock is rejected.

Decisions visible in the mock:

- Two-column masonry, 8px gutters, 4px radii, no list view.
- Chrome is neutral; the Riso Orange accent marks the active chip, tags, and the save action.
- Save target is 48px tall; sheet shows `saving…`, never an enrichment stage.
- Detail keeps title, summary, tags, source link, and a note field; link only for URL cards.
- Empty, no-match, and failed states are named in the footer strip, not simulated as fake success.
