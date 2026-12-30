# Brief: SADAA Audio Streaming App (Listener Experience)

Read AGENT_BRIEF.md first: its tools, rules, and final report format all apply.
This brief customizes the test goals for the SADAA mobile audio app.

## Scope & Safety
- Browse as a guest listener whenever the app allows it. Do NOT create paid subscriptions,
  enter real emails, or attempt Google/Apple OAuth login unless specifically testing the
  sign-in entry screen layout.
- Decline notification/location prompts if they block your flow, and note whether the app
  recovers gracefully.

## Core Flows to Test (as your persona)
1. **First Launch & Home Screen:**
   - Verify cold launch speed, hero banners, horizontal carousels, cover artwork loading,
     and text contrast (no dark text on dark surfaces or white text on light surfaces).
   - Watch carefully for Flutter yellow/black overflow stripes, clipped titles, or cut-off buttons
     at your device's font scale.
2. **Explore & Search:**
   - Open Explore and Search. Type a query (for example: `Mir Hasan Mir`, `Noha`, or `Naat`)
     and verify results render cleanly and can be tapped.
   - Check empty/invalid search queries (e.g. random gibberish) for a clean empty state.
3. **Audio Playback, Mini-Player & Full Player:**
   - Tap a track to start playback. Confirm the Mini-Player appears cleanly above bottom
     navigation without overlapping tabs or buttons.
   - Open the Full Player. Check cover art, title/artist wrapping, play/pause, next/previous,
     seek bar, and action icon alignment.
   - Leave the player and navigate to another tab while audio continues, then return.
4. **Profile, Settings & Theme / Language:**
   - Open Profile / Settings. Check that all rows fit cleanly without overflow.
   - If your persona uses Urdu (`ur-PK`) or Arabic (`ar-*`), verify right-to-left (RTL)
     mirroring, icons, back arrows, and readable typography.
5. **In-App Help Center:**
   - Open **Help Center / Help & Support** from Settings or Profile.
   - Verify it opens cleanly inside the app with **no website header, website footer, or
     cookie consent banner**.
   - On Android, verify iOS/App Store instructions are hidden; on iOS, verify Android/Google
     Play and external billing links are hidden.
   - Open an article and test the back button to ensure smooth in-app back navigation.
