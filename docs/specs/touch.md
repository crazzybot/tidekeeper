# Spec: Phones and touch

Status: implemented

How Tidekeeper plays on a phone held sideways: a small landscape screen,
fingers instead of a mouse, and no keyboard. The rules of the game don't
change; only how the player reaches them. The mouse and keyboard controls
are in [gameplay.md](gameplay.md), Controls; the camera they move is in
[look-and-feel.md](look-and-feel.md), Camera.

## Which devices

- The game treats a device as **touch** when its main pointer is coarse
  (the CSS `pointer: coarse` query): phones and tablets. A laptop with a
  touchscreen keeps the mouse layout, but its touches still work as
  below, because every pointer event says whether it came from a finger.
- The target is a **phone in landscape**, about 667 to 932 wide and 375
  to 430 high. A tablet gets the same controls with the full-size layout.
- **Portrait is not played.** Upright, a phone is too narrow for the reef
  field: at the same lens the island would fill the width and ships would
  come in from off-screen. Held upright, the game shows "Turn the phone
  sideways to keep the light" over everything, and the night stops (no
  time passes, the beam stays put) until it's turned back. A separate
  portrait layout was the alternative; it would need its own camera and a
  different card bar, for a way of holding the phone that games of this
  kind rarely get. Chosen in review, "good for now".
- On the first tap of a night, the game asks for the **whole screen**
  and locks it sideways. Android's browsers allow this. On an iPhone,
  Safari has no fullscreen API for pages, so the game runs under the
  browser's bars there, unless it's added to the home screen (the page
  says it can run as a web app). The request is made when the finger
  lifts, because browsers don't count a touch's pointerdown as a gesture
  that may ask for fullscreen.

## Aiming the beam

- **Touch the sea** and the beam turns toward the point under the finger,
  at its usual 110° a second; **slide** the finger and it follows. When
  the finger lifts, the beam keeps turning toward that last point and
  stays there. With a mouse the beam follows the cursor all the time; a
  finger can't hover, so the point it last touched stands in for the
  cursor.
- The point is kept on the sea, not on the screen. Turning or zooming the
  view doesn't move where the beam aims.
- Until the first touch of the night, the beam sweeps by itself, as it
  does before the mouse first moves.

## Building, upgrading, demolishing, flares

- A **tap on a card** picks it, as a click does; a second tap on the same
  card puts it down again. Touch has no Esc or right click, so this is
  the way to cancel.
- With a card picked, the finger is the cursor while it's down:
  **press** on the sea and the pads light up as they do for the mouse,
  the pad under the finger shows the range (or the flare's ring follows
  the finger), and **lifting** the finger acts there: builds, upgrades,
  demolishes, or fires the flare. Slide off the pad before lifting and
  nothing is built. This keeps the mouse's "see the range, then commit"
  in a single touch. Tapping twice (once to preview, once to confirm) was
  the alternative; it's slower, and late in the night time matters.
  Press and lift was kept in review.
- While a card is picked, the finger doesn't move the beam: placing a
  structure shouldn't swing the light off the ship it was on.
- A fingertip covers more of the sea than a mouse pointer, so on touch a
  pad answers within **6 units** of the finger, against 4.5 for the
  mouse. At the starting zoom on a phone, a pad is only about 30 pixels
  across.
- A **flare** fires at once with a **double tap on the sea**, the touch
  form of F at the cursor: late in the night there's no time for the card
  and then the sea, though that way works too. Chosen in review over
  card-then-tap alone and over a long press (a long press is slower, and
  holding a finger on the sea already means aiming).
  - A tap counts when the finger is down less than **300 ms** and moves
    less than **24 pixels**; the second tap of a double tap lifts within
    **350 ms** of the first and within **48 pixels** of it. The times are
    the touches' own, not when the game got round to them.
  - It works only with no card picked. With a card picked, a tap is the
    card's action.
  - The first tap also aims the beam there, as any touch does, so the
    flare and the beam go the same way; the flare covers the ship while
    the beam turns.
  - With no charge ready, the Flare card shakes, as for F.
  - Checking it in headless Chrome needs wider limits: drawn in software,
    each tap there takes about 400 ms. Under `?debug` the limits are on
    `window.TK.TAP`, and the test widens them; the real ones are untested
    on a phone.
- **Repair** is a single tap on its card, as before.

## Turning and zooming the view

- **Pinch** zooms, as the mouse wheel does, between the same 52 and 175
  units, with the same low view of the beam close in (look-and-feel.md,
  Camera). The distance follows the fingers: spreading them to twice
  their distance halves the view's distance.
- **Twisting two fingers** turns the view round the island in the same
  **90° steps** as Q and E: each 40° of twist is one step, clockwise twist
  turns the island clockwise on screen, and the camera eases round as it
  does for the keys. A twist of less than 40° does nothing, so a pinch
  that wobbles doesn't turn the view. The steps are the rule from the
  review of the camera (free orbit was built and set aside for them), so
  touch keeps them rather than letting the view follow the fingers.
  Kept in review, over a free twist that snaps on release and over
  on-screen turn buttons.
- A second finger turns a touch into a gesture: whatever the first finger
  was about to do (build, fire a flare) is dropped, not done, and the
  beam keeps the point it had.
- The page itself never zooms or scrolls: browser pinch-zoom, double-tap
  zoom, pull-to-refresh and the long-press menu are all turned off, so
  every gesture goes to the game.

## Pausing

Touch has no Space key, so on touch the HUD has a **pause** button under
the supplies, which reads "resume" while the game is paused. The mouse
layout doesn't show it: Space is listed in the help there.

## The small-screen layout

Applied when the window is at most 520 high or 900 wide, whether touch or
not:

- The corners shrink: the clock and supplies from 40 to 28 pixels, the
  labels from 15 to 12, and the corner blocks sit 16 pixels in from the
  edge, plus the notch's safe area on the side it's on.
- The **seven cards share the width** of the screen, each up to 128
  pixels wide and at least 46 high (a comfortable fingertip). They show
  the name and the cost line ("1 of 3 ready", "4 supplies") and drop the
  description, which doesn't fit. On touch the key badges are hidden
  everywhere, since there are no keys.
- The controls help in the bottom-left corner is hidden on small screens
  and on touch. On touch, the title screen says "tap to light the lamp"
  and gives the gestures in one line instead: "touch the sea to aim ·
  double-tap for a flare · pinch to zoom · twist to turn".
- The title, the hint line, the floating event text and the end screen
  scale down to fit; the title's letters are at most 8.2% of the width.
- On touch the renderer draws at most **1.5 pixels per CSS pixel**,
  against 2 on desktop: a phone's 3× screen would triple the cost of the
  rain and the bloom for a sharpness nobody sees through the rain.

## Checking it

- `sh tools/screenshot.sh <name> '?play&touch' 844,390`: the third
  argument sets the window size, and `?touch` forces the touch layout on
  a desktop browser. Headless Chrome won't make a window narrower than
  about 500 pixels, so portrait can't be checked this way.
- `?debug` puts the game's state on `window.TK`, so a script can drive it
  with real touch events and read the result. A Playwright script with a
  mobile viewport (844×390, touch, coarse pointer) checked: aim, slide
  and hold after lifting; pinch from 142 to 81; a 50° twist turning one
  step each way, a 20° twist none; a buoy built by press and lift, with
  the beam held while placing; a flare from the card and a tap; a flare
  from a double tap, and none from two taps 2.5 s apart; pause
  and resume; portrait stopping the night and landscape restarting it;
  no errors.
- Not checked on a real phone yet: frame rate, the fullscreen request,
  and Safari's handling of the gestures.
