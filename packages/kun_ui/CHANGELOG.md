# Changelog

## 0.38.0

- **`KunInput.autofillHints`**, passed straight to its `EditableText`, so a
  password manager can fill a sign-in form. Flutter-only: on the web the
  native `autocomplete` attribute falls through to the `<input>`.
- **`KunInput`: a password, an email address and a URL are not corrected**
  by the keyboard, and a password is not offered to its suggestions. Once
  revealed, a password was plain text to the keyboard, which could learn it.
- Asked by the kungal app, which signs in with a form of its own.

## 0.37.0

- **`KunModal`: the phone sheet reaches the edges of the screen.** Below
  `md` it stood 4 points from every edge and above the system bar, so the
  page showed through under it. It now fills the width and runs to the
  bottom: only its top corners are rounded, and what the system bar covers
  is the sheet's own padding, which its content no longer sees as
  `MediaQuery.padding`. Pulled up, it stretches instead of leaving the
  edge. `showKunAlert` and `KunModalPage` follow. A modal with
  `withContainer: false` keeps its old inset.
- **`KunNavItem`, `stacked`: a pill behind the icon marks the current
  item.** The whole item used to be filled, a block that reached the edge of
  a phone's screen. The label takes the colour and has the full width of the
  item: the button's padding cut it short at a larger text size. Inline
  items are unchanged.
- kun-ui draws both the same way from its next release on.
- Asked by the kungal app.

## 0.36.0

- **`KunModalPage`**, a `Page` whose route is a `KunModal`, for Navigator 2
  and go_router's `pageBuilder`. Flutter-only: the web modal is never a
  route. It draws the same panel, sizes, backdrop, motion and phone sheet
  as `KunModal`, over the page under it, which stays painted and still.
  Because the dialog is the route, a page pushed from inside it lands on
  top of it, and popping that page brings the dialog back with its state.
  Today's `KunModal` pushes its own route, so such a page went under it.
  The backdrop, Escape, the close button and the sheet's swipe call
  `Navigator.maybePop`, so `canPop`, `onPopInvoked`, a `PopScope` and the
  router's own pop handling apply. A refused swipe springs back. The
  system back gesture pops it like any page. It takes `KunModal`'s
  presentation props; `value`, `onChanged`, `onClose` and
  `isCloseRequestDismissable` belong to the route instead. The panel
  sizes itself from the window, like `KunModal` on the root navigator, so
  put these routes on the root navigator.
- **`KunModalScope.maybeOf(context)`** tells the content of a `KunModal`
  or a `KunModalPage` that it is in a dialog, with the dialog's `size` and
  whether it is drawn as the phone sheet (`isSheet`), so a screen that
  also opens as a page can hide its own title bar and back button. Null
  outside a dialog.
- Gallery: `KunModal` gains an "As a route" page.
- Asked by the kungal app.

## 0.35.0

Adopts kun-ui 2.61.1.

- **`KunTextarea.strutStyle`**, passed straight to its `EditableText`.
  Left null, nothing changes: `EditableText` forces every line to the text
  style's height, so an inline `WidgetSpan` taller than a line (a picture
  or a sticker in a Markdown composer) paints over the line above. Pass
  `StrutStyle(forceStrutHeight: false)` to let each line grow to fit its
  tallest span. Flutter-only: a browser's line boxes already grow.
- **`KunTextarea`: the character counter no longer covers the last line.**
  With `showCharCount`, the field reserves 24px of bottom padding for the
  counter, as the web now does, so the text stops above it. The default
  md box with the counter is 114 tall instead of 98.
- Both asked by the kungal app.

## 0.34.0

Adopts kun-ui 2.61.0.

- **`KunLightbox` opens the picture inside the backdrop.** On open, the
  picture fits within 90% of the viewer on each axis, where it used to
  fill the whole viewer. On a desktop window, a screenshot no longer
  covers the app edge to edge: the dimmed backdrop stays visible around
  it. A small picture still stays at its intrinsic size. Zoom starts from
  this size, and the thumbhash placeholder takes the same frame.
- **`KunLightbox` thumbnails keep their picture's shape.** They are as tall
  as before (48, or 56 from `md` up) and as wide as their picture, where
  they used to be square crops. The ratio comes from `width`/`height`,
  else the thumbhash, else 1. It is clamped to between 1:2 and 2:1, so a
  panorama cannot take over the strip, and anything beyond that is
  cropped. The ratio is known before the thumbnail loads, so the strip
  never shifts, and the current thumbnail is centred by its real width.
- Both asked by the kungal app.

## 0.33.1

- **`KunLightbox` thumbnails keep their picture's shape.** Each thumbnail
  was decoded to a square before it was cropped, which squashed every
  picture that was not square. They now crop the way the web's
  `object-cover` does. The decode is capped on the picture's short side,
  taken from `width`/`height`, else from the thumbhash's ratio. Reported
  by the kungal app.

## 0.33.0

Adopts kun-ui 2.60.1. The generated family's floor is now `^2.60.0`.

- **`KunLightbox`: thumbhash placeholders and veiled images.**
  `KunLightboxImage` gains `thumbhash`, `width`, `height` and `veiled`.
  Existing image lists behave as before.
  - `thumbhash` is drawn in the image's own frame until `src` has loaded:
    contain-fit in the viewer, never larger than the image, and zoomed and
    rotated with it. It also sits behind each thumbnail.
  - `width` and `height` (intrinsic, logical pixels) give the placeholder
    the image's shape and size before the image decodes. Without them the
    placeholder takes the hash's approximate aspect ratio and fills the
    viewer.
  - While an image is `veiled`, its `src` is never resolved, neither for
    the stage nor for its thumbnail. The viewer draws the thumbhash with a
    veil over it, and zoom, rotation and pan are off (the toolbar is
    disabled). Paging, the thumbnail strip and closing still work. A tap
    on the preview or the veil does not close the viewer.
  - The new `veilBuilder` on `KunLightbox` and `showKunLightbox` builds the
    veil from the index and a `reveal` callback. Null draws a "Show image"
    button labelled by the new `lightbox.reveal` message.
  - A reveal loads the picture and calls the new `onReveal` with the
    image's index. It lasts until the viewer closes. To keep an image
    revealed, pass `veiled: false` from `onReveal`.
  - Asked by the kungal app, whose image viewer moves onto `KunLightbox`.
- **`KunScrollShadow.scrollButtons`**, new (kun-ui 2.59.0): on a horizontal
  strip, a floating chevron on each edge that can still scroll. A tap
  scrolls about 80% of the viewport. It is the control `KunTab` shows on an
  overflowing tab list, now shared between the two. It is off by default,
  is ignored on a vertical strip, and stays out of the semantics tree and
  the focus order.

## 0.32.0

Adopts kun-ui 2.58.0. The generated family's floor is now `^2.58.0`.

- **`KunCommandSearch`**, new: a search field that stays in place, with
  its results opening in a panel under it. There is no dialog, scrim or
  focus trap, and focus never leaves the field. It takes the same
  `KunCommandItem` rows as `KunCommandPalette`: flat or grouped, with an
  icon, a section, a highlighted label and a description. You compute
  `items` from `query` and own the debounce; about 200 ms is the upstream
  advice.
  - Nothing is highlighted until an arrow key moves onto a row, so Enter
    submits the trimmed query through `onSubmitted`. Enter on a row, or a
    tap, calls `onSelected`. Both close the panel and leave the field.
  - The first Escape closes the panel, the second clears the text, and a
    third is left to whoever else handles it. Inside a `KunModal`, that
    third Escape dismisses the modal.
  - `loading` turns the field's icon into a spinner and keeps the rows
    already showing.
  - The panel is at least 360 wide (up to the room available) and at most
    `maxHeight` (420) tall.
  - Mod+K focuses the field and selects its text.
    `shortcut: KunCommandShortcut.none` turns that off.
  - On narrow screens, use a `KunCommandPalette` instead, chosen by your
    own layout width.
  - Asked by the kungal app for its desktop top bar.
- **Removable command rows.** `KunCommandItem.removable` draws a remove
  button on the row, for a recent search say. That button and Shift+Delete
  call the new `onRemoved` on both `KunCommandSearch` and
  `KunCommandPalette`. A screen reader gets a "Remove" action on the row.
  The highlight stays on the row that moves up once you drop the item.
- **`KunCommandPalette`:**
  - A group's heading is a semantics header.
  - Empty groups are not drawn.
  - Its Mod+K defers to a visible `KunCommandSearch` that also uses Mod+K.
    If you keep both on screen, set the search's `shortcut` to `none` to
    give the palette the key.
- **`KunImage` with a `thumbhash`** paints the hash's average colour at
  once, and the blurred preview fades in over it (`kun-slow`). An image
  that loads from cache never decodes the preview. Before, the blur
  appeared as soon as it was decoded, with nothing under it.
- **`KunInput.semanticLabel` and `KunInput.expanded`** carry the web's
  `aria-label` and `aria-expanded` on the text field itself. A
  `semanticLabel` replaces the placeholder as the field's name.
  - `KunAutocomplete` now uses them: its field is named by `semanticLabel`
    when it has no visible label, and it reports whether its list is open.
    Before, that name sat on a node above the field, and the open state
    was not reported.

## 0.31.1

- **Popups, modals and the `fade` page transition speed up as they
  leave,** as on the web. They leave on `ease-kun-in`, which is Material 3's
  standard accelerate. Flutter runs a reverse curve backwards in time, so
  until now they lost most of their opacity at once and then lingered
  faint: half way through an exit, opacity was 0.37 where the web's is
  0.63. This covers `KunDropdown`, `KunPopover`, `KunHoverCard`,
  `KunSelect`, `KunDatePicker`, `KunAutocomplete`, `KunContextMenu`, the
  submenus of both menus, `KunChatMessageMenu`, the chat list's
  jump-to-latest button, `KunModal`, `KunLightbox` and
  `KunPageTransition.fade`. Durations and the way things enter are
  unchanged. Nothing in the API changes.

## 0.31.0

- **A `KunAutocomplete` row is as tall as what it draws,** as on the web,
  where the `option` slot sizes its row. Before, every row was fixed at
  one line of text, so an `optionBuilder` could not add a second line.
  The default row is unchanged on desktop. Asked by the kungal app.
- **`KunAutocomplete` rows are 48dp tall on phones** (44pt on iOS), like
  every other popup row since 0.22.0. It follows
  `KunThemeData.tapTargetSize`.
- **A screen reader reads all of a builder row's text** as the option's
  name, as the web reads the slot's text. Before, it read only `label`,
  so a second line was never announced.
- **`KunAutocomplete.onSubmitted`** is called with the text when Enter
  commits no option: the list is closed, or nothing in it can be chosen.
  On the web, that Enter submits the enclosing form. With an option
  highlighted, Enter still commits the option. Asked by the kungal app.
  - **What changes on a phone:** the soft keyboard's action key now does
    what Enter does. It commits the highlighted option, where before it
    only closed the keyboard.

## 0.30.0

- **`KunPageTransition.rise`**: the page fades in while it moves up a
  short fixed distance (`KunSpacing.unit * 4`) into place, on `kun-fast`
  both ways, with `ease-kun-out` in and `ease-kun-in` out. The covered page
  stays still. Android predictive back scrubs it as it scrubs `fade`, and
  reduced motion makes it instant. Asked by the kungal app.
- **`platform` now resolves to `rise` on Android, Linux, Windows and
  Fuchsia** (it was `fade`). iOS and macOS keep `slide`.
  - **What it costs:** pass `transition: KunPageTransition.fade` to keep
    the old entry. A `switch` over `KunPageTransition` with no default
    needs a `rise` case.

## 0.29.0

- **`KunButton.expanded`** carries the web's `aria-expanded` on the
  button's own node, for a button that shows or hides a panel. Null, the
  default, reports no state. On the web the attribute falls through to the
  `<button>`. In Flutter a `Semantics(expanded:)` around a `KunButton`
  could not reach it, because the button is a node of its own; it took a
  `MergeSemantics` to land. Asked by the kungal app.
- **A `KunButton`'s `semanticLabel` replaces its text,** as `aria-label`
  does on the web. Before, a screen reader read both: a button labelled
  屏蔽 妹控 with the text 屏蔽 was announced as both strings. An icon with
  a semantic label of its own is replaced too. An empty label counts as
  none, and the text is read, as on the web.
  - **What it costs:** if you relied on hearing both, put the whole name
    in `semanticLabel`. An `ExcludeSemantics` you wrapped around the child
    as a workaround is now redundant and can go.

## 0.28.0

Adopts kun-ui 2.57.0, which includes 2.56.2. The generated family's floor
is now `^2.57.0`.

- **A `text` `KunSkeleton` is one line box tall.** Without a `height`, the
  placeholder now takes the line box of the `DefaultTextStyle` it inherits
  (font size × line height, under the ambient text scale), with the same
  one-em bar centred in it, the way a line of words sits in its box.
  Before, it was one em tall, so the content below moved by the leading
  when the words arrived. This was asked by the kungal app and decided
  upstream.
  - **What it costs:** each default-height text placeholder grows by its
    leading, for example from 14 to 20 under `KunText.sm`, so a stack of
    them is taller than before. Give the placeholder the style of the
    content it stands in for (`DefaultTextStyle.merge(style: KunText.sm,
    child: …)`), and remove any gap you added between the lines of one
    paragraph to fake the leading.
  - The bar now follows the text scale, as the words do.
  - With an explicit `height`, a `text` placeholder is unchanged: the bar
    is that height, with no line box around it.
- **`KunPagination` leaves a modified arrow alone.** ← and → with Alt,
  Ctrl, Meta or Shift held no longer change page; they are browser and OS
  shortcuts (Alt+← is Back, Shift+← extends a selection). `KunLightbox`
  already ignored them, and a test now holds it to that.

## 0.27.1

- A `KunButton`, a clickable `KunCard` or a `KunPressable` that stops
  being pressable while a finger or mouse button is still down no longer
  throws "setState() or markNeedsBuild() called during build". This
  covers a button turning `disabled` or `loading`, `onPressed` or `onTap`
  going null, and a card losing `clickable`. The press is released
  instead, and the held pointer's release does nothing. The bug was there
  before 0.27.0; the kungal app hit it on its Linux desktop build.

## 0.27.0

- **`KunButton` and a clickable `KunCard` draw the web's click ripple.**
  A tap leaves a circle of `foreground` at 30% that grows from the finger
  and fades in 600ms, clipped inside the border, as the web's `KunRipple`
  does. This is the press feedback a touch screen gets: a `light` button
  is transparent until hovered and a phone never hovers, so until now a
  tap only scaled it to 0.97, which on an icon button is barely visible.
  A key press, reduced motion, a disabled or loading button and a button
  without `onPressed` draw none. Every widget built on `KunButton` gets it,
  `KunNavItem` included; `KunPressable` stays headless.
- **Every pulsing placeholder pulses in step.** `KunSkeleton`, a loading
  `KunAvatar` and a loading `KunImage` take their phase from the frame
  clock instead of the moment they mounted, so a list whose rows mount over
  several frames no longer ripples out of sync. The fade itself, its
  timing and reduced motion are unchanged.

## 0.26.3

- The link menu of a `KunAvatar`, a `KunUserChip` and a `KunPressable`
  with a `semanticLabel` now reaches screen readers. Since 0.26.0 its
  rows opened on screen but never reached the platform's node tree, so
  TalkBack could open the menu through the link's long press and then
  neither read nor choose a row. The widgets' own nodes read as before.
  `KunNavItem`, `KunTab` and a `KunPressable` without a label were not
  affected.

## 0.26.2

- **`KunAvatar.tapTargetOutset(context)`** is how far a linked avatar's
  layout box reaches past the drawn picture on each side: 12 for a `sm`
  avatar on Android since 0.26.1, and zero on desktop, under
  `KunTapTargetSize.shrinkWrap` and for an avatar that is not a link.
  Subtract it from the padding before the avatar and the gap after it,
  and an avatar at the start of a row lines up with the text below it
  again, as on the web.
- **`KunAvatarSize.side`** is the drawn square in logical pixels (`sm` is
  24), so an app never restates an avatar's size.

## 0.26.1

- A `KunAvatar` or `KunUserChip` that links to a user now claims the
  minimum touch target on phones, as every other KunUI control has since
  0.19.0: 48×48 on Android, 44×44 on iOS. The picture or the chip is drawn
  at its own size in the middle of a larger layout box, and a tap anywhere
  in the box opens the profile.
  - The layout changes on phones: a linked `sm` avatar (24) takes 12 more
    on each side, `md` (32) 8 and `lg` (40) 4. A chip drawn 40 tall gains
    4 above and below.
  - Desktop, `KunTapTargetSize.shrinkWrap` and an avatar or chip that is
    not a link keep their size. The avatars inside KunUI's own chat
    components are not links and do not move.

## 0.26.0

- **`KunUIConfig.linkMenu`** gives KunUI's links the menu a browser gives
  every `<a href>`: Copy link, Open in new tab, Share, or whatever the app
  offers. Set it once with a `KunLinkMenu(items: (url) => …, onSelected:
  (item, url) => …)`, and each link opens a `KunContextMenu` of
  `items(url)`.
  - It opens on a right-click at the pointer, on a long press at the
    finger (with the long-press vibration), and on Shift+F10 or the Menu
    key at the link's centre. Screen readers get it as the link's own long
    press, on the node the link already had.
  - The links: `KunPressable` with a `linkUrl`, `KunAvatar` and
    `KunUserChip` when they link to a user, and `KunNavItem` and `KunTab`
    items with an `href`. Links inside chat text, the chat link preview
    and the rows of a menu do not have it yet.
  - A widget's own `onSecondaryTap` or `onLongPress` wins over the link
    menu. Inside a `KunContextMenuRegion`, a right-click on a link opens
    the link menu and a right-click beside it opens the region's, as in a
    browser.
  - With `linkMenu` null, with `items(url)` empty, or on Flutter web, a
    link claims nothing: no gesture, no vibration, no screen-reader action,
    and a surrounding long press still works. Setting it later does not
    remount anything.
- **`contentInsertionConfiguration`** on `KunInput`, `KunTextarea` and
  `KunChatComposer`, passed to the inner `EditableText`. It lets Gboard
  insert images, GIFs and stickers; without it the keyboard says the app
  cannot insert them. Null changes nothing.

## 0.25.0

- **`KunContextMenuRegion`** opens a command menu from a right-click or a
  long press on content that is not a button: a reply card, a comment. It
  is the web's `@contextmenu` on any element.
  - It takes no taps, so the buttons and links inside keep working. A long
    press on selectable text inside a `KunSelectionArea` still selects the
    text.
  - Shift+F10 or the Menu key opens it while focus is inside.
  - `KunContextMenuRegionState.openAt(Offset)`, through a `GlobalKey`,
    opens it from code. Wire `KunSelectionArea.onSecondaryTapOutsideSelection`
    to it.
  - Screen readers get one custom action named by `semanticActionLabel`
    (required). The content inside keeps all of its own nodes and is not
    merged into one.
  - With no `items`, the region claims nothing: no screen-reader action, no
    long press (no vibration, and a surrounding long press still works), no
    right-click, no Shift+F10. Its child keeps its place, so commands that
    appear later, after a sign-in for example, do not remount it. The
    kungal app's deleted comments have no commands.
  - `KunPressable` no longer takes Shift+F10 and the Menu key unless it has
    an `onSecondaryTap`, so those keys reach a surrounding region.
- **Haptics, as Flutter's own widgets give them.**
  - A long press that acts (`KunPressable`, the chat message list's long
    press, the region) vibrates on Android, and gives a heavy impact and a
    click on iOS.
  - `KunSwitch` gives a light impact on iOS.
  - A pull that arms `KunRefreshIndicator` gives a medium impact on iOS.
  - Nothing happens on desktop, and nothing is added where neither Material
    nor Cupertino gives feedback: checkbox, radio, reaction, split pane.
  - `KunThemeData.enableFeedback: false` turns it all off.
- **The text selection bar's buttons are 48dp tall on phones** (44pt on
  iOS). It is the bar that `KunSelectionArea`, `KunInput` and
  `KunTextarea` show above a selection. They were 32dp, measured on a
  Pixel. As with the popup rows in 0.22.0, the button itself grows and
  `KunThemeData.tapTargetSize` decides.
- **A button in a stretched row keeps its face centred on phones.** In a
  horizontal `KunScrollShadow`, whose row is stretched to its tallest
  child, a `KunButton` drew its 34dp face at the top of its 48dp box.
  Beside it, a `KunSelect` sat centred, about 7dp lower. The kungal app
  measured this in its filter bar on a Pixel. A padded control now absorbs
  a stretch up to the tap-target size and draws itself centred. A stretch
  beyond that still stretches it, as a flex row does on the web.
- **A `KunTooltip` hidden below sm (`hideOnMobile`) no longer describes its
  trigger.** The web renders no tooltip there and so no `aria-describedby`.
  The port kept the description on phones, where TalkBack could read an
  icon button's name and then its identical tooltip. On wider screens the
  trigger and the tooltip still merge into one node: the button's label,
  plus the tooltip as its description. Crossing sm does not remount the
  child.
- **A menu opened by touch no longer shows its first row as selected.**
  `KunContextMenu` focuses its first row when it opens, and the row drew
  its focus tint, which read as a pre-selected item after a long press.
  The focus tint of `KunContextMenu`, `KunDropdown` and
  `KunChatMessageMenu` rows now follows the keyboard highlight mode, like
  KunUI's focus rings: it shows once a key is pressed.

## 0.24.0

- **`KunSelectionArea`** makes read-only text selectable, as a browser does
  for any text on the web. The kungal app's post bodies, replies and
  profiles could not be selected.
  - On a phone, a long press selects a word and shows KunUI's handles, with
    Copy and Select all. On a desktop, a drag selects. Ctrl+C / ⌘C copies,
    and Ctrl+A / ⌘A selects the area's text only.
  - A right-click on the selection opens KunUI's menu.
  - `onSecondaryTapOutsideSelection` receives a right-click that misses
    the selection, with its global position. Open the app's own menu there
    with a `KunContextMenu`. No KunUI menu opens and nothing stays
    selected.
  - An enclosing `KunPressable` never sees taps or right-clicks inside the
    area, because the region wins the gesture arena. Wrap only the text
    that should be selectable.
  - Link spans and buttons inside still work.

## 0.23.0

- **`KunPressable.link`** makes it the web's `<a>` rather than a
  `<button>`. A screen reader announces a link, and Enter activates it
  but Space does not. Space falls through to the app's shortcuts, which on
  the web scroll the page, as a browser does for a link. The kungal app's
  list rows, cards and text links navigate, so on the web they are links.
  A `Semantics(link: true)` around a `KunPressable` could not reach its
  node, and one inside the builder made a node that was both a link and a
  button.
- **`KunPressable.linkUrl`** gives a link its URL, and implies `link`.
  On a Pixel, Flutter's Android bridge reports a node as a link only when
  it carries a URL (the label becomes a `URLSpan`). A `link: true` without
  one reaches TalkBack as a button. On Flutter web the URL is the `<a>`'s
  `href`, which the browser can open by itself, so pass the URL the app
  would show.
- **`KunPressable.selected` and `KunPressable.expanded`** carry the web's
  `aria-selected` / `aria-pressed` and `aria-expanded` on the pressable's
  own node, `semanticLabel` or not. Null, the default, reports no state.
- **`kunMotion` and `kunReducedMotion` are exported.** An app's own
  animation can follow the same reduced-motion rule as KunUI's.
- **`KunRefreshIndicator` refreshes on F5 and Mod+R on a desktop.** A
  mouse wheel never overscrolls, so the pull could not start there, and a
  desktop user had no way to refresh.
  - F5, and ⌘R on Apple or Ctrl+R elsewhere, run the same sequence as a
    completed pull: the indicator shows, `onRefresh` runs, and it hides
    when the Future completes. This is the browser's reload key.
  - It works while the indicator's route is on top and its `TickerMode` is
    enabled. Every such indicator refreshes, so keep pages out of view
    under a disabled `TickerMode`.
  - Flutter web leaves the keys to the browser, which reloads the page.
  - `KunRefreshIndicatorState.show()`, reached through a `GlobalKey`,
    refreshes from code, for example from a refresh button. The Future it
    returns completes with the refresh.
- **`KunChatLayout(resizable: true)` with `onBack` no longer trips a
  semantics assertion when the window crosses md.** The back scope was
  added only while narrow, so every md crossing remounted the whole
  layout. The split pane's `LayoutBuilder` then rebuilt the app's
  GlobalKey panes during layout, and with semantics on, the framework's
  geometry assertion (`identical(childRenderObject, parentRenderObject)`)
  fired. The scope now stays at every width, and a resizable layout keeps
  unkeyed pane state across md too. Reported by the kungal app.

## 0.22.0

- **`KunCommandPalette`**, ported from the web: the ⌘K launcher. It owns
  the dialog, the query field, keyboard navigation, grouped rows, match
  highlighting and accessibility. The search is the app's job.
  - `items` is the results, as `KunCommandGroup`s of `KunCommandItem`s.
    Compute them from `query` / `onQueryChanged`. `open` /
    `onOpenChanged` is controlled too.
  - `KunCommandShortcut.modK` (the default) opens and closes it with ⌘K
    on Apple and Ctrl+K elsewhere, while its route is current.
    `KunCommandShortcut.key('p')` binds another letter, and `none` binds
    nothing.
  - ↑ and ↓ skip disabled rows, and Enter fires `onSelected`. With nothing
    to choose, Enter calls `onSubmitted` with the trimmed query. Neither
    fires while an IME is composing. Esc closes it.
  - A row with `href` goes to `KunUIConfig.navigate`, as a `KunDropdown`
    href row does, and `onSelected` still fires.
  - It draws its own overlay rather than a `KunModal`. The web panel is
    576 wide and sits 12% down the screen, and `KunModal` has neither the
    size nor the placement.
- **Popup rows are 48dp tall on phones** (44pt on iOS). This covers
  `KunDropdown` and `KunContextMenu` rows (submenus included),
  `KunChatMessageMenu` actions, `KunSelect` options and
  `KunCommandPalette` results.
  - A 32dp menu row or a 36dp option made a finger land on the
    neighbouring row. The kungal app asked for the change.
  - The row itself grows, and its hover and highlight fill covers all of
    it. A padded margin around a 32dp row would leave gaps between the
    fills.
  - It follows `KunThemeData.tapTargetSize`, like every other touch
    target. Desktop and `shrinkWrap` keep the web's rows.
- **`KunPagination`'s number row moves as the web's does.**
  - Numbers slide to their new slots (150ms).
  - A number leaving the window fades out where it stood (120ms), under
    the numbers crossing it. An entering one fades in (150ms).
  - When the window follows the highlight, the highlight rides with the
    current page's number instead of catching up a frame late.
  - Reduced motion jumps.

## 0.21.0

Built on kun-ui 2.56.1 (from 2.53.0). The generated packages now require
2.56.1 or later.

- **Text meets WCAG AA contrast in both themes.** The kungal app measured
  primary text at 4.18:1, a flat primary chip at 3.98:1 and the KunSelect
  placeholder at 2.53:1. kun-ui 2.56.0 adds `KunColorScale.text`, one per
  hue, held at 4.5:1 on the page, on cards and on the hue's 20% tint.
  - The bordered, light and flat variants draw their text in it, so
    buttons, chips, badges and menu rows follow. So do the selected tab,
    the active reaction and the chosen option icon of a checkbox or radio
    group.
  - Form error text and required asterisks use `danger.text`.
  - Placeholders and an empty KunSelect or KunDatePicker trigger use
    `foregroundMuted`.
  - In the chat, sender names, bar titles, links, mentions, typing, status
    and draft marks, and the own bubble's time use `primary.text`.
  - `foregroundMuted` is a new grey between the scale's steps (kun-ui
    2.56.1). The old one fell to 3.9:1 on a hovered row, a keycap and a
    code-block header. It now clears 4.5:1 on every surface it lands on,
    and reads 5.98:1 on the light page (it was 5.03).
  - Text on a tint over another tint (the unread divider on the chat
    wallpaper, a code block's language in a bubble) uses `neutral.text`.
  - A selected conversation row's time and preview are opaque, a muted
    chat's unread badge draws `neutral.onSolid` on `neutral.solid`, a
    deleted reply is `foregroundMuted`, and the time over a photo sits on
    black at 55%.
  - Fills, borders, focus rings, checkmarks, spinners, disabled text and
    outside-month days keep their colours, as on the web.
  - Your own text in a hue should use `scale.text`, not `scale.solid`.
- **A multi-select `KunSelect` with chips on one line is as tall as a
  single select in a horizontal `KunScrollShadow`.** Two sm chips grew the
  trigger from 34 to 44. Flutter's `Wrap` reports a max intrinsic width
  without its spacing, and at an unbounded width the trigger measured the
  chips at that width, as two lines. Reported by the kungal app, whose
  filter bar sets a single and a multiple select side by side.
- **Menus get separators, shortcut hints and one level of submenu.**
  `KunContextMenu` and `KunDropdown` share one list, as the web's do.
  - `items` takes `KunMenuEntry`s: a `KunContextMenuItem` or a
    `KunMenuSeparator`. Leading, trailing and repeated separators are
    dropped. Existing lists of items compile and behave as before.
  - `KunContextMenuItem.shortcut` (`'Mod+C'`) is drawn at the row's end:
    ⌘C on Apple, Ctrl+C elsewhere. It is display only; the app binds the
    key. Screen readers hear it as the row's hint.
  - `KunContextMenuItem.children` opens a submenu. A mouse opens it after
    resting 100ms, and a triangle toward the submenu keeps it open while
    the pointer crosses. →, Enter or Space opens it and focuses its first
    row, and a tap opens it on touch. ← and Esc close one level, and Tab
    closes the whole menu. Choosing a submenu row closes everything and
    fires `onSelected` with that row; a parent row never fires it. A
    parent with nothing left to show is disabled.
  - Typing jumps to the row that starts with the typed text, and ↑ with no
    row focused goes to the last one.
- **`KunKbd`**, ported from the web: keys drawn as keycaps, or as the
  plain `⇧⌘Z` / `Ctrl+Shift+Z` a menu uses. `keys` takes `'Mod+K'` (`+`
  joins a chord, a space separates a sequence), and `Mod` is ⌘ on Apple
  and Ctrl elsewhere. It sizes in em, so a key matches the text around
  it. Screen readers hear key names from `kun_ui_messages`.
- **`KunTooltip.shortcut`** draws those keycaps after the tooltip's text,
  and the tooltip's accessible text reads the shortcut too.
- **`KunSplitPane`**, ported from the web: two panes with a divider the
  reader drags, or moves with the arrow keys (Shift for five steps) and
  Home and End.
  - `size` is the `primary` pane's width, which you can control or leave
    to the widget. `onSizeChanged` fires on every move and `onResizeEnd`
    once per drag or key press, so persist from the second.
  - `snapPoints` pull the divider within `snapThreshold`.
  - Below `stackBelow`, measured on the pane's own width, it shows only
    `showPane`. The other pane stays mounted and paused, the way
    `KunChatLayout` keeps its panes, so a hidden message list keeps its
    place and sends no read receipts.
  - The divider takes keyboard focus on a press, as on the web, but draws
    its focus ring only once a key is pressed.
- **`KunChatLayout.resizable`** lets the reader drag the list pane between
  `sidebarMinSize` (280) and `sidebarMaxSize` (480). `sidebarSize`
  (default 352) with `onSidebarSizeChanged` and `onSidebarResizeEnd`
  works like `KunSplitPane.size`. Without `resizable`, nothing changes.
- **`KunPagination`'s highlight pops for 340ms, as on the web.** 0.20.0
  used `KunDurations.slow` (350ms). kun-ui has since ruled that a
  component's own timings stay literals on both sides, and only the shared
  feel models are tokens.

## 0.20.0

Still on kun-ui 2.53.0. Desktop pieces the kungal app asked for: a
pressable row that opens a context menu, a hover card, pagination, and a
chat layout that picks one pane or two from its own width.

- **`KunPressable`: what a browser gives every `<button>`, without a look
  of its own.** For list rows, cards and tiles an app draws itself, in
  place of a bare `GestureDetector`.
  - It gives the pointer cursor, hover, keyboard focus with KunUI's focus
    ring, and Enter and Space.
  - `onSecondaryTap` gets the pointer's global position on a right-click,
    and the centre on Shift+F10 or the Menu key, as a browser fires
    `contextmenu`. `onLongPress` gets the finger's position. Open a menu
    from either.
  - It is one button node, named by its text or by `semanticLabel`, and it
    is padded to the platform's minimum on phones.
  - `builder` gets hover, press, focus and disabled through
    `KunPressableState`, so the look comes from the app's own tokens.
  - Not part of the web contract, because the web needs no such component.
  - On Flutter web, call `BrowserContextMenu.disableContextMenu()` once, or
    the browser's own menu opens too.
- **`KunContextMenu`**, ported from the web: a menu at a point, controlled
  by `visible` and `position`. It is clamped into the view with `padding`
  as the margin, uses the dropdown's panel and rows, and handles the arrow
  keys, Home, End, Enter, Space and Escape. Focus moves to the first
  enabled row on open and back on close, an `href` item goes through
  `KunUIConfig.navigate`, and `onClose` fires for every close.
  - Open it from `KunPressable`'s `onSecondaryTap` (desktop) and
    `onLongPress` (touch). The gallery's pressable page does both.
  - **`KunDropdownItem` is now a typedef of `KunContextMenuItem`,** as it
    is on the web, so one command list renders the right-click, long-press
    and ⋯ menus. Existing code compiles unchanged.
- **`KunHoverCard`**, ported from the web: a preview card for a link or a
  user chip. It opens once a mouse has rested on the trigger for
  `openDelay` (600ms), or keyboard focus has stayed on it that long. It
  closes `closeDelay` (300ms) after the pointer leaves, and the pointer can
  cross the gap into the card. The trigger keeps its own semantics and its
  own click, and a click also closes the card. Touch never opens it, and
  neither does focus that came from a pointer.
  - `group` keeps one card of a list open, and moves between siblings at
    once instead of waiting out the delay again.
  - `builder` runs only while the card is open, so work in it, such as a
    profile fetch, starts on open. Its `close` argument dismisses the card.
  - `open` with `onOpenChanged` is the web's `v-model:open`; leave `open`
    null and the card keeps its own state.
- **`KunPagination`**, ported from the web: the seven-page window with
  ellipses, the sliding highlight with its pop, prev and next, the jump
  field, and the arrow-key hint, hidden below `sm`. The strings come from
  `KunMessagesScope`.
  - The left and right arrow keys page while nothing has keyboard focus, or
    while focus is on the pagination's own buttons, and not while another
    route is on top. The web pages from any element that does not use the
    arrows itself. Flutter's handler runs before the focused widget, so
    paging from anywhere would take the keys from a widget that uses them.
  - On a phone, the buttons padded to 48 no longer fit a 412-wide screen
    once an ellipsis shows. The row scrolls and keeps the current page in
    view. The web's 32px buttons fit.
  - Not ported yet: the numbers' slide and fade when the window shifts,
    because the web's 120ms fade is not a token, and the pop's coloured
    shadow. The pop runs for `KunDurations.slow` (350ms); the web's is
    340ms.
- **`KunChatLayout` chooses one pane or two from its own width, not the
  window's.** The web's `md:` is a viewport query. A chat opened beside an
  app's side rail took the two-pane layout in a 768 window with 679 to
  fill, and the conversation was left 327 wide. The layout now measures the
  width it is given, and `KunChatLayout.narrowOf(context)` tells anything
  inside it which layout it chose. `KunChatHeader`'s `back: mobile` follows
  it, and falls back to the window width only outside a chat layout. An
  app's own pane logic should read `narrowOf` too, so the two never
  disagree. Requested by the kungal app, whose desktop keeps a side rail.

## 0.19.0

Built on kun-ui 2.53.0 (from 2.52.0). Two accessibility changes measured by
the kungal app: controls meet the platform's minimum touch target on phones,
and secondary text clears WCAG AA. The generated packages now require 2.53.0
or later.

- **Secondary text uses `KunColorScheme.foregroundMuted`.** This is the new
  kun-ui token: `neutral.shade600` in light mode and `neutral.shade500` in
  dark. Descriptions, helper text, character counts, empty states, divider
  labels, unselected tab labels, the inactive `KunReaction`, and chat
  timestamps, previews and subtitles all move to it, as they do on the web.
  - In light mode that text was `shade500` (3.33:1 on the page background)
    or `shade400` (2.31:1), both below AA. It is now 5.03:1, and 5.53:1 on
    cards. Dark mode looks exactly as before.
  - Placeholders, disabled text, outside-month days and icons keep their
    steps.
  - For your own secondary text, use `scheme.foregroundMuted` instead of
    `scheme.neutral.shade500`. No single neutral step clears AA on both
    pages, because the ramp is mirrored with `shade500` fixed.
  - `KunColorScheme`'s constructor gains a required `foregroundMuted`. Only
    a scheme built by hand has to pass it.
- **Touch targets meet the platform on phones.** On Android, Fuchsia and
  iOS, a pressable control now takes at least a 48×48 layout box (44×44 on
  iOS). Its drawn size is unchanged: the control sits centred in the box,
  and a tap in the margin presses it. Desktop keeps the web's sizes.
  - **Your layouts on phones get looser.** A 38-tall md button now takes 48
    of height, so rows and columns of controls spread out. A bar of fixed
    height that holds a control shorter than the minimum is not overflowed:
    the parent's limit wins, and the control keeps its drawn size.
  - `KunThemeData.tapTargetSize` chooses: `adaptive` (the default),
    `padded` or `shrinkWrap`. Set `shrinkWrap` to get the old layout back.
  - Covered in this release:
    - `KunButton` at every size, text and icon-only, and so `KunNavItem`,
      `KunModal`'s ×, the alert buttons and the lightbox chrome.
    - `KunSwitch`, `KunCheckBox`, every `KunCheckBoxGroup` and
      `KunRadioGroup` option, `KunReaction`, and vertical `KunTab` items.
    - The fields: `KunInput`, `KunTextarea`, `KunSelect`, `KunDatePicker`
      and so `KunAutocomplete`. The field's box keeps its drawn height, and
      the band above and below it belongs to whatever is drawn there: a
      tap above the clear button clears, and a tap above the text focuses
      the field. The clear, reveal and close buttons are at least 48 wide,
      taking the extra width from the value side, so each glyph stays
      where it was.
    - Horizontal `KunTab` strips and a closable `KunChip`, in the same way.
    - The chat chrome: the composer's attach, send and text field,
      `KunChatHeader`'s back button and title, `KunChatPinnedBar`'s unpin,
      and `KunChatMessageList`'s scroll-to-bottom button. The composer
      grows from 56 to 64. The header and the pinned bar keep their
      height, and the scroll button's circle stays where it was.
  - What still changes on phones besides spacing:
    - A shrink-wrapped (`fullWidth: false`) `KunSelect` or `KunDatePicker`
      gets wider where its value, or its clear button, would be narrower
      than the minimum. `fullWidth` is the default for both, and there
      the drawn width is unchanged.
    - A popup anchored to a padded control opens from the padded box, as
      Material's menus do. On phones the gap between a select, a date
      picker, a popover or a tooltip and its trigger grows by the margin:
      5px for a 38-tall control.
  - Kept at the web's density, by decision: message rows and everything
    inside a message (avatars, sender names, reply quotes, spoilers, link
    previews, the code block's copy button, reaction chips and the retry
    button), because padding them would change every bubble. Popup
    content (select and dropdown rows, date cells, the reaction picker)
    and the composer attachment's remove button are not covered yet.
  - `KunChatBubble`'s retry button is now one accessibility node,
    labelled and tappable. Its tooltip had split it in two: a labelled
    button with no action, and a tap named only by the tooltip.
  - A tap on a `KunCheckBox`'s description or error no longer toggles it.
    The web's description sits outside the `<label>`, and the padded box
    wraps the box and label only.
- **A `KunAvatar` frame that fails to load draws nothing.** The frame's
  image had no `errorBuilder`. A failed load (an offline phone, a bad URL)
  reported an exception and, in debug builds, painted Flutter's error box
  over the avatar. The new gallery tap-target gate found it.
- **A `KunSelect.multiple` showing chips works inside a horizontal
  `KunScrollShadow`.** That scroll shadow puts its children in an
  `IntrinsicHeight` row. The chips sat in a `LayoutBuilder`, which cannot
  report an intrinsic height, so in debug builds layout threw "LayoutBuilder
  does not support returning intrinsic dimensions". In release builds the
  row could get the wrong height. The `LayoutBuilder` only kept each chip
  within the field's width, and the chips' `Wrap` already does that, so it
  is gone. Reported by the kungal app, whose filter bar needs a multi-select.
- **A `KunTab` works inside a horizontal `KunScrollShadow`**, for the same
  reason. Its strip was built in a `LayoutBuilder`, which only a
  `fullWidth` tab needs. A `fullWidth` tab still cannot sit in an
  `IntrinsicHeight` row, but in a horizontal scroll row it has no width to
  fill anyway.

## 0.18.1

A privacy fix from the kungal app. There are no API changes.

- **`KunChatMessageList` no longer marks messages read while it is
  hidden.** The list decided what was on screen from layout alone, but
  `Offstage`, `IndexedStack`, a go_router `StatefulShellRoute` branch
  that isn't current, and the hidden pane of `KunChatLayout` all still
  lay it out. So a conversation left open behind another tab kept firing
  `onRead` for new messages, and the other side got read receipts for
  messages nobody had seen. The list now counts reads only while it can
  be seen: its `TickerMode` is on, `Visibility.of` is true, and no
  `Offstage` above it is offstage.
  - When it is shown again, it reports the rows that are actually on
    screen at that moment.
  - New-message announcements are likewise silent while it is hidden.
  - If you hide a message list yourself, wrap it in `TickerMode`, as
    go_router and `KunChatLayout` do. Then the list also catches up the
    moment it is shown, instead of on the next scroll.

## 0.18.0

Built on kun-ui 2.52.0 (from 2.51.0), taking in the fixes for bugs this
port reported upstream and the chat media URL. Nothing here is a breaking
API change. The generated packages now require 2.52.0 or later.

- **Photos show their served URL.** `KunChatPhoto` gains an optional
  `url` (NextMoe chat spec 1.1.0). Without a `resolveMediaUrl`,
  `KunChatBubble`, `KunChatMessageList`'s lightbox and
  `KunChatPinnedBar`'s thumbnail show `media.url`. A resolver still wins,
  so an app can keep serving a smaller preview.
- **Chat core fixes, ported from kun-ui 2.51.1.**
  - `normalizeKunChatEntities` gives the same result when run twice,
    even for overlapping blockquotes.
  - `formatKunChatMarkdown` no longer loses a backslash on a line that
    starts with `\>` after a link label ending in a line break. What
    `parseKunChatMarkdown` produces is unchanged.
  - The fixture that checks the Dart port against the web gained cases
    aimed at these paths. Its random cases had never reached them.
- **`KunDatePicker` writes its trigger in the picker's language.** The
  trigger text now uses the calendar locale, so a custom `format` with
  `MMMM` or `EEEE` shows month and weekday names in that language
  ("2026 九月 27日 星期日" under zh-CN). The default formats are
  numeric and look the same.
- **`KunDatePicker` shows the active cell.** After a key opens the panel
  or an arrow key moves through the grid, the active cell draws the
  focus-ring look in the picker's colour. Before, a keyboard user saw
  nothing move until the page turned. A tap or click inside the panel
  hides it again.

## 0.17.1

A clearer error from the kungal app's integration. There are no API changes.

- **`KunChatMessageList` names a duplicated message.** When `messages` holds
  the same message twice, debug builds now fail with an error that gives
  both seqs and the shared row key. It also explains the usual causes: a
  page merged twice, or a pending message kept after the server confirmed
  it. Before, the list failed with the scroll view's own
  `indexOf(child) > index` assertion, which named no message. Release
  builds are unaffected.

## 0.17.0

Built on kun-ui 2.51.0. The last three chat components, which complete the
port of KunUI's web chat. Nothing here is a breaking change.

- **`KunChatPinnedBar`**, the pinned-message bar.
  - **Content.** The position indicator (up to four segments), a photo
    thumbnail, the "Pinned message" title with its index, and a one-line
    preview. An optional unpin button (`unpinnable`, `onUnpin`), and an
    `actions` slot.
  - **Tapping** calls `onJump(seq)`, which you can hand to
    `KunChatMessageListController.scrollToSeq`, and moves to the next
    older pin.
  - **Differs from the web:** the bar follows the pin it is showing by
    its seq, so a newly pinned message no longer switches what is shown.
- **`KunChatHeader`**, the conversation header.
  - **Content.** Back, avatar and title (`onTitleTap`), and a second
    line that shows `KunChatTyping` while someone types, else
    `subtitleWidget` or `subtitle`. An `actions` slot.
  - **Back button.** The web's `back: boolean | 'mobile'` is
    `KunChatHeaderBack.always`, `.never` or `.mobile`. `mobile` hides
    it on screens at least the `md` breakpoint wide.
- **`KunChatLayout`**, the two-pane chat screen: the conversation list
  in `sidebar`, the open conversation in `child`, and `empty` when none
  is open.
  - **Panes.** From `md` up, the panes sit side by side, with the list
    `sidebarWidth` wide (352 by default). Below `md` one pane shows at
    a time, by `showConversation`. The hidden pane keeps its state, so
    the list keeps its scroll position.
  - **Back.** On a phone, `onBack` makes Android's back gesture or
    button close the open conversation and return to the list, instead
    of leaving the screen.
- **Fixed in `KunChatMessageList`:** TalkBack read the pinned day label
  and the scroll-to-bottom button as one button, "Yesterday, Scroll to
  bottom", spanning the whole list. Each is now its own node.

## 0.16.0

Built on kun-ui 2.51.0. The chat components, the second part of the chat port
for NextMoe `/v2/chat`, plus `KunLightbox`. Nothing here is a breaking change.

- **`KunChatMessageList`**, the conversation view, built on a reversed
  scroll view whose offset 0 is the live end.
  - **Layout.** Day sections with a pill that pins under the top and is
    pushed out by the next day's. The unread divider, service rows, and
    group avatars on each run's last message.
  - **Anchoring.** Loading older messages never moves what is on screen.
    The list stays at the bottom when the reader was there, or when they
    send, and otherwise keeps the row they are looking at in place.
  - **Paging and read receipts.** Pages load within 800px of either end.
    `onRead` only increases, and only fires while the app is in the
    foreground.
  - **Messages.** A shared `KunLightbox` over every loaded photo. The
    message menu opens on a right-click at the pointer, a 450 ms
    long-press, or Enter, Shift+F10 or the context-menu key on a focused
    row. Swipe left to reply on touch. A scroll-to-bottom button with an
    unread badge.
  - **Accessibility.** Incoming messages are announced. Rows take a
    roving keyboard focus. Every row offers a "Message actions" screen
    reader action.
  - **`KunChatMessageListController`** carries the web's exposed methods:
    `scrollToSeq` (which reaches rows never built), `scrollToBottom` and
    `atBottom`.
  - **Not ported yet: quoting a text selection.** The web offers `quote`
    only while text is selected, so the menu does not offer it.
- **`KunChatBubble`**, the message bubble, sized like the web's `w-fit`.
  - **Shape.** The web's tail and corners, per position in a run.
  - **Content.** Sender name, reply preview, single photo or album
    mosaic, context card, reactions, a retry button, and service pills.
  - **The time and status sit on the text's last line when they fit.**
    That uses an invisible copy after the text, as the web does,
    through a new `KunChatText.trailing`.
  - **Photos** open `KunLightbox`.
  - **Media URLs.** `resolveMediaUrl` (a `KunChatMediaUrlResolver`) turns
    `KunChatMedia` into a URL.
- **`KunChatComposer`**, the message input. A reply, quote or edit bar,
  auto-grow, a character counter, and send through
  `parseKunChatMarkdown`. Edit mode loads the message through
  `formatKunChatMarkdown` and stashes the draft. Typing events are
  throttled to `kunChatTypingInterval`.
  - **Enter.** `enterToSend: null` inserts a newline on Android and iOS,
    where the send button sends, and sends on Enter elsewhere.
  - **Attachments.** Flutter has no framework file picker, so the
    paperclip calls `onAttach` and the app passes its picks back as
    `attachments`. Each `KunChatAttachment` carries an `ImageProvider`.
    Pasting images and dropping files need plugins and are not
    implemented.
- **`KunChatConversationItem`**, a conversation row.
  - **Layout.** Avatar, title, time and status, and a preview line
    (typing, then draft, then last message). Mention, unread and pinned
    badges.
  - **Swipe actions.** Swipe on touch to reveal them. They are also
    offered as screen reader actions, which the web does not do.
- **`KunChatMessageMenu`**, the message menu. A quick reaction row that
  expands into the full picker, over built-in actions and your own.
  `KunChatMessageAction.reply` and the other built-ins are constants.
  - **Placement.** Opens at a point in the root overlay, kept 8px
    inside the screen and clear of the system bars.
  - **Closing.** An outside tap, Escape, the system back, or a wheel
    scroll elsewhere.
- **`KunChatText`**, a message's text and formatting. Links, mentions,
  code chips, code blocks with a copy button, quotes, and spoilers under
  the web's particle cover. `preview` renders one line.
  - **Links and mentions** call `onLink` / `onMention` with an event
    whose default, `KunUIConfig.navigate` (to the link, or to the new
    `KunUIConfig.userLinkForId` for a user), runs unless you call
    `preventDefault()`.
  - **Screen readers** read a hidden spoiler as the reveal hint, never
    as its text.
- **`KunChatTyping`**, **`KunChatRequestBar`** and
  **`KunChatReactionPicker`**. When reaction art fails to load, the emoji
  shows in its place.
- **`KunLightbox`** and **`showKunLightbox`**, the full-screen image
  viewer.
  - **Gestures.** Wheel and pinch zoom, pan, swipe between images,
    double-tap zoom, rotate, a thumbnail strip, and the arrow keys.
  - **Chrome.** Its controls stay clear of the status and navigation
    bars.
  - **Download** needs a plugin and is not included.
- **Dates and lists are formatted without `intl`.** The chat's time,
  day, list-time and "A, B and C" shapes are tabulated for the zh-CN and
  en catalogs, and checked against Node's `Intl`.
- **Checked on a Pixel 10 Pro, with TalkBack.** Fixes found there:
  - failed images no longer show Flutter's error box, or put the
    exception into the accessibility tree;
  - the sender reaches the screen reader ("Name: text");
  - nothing actionable is left unnamed;
  - each conversation row is a single button;
  - the unread count is read once.

## 0.15.0

Built on kun-ui 2.51.0. The first part of the chat port, for NextMoe
`/v2/chat`. kun_ui's own API has no breaking change, but see the last
bullet about `kun_ui_messages`.

- **The chat core**, ported line for line from the web's `ui-core/src/chat`.
  It has no widgets yet. The chat components follow in 0.16.0 and 0.17.0.
  - **The wire types:**
    - `KunChatMessage` and `KunChatEntity`;
    - `KunChatMedia`, with `KunChatPhoto` and `KunChatUnknownMedia`;
    - `KunChatServiceAction`, with its eight actions and
      `KunChatUnknownAction`;
    - `KunChatReplyTo`, `KunChatReplyQuote`, `KunChatReaction`,
      `KunChatReactionOption`, `KunChatUser`, `KunChatContext`,
      `KunChatFormattedText` and `KunChatTypingEvent`.

    Every type has a complete `const` constructor, so an app can build it
    from its own API client, and value equality. `fromJson` and `toJson` use
    the wire's snake_case keys, and timestamps are `DateTime`s.
    `KunChatMessage.copyWith` clears a nullable field when you pass `null`.
  - **The composer shortcuts:** `parseKunChatMarkdown` and
    `formatKunChatMarkdown` convert `**bold**`, `__italic__`,
    `++underline++`, `~~strikethrough~~`, `||spoiler||`, `` `code` ``,
    fenced code blocks, links, mentions and `>` quotes to and from
    entities.
  - **Entities:** `normalizeKunChatEntities`, `buildKunChatEntityTree`,
    `kunChatTreeText` and `sliceKunChatEntities`. Offsets are UTF-16 code
    units, which is what Dart strings index.
  - **Grouping:** `groupKunChatMessages` builds day sections, sender groups,
    the unread divider and album rows. With `kunChatMessageKey` and
    `kunChatDayKey`, it works in the device's time zone.
  - **Albums:** `layoutKunChatAlbum` lays out Telegram's album mosaic.
  - **Limits:** `kunChatTextLimit`, `kunChatAlbumLimit`,
    `kunChatTypingInterval` and `kunChatTypingTimeout`.
  - **Checked against the web.** The tests include a fixture of 2,800 cases
    produced by running the web's own TypeScript, and the Dart port has to
    reproduce every one exactly. CI regenerates the fixture from the pinned
    kun-ui release, so an upstream change to the chat logic cannot go
    unnoticed.
- **The generated packages now require 2.51.0.** This covers
  `kun_ui_tokens`, `kun_ui_icons` and `kun_ui_messages`. Upstream's
  `KunMessages` gained required fields in these releases: `steps` (2.49.0)
  and eight `chat*` string groups (2.51.0). An app that builds its own
  `KunMessages` has to supply them. An app that uses the bundled catalogs
  is unaffected.

## 0.14.1

A clipping fix from the kungal app. There are no API changes.

- **`KunCard(clickable: true)` no longer cuts into content at its
  corners.** The clip that stands in for the web's `overflow-hidden` sat
  inside the padding, so the content box took the card's full corner radius
  on its own corners. A right-aligned count on the card's last row lost the
  outer corner of its last glyph, with no overflow reported. The clip now
  follows the border's inner edge, as the web's does, so the rounded corners
  fall in the padding.

## 0.14.0

Built on kun-ui 2.47.2. Nothing here is a breaking change.

- **`KunDatePicker`**, the date and date-range picker, with the whole
  contract: `KunDatePicker` for one date and `KunDatePicker.range` for two,
  at day, month or year `precision`. The panel header zooms out day →
  month → year, and a pick in a coarser view drills back in.
  - The value is a local `DateTime` at midnight on the first day of the
    chosen period (`DateTime(y, m, d)`, `DateTime(y, m)` or `DateTime(y)`),
    where the web emits a `'yyyy-MM-dd'` string. A range is a
    `KunDateRange` whose ends may be null. `minDate`, `maxDate` and the
    value are read by their year, month and day only, so
    `minDate: DateTime.now()` means "from today".
  - The panel is a portal like `KunSelect`'s, not a route, so it works
    inside a `KunModal`: the first back or Escape closes the picker and
    leaves the dialog open. Measured on a Pixel 10 Pro.
  - The trigger's × is pointer-only, with the web's 6px of extra tap area
    around it. Backspace or Delete on the focused trigger clears from the
    keyboard, and the panel's Clear button is the screen-reader path. Each
    day cell is one button named by its full date (`2026年9月27日 星期日`).
  - Weekday and month names, and each day cell's full date, follow the
    calendar locale: `locale`, else the `KunMessagesScope` code. `zh-CN`
    and `ja` match and anything else is English, as on the web. kun_ui
    still depends on no third-party package: the names are date-fns 4.4.0's,
    and `format` takes the date-fns pattern letters for dates (`y`, `M`,
    `L`, `d`, `do`, `E`, `P`) plus quoted text.
  - As on the web, the trigger text is formatted in English whatever the
    calendar locale, which only shows with a custom `format` that names a
    month or weekday.

## 0.13.2

A focus fix from the kungal app. There are no API changes.

- **`KunModal` no longer takes the focus from a field that autofocuses.**
  Opened by a pointer, the dialog moved the focus to its panel two frames
  after it opened, and a `KunInput` or `KunTextarea` with `autofocus: true`
  inside it had already taken the focus by then. On a Pixel 10 Pro the field
  lost it and the keyboard never opened, so every comment dialog needed a
  second tap. The dialog now leaves the focus where it is when it is already
  inside the panel, as the web's focus trap does. Without an autofocused
  field nothing changes: a pointer still focuses the panel, and the keyboard
  still focuses its first control. Affects every release since 0.4.0, where
  `KunModal` shipped.

## 0.13.1

Accessibility fixes from the kungal app's Android node tree. There are no
API changes.

- **A `KunButton` always has a semantics node of its own.** Without one, a
  button whose only sibling had its own node (a `KunReaction` beside it in a
  `Wrap`) lent its role, label and tap action to the enclosing node. On a
  Pixel 10 Pro the whole row came out as that button: exploring anywhere in
  the row read its label, and a double tap there pressed it. Affects every
  release before this one.
  - `KunNavItem`, `KunPopover` and `KunTooltip` now merge their own
    annotations into the slotted control's node, as `KunDropdown` already
    did, so a nav item stays selected, a popover trigger keeps its
    expanded state, and a tooltip keeps its text.
  - If a test read one of those labels with `getSemantics(...).label`,
    read `getSemanticsData().label` instead, because the node is now a merge
    boundary.
- **`KunReaction` reports its pressed state as selected**, as Flutter's own
  toggle icon button does, not as toggled. Flutter maps toggled to a
  switch, so TalkBack called a like button a switch ("开关"). It is now a
  button that is selected while on, which is the closest Flutter comes to
  the web's `aria-pressed`. Measured on the Pixel.

## 0.13.0

Built on kun-ui 2.47.2. Nothing here is a breaking change.

- **`KunReaction`**, the compact like / reaction pill: an icon, an optional
  `count` and an optional label (`child`).
  - As a toggle (`value`/`onChanged`, `count`/`onCountChanged`) it is
    announced as toggled. With `toggle: false` it is an action (share,
    more) that only calls `onPressed`, and its skin still follows `value`.
  - The web's motion comes with it: a pop on press, a ring and six sparks
    when it turns on, and a count that rolls in the direction it changed.
    All of it is off under reduced motion or `disableAnimation`.
  - The glyph defaults to the web's heart, which is filled while on.
  - For any other icon, `activeIcon` names the filled glyph. A font glyph
    cannot be filled the way the web's `fill-current` fills a stroke icon.
  - `iconBuilder` is the web's `#icon` slot, for emoji or images.
  - `color` takes a palette colour; `activeColor` takes any colour.
  - Sizes are `KunReactionSize.sm/md/lg`.
  - Like `KunSwitch`, it is controlled: write `value` and `count` back from
    the callbacks.
- **`KunScrollShadow.builder(itemCount:, itemBuilder:)`** builds a strip's
  items lazily, so a strip with no upper bound (a cast list, a screenshot
  row) no longer loads every image at once. It needs a bounded extent
  across its axis from the parent (a `SizedBox` height for a horizontal
  strip) and stretches items to it. Everything else is the same as the
  children constructor.
- `KunIcons.heart` and `KunIcons.heartFilled`, from kun_ui_icons 2.47.2.

## 0.12.0

Built on kun-ui 2.47.1. An app can now drop Material entirely: kun_ui has
the app, the pages, the page frame and the scroll behaviour, as well as the
widgets. Nothing here is a breaking change.

- **`KunApp` / `KunApp.router`** wrap `WidgetsApp`. `theme`, `darkTheme` and
  `themeMode` (`KunThemeMode.system` follows the platform) install
  `KunTheme`. `messages` and `config` install `KunMessagesScope` and
  `KunUIConfigScope`. The default text style is `KunText.base` in
  `foreground`, the scroll behaviour is `KunScrollBehavior`, and named routes
  are `KunPageRoute`s. Add `KunMessageProvider` through `builder` if you use
  toasts.
- **`KunPage` / `KunPageRoute`**, for `GoRoute.pageBuilder`
  (`KunPage(key: state.pageKey, child: …)`) and Navigator 1.
  `transition: platform | fade | slide | none`:
  - `fade` is KunUI's surface-enter motion: fade plus a 0.95 scale,
    `kun-base` in and `kun-exit` out.
  - `slide` is the iOS slide with the covered page's parallax, on `kun-slow`
    and the emphasized ease. Its edge swipe goes back.
  - `platform` is `slide` on iOS and macOS and `fade` elsewhere.
  - `none` has no motion, for full-screen viewers.
  - Android predictive back scrubs the page's own transition (measured on a
    Pixel 10 Pro).
  - Reduced motion makes all of them instant.
- **`KunScaffold`** replaces `Scaffold` for a page frame: `body`,
  `bottomBar`, `extendBody`, `backgroundColor` (the theme background by
  default) and `resizeToAvoidBottomInset`. The insets follow Scaffold's
  rules. With `extendBody`, the body's `MediaQuery.padding.bottom` is the
  bar's height, so pad the last item with it. The bar sees the `MediaQuery`
  without its top padding, so a `SafeArea` around it pads only the bottom.
- **`KunScrollBehavior`** gives stretch overscroll on Android, bounce on iOS
  and macOS, and a `KunScrollbar` on desktop. The mouse does not
  drag-scroll, as on the web; opt in per strip with `KunScrollShadow`.
- **`KunScrollbar`**, the web's thin KunUI scrollbar: an 8px rounded thumb in
  neutral 300, 400 when hovered or dragged, and no track.
- **`KunScrollShadow`**, newly portable in kun-ui 2.47.1.
  - Edge fades show only while there is more content on that side.
  - `wheel: on` lets a vertical mouse wheel scroll a horizontal strip, and
    `contain` also keeps the page still at the ends.
  - `draggable` gives mouse grab-to-scroll, and a card inside doesn't click
    after a drag.
  - `scrollbar: hide | thin | auto`, `shadowColor`, `shadowSize` and
    `semanticLabel` (no English default).
  - Flutter-only: `spacing`, `padding` and `controller`. Give horizontal
    children a width.

## 0.11.0

Built on kun-ui 2.47.0. Both items are gaps the kungal app hit on a Pixel
10 Pro. There are no API changes. Two things can still surface in your code,
and both are listed under the first item.

- **`KunInput` and `KunTextarea` have selection handles and a selection
  menu.** A long press on a touch device used to select a word with no way
  to copy it, and paste worked only through the keyboard's clipboard key.
  - **Handles.** KunUI now draws them in the field's `color`: a teardrop,
    or a lollipop on iOS and macOS. You can drag them to extend the
    selection.
  - **Touch menu.** A bar above the selection, or below it when there is no
    room. It offers Cut, Copy, Paste, Share and Select all as the platform
    allows, followed by any actions the system adds, such as Android's
    Translate. A tap on the caret's handle brings up Paste.
  - **iOS 16+** gets the native edit menu.
  - **Desktop.** A right-click opens a vertical menu at the pointer.
  - **Design.** The visuals are the web's `KunContextMenu`: the `content1`
    panel, `light` rows, a minimum width of 192, and 12px from the viewport
    edges.
  - **Labels** come from kun_ui_messages' new `textSelection` group, so
    they follow `KunMessagesScope`. The menu reaches a `KunTheme` or
    `KunMessagesScope` you put inside a route.
  - **Accessibility.** Each item is a labelled button to a screen reader,
    in the order it is drawn.
  - **Not affected.** On Flutter web the browser's own context menu still
    shows, as it does for every `EditableText`. KunSelect's search field is
    not wired yet.
  - **Tests.** A plain tap on these fields now needs an `Overlay` ancestor.
    An app's `Navigator` already provides one, but a widget test that
    builds a bare tree has to add one.
  - **Custom catalogs.** kun_ui_messages 2.47.0 adds a required
    `textSelection` group to `KunMessages`, so a `KunMessages` you build
    yourself needs it too.


- **A `KunImage` with a skeleton or a `thumbhash` now fills a box its parent
  sizes.** With no `width`, `height` or `aspectRatio`, the picture used to
  lay out at its own ratio inside a tight parent and sit in the top-left
  corner, with the placeholder showing in the rest of the box, so `fit` had
  no visible effect. In a `SizedBox(width: 150, height: 214)`, a 792x1000
  picture drew at 150x189. It now fills the box as `fit` says, as a bare
  image and the web's `size-full` img always did. A loose parent still gets
  the picture's own size. Affects 0.10.0. You can drop an `aspectRatio` you
  added as a workaround.

## 0.10.0

Built on kun-ui 2.45.0. Most items are gaps the kungal app hit on a Pixel
10 Pro. The avatar frames come with the 2.45.0 contract. Nothing here is a
breaking change.

- **A `fullWidth` `KunButton` no longer fills a bounded height.** It
  centred its label through `Container.alignment`, whose `Align` fills every
  bounded axis, so four full-width buttons in a bottom bar took the whole
  screen. The button now stretches to the full width and keeps its own
  height, which is what the web's `w-full` does. Affects every release
  before this one. Remove any `IntrinsicHeight` you added as a workaround.
- `KunInput` takes `controller`, `focusNode`, `textInputAction` and
  `onSubmitted`, and `KunTextarea` takes `controller` and `focusNode`. These
  are Flutter-only: the web's caret and Enter key are native `<input>`
  behaviour. With a controller, its text is the field's text and `value` is
  ignored; leave `value` unset, or a debug assert fires. The controller is
  how you insert at the selection, for example an uploaded image's markdown
  in a composer. `onChanged` still reports user edits and not the
  controller's, as Flutter's own fields do. The clear button and the char
  count follow the controller, including changes you make to it, and the
  count leaves out an open IME composition. A search field can now run on
  the keyboard's action key:
  `textInputAction: TextInputAction.search, onSubmitted: ...`.
- `KunRefreshIndicator`, KunUI's own pull-to-refresh, with no Material
  import. The web has no counterpart because the browser draws pull-to-refresh
  there, so KunUI draws it itself, as it does all browser-owned touch chrome.
  The gesture is Flutter's `RefreshIndicator` gesture, top edge only. The
  drawing is KunUI's: the spinner on the floating surface popovers use, in
  `color` (`primary` by default). `edgeOffset` and `displacement` work as
  they do in Material's widget. The spinner keeps turning under reduced
  motion, as `KunSpinner` does.
  Unlike Material's, it keeps the Android overscroll glow away for the
  whole pull: measured on the device, Material's condition let the glow draw
  across the list as soon as the pull armed.
- `KunImage`, now portable in the 2.45.0 contract. The URL goes through
  `KunUIConfig.imageProvider`, so your cache applies. It has the ThumbHash
  blur-up (`thumbhash`), the pulse `skeleton`, `aspectRatio`, `fit` (the
  web's `objectFit`), `width`/`height`, `fallbackSrc`, and
  `onLoad`/`onError`, each reported once per URL tried. `cacheWidth` and
  `cacheHeight` decode at thumbnail size. The placeholder stays until the
  image has faded in and only then fades itself, as kun-ui 2.45.0 fixed it on
  the web. `alt` has no English default: an unlabelled image is announced as
  an image, and `alt: ''` makes it decorative. Round it with a `ClipRRect`.
- `KunThumbHashImage(hash)`, the blur-up placeholder as an `ImageProvider`
  of its own, for a screen that holds the real image back. The decoder is a
  hand port of the reference ThumbHash (MIT), byte-exact against it, with no
  package. It builds the image from raw RGBA, not a PNG, and the blur was
  measured painting on a Pixel 10 Pro, where a package's PNG output fails to
  decode.
- `KunNavItem`, one destination of an app shell's navigation (kun-ui 2.45.0),
  replacing the recipe `docs/INTEGRATION.md` gave. A full-width `KunButton`,
  `flat` in `color` and announced as selected while `current`, `light`
  otherwise. `stacked` puts a 20px icon over the label for a rail or a bottom
  bar; otherwise the item is a left-aligned sidebar row. The `icon` takes any
  widget, so `KunBadge(count: n, child: Icon(...))` shows an unread count.
  `href` goes through `KunUIConfig.navigate`. The bar and the rail stay
  yours.
- **Avatar frames** (kun-ui 2.44.0). `KunUser` gains an optional
  `avatarDecoration: KunAvatarDecoration(src:, animatedSrc:)`. A `KunAvatar`
  at `md` or larger draws the frame 1.2 times its size around it, so
  `KunUserChip` gets frames with no change at the call site. The frame
  changes no layout and takes no taps. `decoration: KunAvatarDecorationMode`
  picks when the animated asset plays: `hover` (the default, while hovered or
  keyboard-focused), `always`, `static` or `none`. Reduced motion always
  shows the still image. Users without a decoration look exactly as before.
- `KunAvatar`'s loading pulse now holds as a flat fill until the picture has
  faded in, then fades itself, like `KunImage`. Before, it vanished the
  moment the picture started to fade in.
- `KunFontFamilies` from `kun_ui_tokens` 2.45.0 is re-exported: the web's
  code face, `--kun-font-mono`, as `mono` plus a `monoFallback` list. Merge
  `KunFontFamilies.monoStyle` onto a `KunText` step to set code in it:
  `KunText.sm.merge(KunFontFamilies.monoStyle)`. The fallback ends in
  `monospace`, which Android resolves to its own fixed-width face.
- The generated family now floors at `^2.45.0` (`kun_ui_tokens`,
  `kun_ui_icons`, `kun_ui_messages`).

## 0.9.1

- **0.9.0 could not compile for a consumer pinned to an older token family.**
  It called `KunImages.loadingImage`, new in `kun_ui_icons` 2.43.0, while
  declaring `kun_ui_icons: ^2.42.3` — so an app whose lockfile already held
  2.42.3 kept it, and `KunLoading` failed to build. The three generated
  dependencies now floor at `^2.43.0`, which is what the code needs. Upgrade
  straight to this version; 0.9.0 resolves correctly only from a clean
  lockfile.
- CI gained a third job that resolves the *lowest* version every constraint
  allows and analyzes and tests against it. `pub get` takes the newest, so
  nothing in the gate could see a floor that was too low.

## 0.9.0

- `KunAutocomplete` — the combobox the anchored-popup decision named as its
  last follower. The value is the field's *text*, not a chosen option: the
  user may type anything unless `allowCustomValue` is false, which empties a
  field whose text matches nothing shortly after it loses focus, and
  `onSelected` carries the whole option when one is committed. The keyboard
  never leaves the field — the arrow keys move the highlight, Enter commits,
  Escape and the Android back gesture close the list — because the list only
  suggests. `manualFilter` hands filtering to `onSearch` for a remote source,
  `debounce` holds that call until the user pauses, and the spinner covers
  both the wait and the request so a pending fetch never reads as "no
  matches". The field is a `KunInput`, so a label, helper text, an error and
  the control scale all come with it.
- `KunLoading` — the loading state, unblocked by kun-ui 2.43.0. With a child
  it is a veil: the content stays in place, dimmed, under the mascot, so the
  page does not jump when the request lands; without one it is the loader
  alone. `spinner` swaps the mascot for a ring at the five sizes, for a
  loading state beside a button. The mascot is the bundled
  `KunImages.loadingImage` — the same bytes the web inlines, and no network
  request. A veiled loader scales down rather than overflowing a block
  shorter than the mascot; the web spills out of the overlay instead, which
  CSS permits and a Flutter `Column` reports.
- Built on kun-ui 2.43.0 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.43.0), which emits that mascot and fixes
  `KunProgress`'s reported range — `aria-valuemax` was `max` beside a
  percentage `aria-valuenow`, so a bar of 60 out of 60 announced "100 out of
  60". This port already reported 0..100, and now says so rather than
  calling the web's range a bug.

## 0.8.1

Three accessibility defects an Android node dump found, none of which the
widget tests could see.

- **A `KunDropdown` trigger has a name again.** The wrapper excluded the
  trigger's own semantics and supplied no replacement, so the node was
  nameless — Android showed no node for it at all. The two are merged now,
  as the web's wrapper carries `role="button"` while the slotted trigger
  supplies the accessible name; it reads as `android.widget.Button` with the
  trigger's label, over a menu of `MenuItem`s. Affects 0.7.0.
- **`KunProgress` reports itself a progressbar.** It set a label and a value
  but no role, so Android rendered it as a plain `android.view.View` with
  the percentage as its text where the web has `role="progressbar"`. It now
  carries `SemanticsRole.progressBar`, and an indeterminate one still
  reports no value.
- **`KunCheckBox` no longer tells a screen reader it is disabled when it
  merely has no callback.** Its semantics node took `enabled` from the
  callback as well as the `disabled` prop, so a box an app drives from
  elsewhere announced itself disabled. `KunSwitch` and `KunButton` have
  always taken it from the prop alone, and the checkbox now does too — the
  callback still decides whether a tap does anything. Found in an Android
  accessibility-node dump, where the states demo's boxes read
  `enabled=false`.

## 0.8.0

The form and layout primitives every app reaches for.

- `KunCheckBox` — the box: the shared selection scale, a label that is part
  of the tap target, helper text, an error that takes precedence over it, a
  keyboard-only focus ring and the `single` circular shape. `indeterminate`
  is the select-all parent's "some but not all": a dash in place of the
  check, reported as a mixed check state, and visual only — the value only
  changes when the user toggles it, exactly as on the web.
- `KunCheckBoxGroup` — several choices out of many, in three presentations
  (`classic`, `pill`, `card`), either stacked or wrapped in a row. `max`
  caps the selection: past it an unchosen option dims and refuses, calling
  `onInvalid`, while a chosen one still toggles off. `onChanged` carries the
  new list rather than a read-back, so it is never a click behind. The
  keyboard is the WAI-ARIA checkbox pattern — every box its own tab stop,
  Space or Enter to toggle, and no arrow-key selection, which belongs to
  radios.
- `KunRadioGroup` — one choice out of several, in the same three
  presentations. Its keyboard is the radio pattern instead: the group is one
  tab stop, and the arrow keys move *and* choose in one step, skipping
  disabled options and wrapping. Tab lands on the chosen option, or on the
  first enabled one when nothing is chosen.
- `KunSelectionMetrics` — the shared box/dot/check/gap scale the three read,
  so a checkbox and a radio of one `KunUISize` draw identically. The
  translation of `kunSelectionSizeClasses`.
- `KunProgress` — the bar and the ring: `solid`, `gradient`, `striped` and
  `circle`, five thicknesses, the rounding steps and an optional label on
  the bar or inside the ring. `indeterminate` sweeps the bar and spins the
  ring, and reports no value to assistive technology; every looping
  animation stops under reduced motion.
- `KunDivider` — the separator, with an optional label in the middle. Every
  hue is drawn at 20% and `neutral` takes the shared border token, as the
  web tints a separator down deliberately. A dashed rule is measured, not
  guessed: Chrome draws a dash of twice the line's thickness and stretches
  the gap so a whole number of dashes fills the rule, and so does this.

`KunLoading` is not ported. Its default form renders `KUN_LOADING_IMAGE`,
and `kun_ui_icons` carries only `nullImage` and `avatarFallback` — the
mascot has to be generated upstream before the component can exist here, so
it has been reported rather than hand-added.

## 0.7.0

The anchored-popup family the `KunSelect` portal decision was made for.

- `KunTooltip` — the hint: it opens on hover and on focus after `delayShow`,
  lingers for `delayHide`, closes on Escape, and flips to the opposite side
  when there is no room. `hideOnMobile` suppresses it under the `sm`
  breakpoint, as the web's `hidden sm:block` does. The trigger keeps its own
  semantics and carries the text as its description, which is what a screen
  reader reads; the panel itself is excluded, so nothing is announced twice.
  `content` replaces the text with a widget in the panel only.
- `KunPopover` — the anchored dialog: twelve placements, `autoPosition` to
  flip, shift and cap it to the room available, a caret, `fullWidth`, and a
  controller for opening it from application code. It behaves as a dialog
  and not only reports itself as one: opening moves focus into the panel and
  closing returns it. `openOn: KunPopoverTrigger.hover` is the navigation
  menu — it opens without taking focus, a `group` makes a row of them behave
  as a menu bar, and a coordinate safe triangle lets the pointer cut the
  corner to reach the panel without it closing. A touch still opens it with
  a tap.
- `KunDropdown` — the action menu, with the WAI-ARIA menu-button keyboard:
  one tab stop, Down or Enter opening on the first row and Up on the last,
  arrow keys that skip disabled rows and wrap, Home and End, type-ahead, and
  Escape or Tab to close with focus back on the trigger. Rows carry a
  colour, an optional icon and an optional `href` that goes through
  `KunUIConfig.navigate`. It is deliberately not built on `KunPopover`, as
  the web keeps them apart: a `dialog` cannot carry `menu`/`menuItem`.
- All three register with the dismiss-layer stack 0.6.6 introduced, so the
  Android back gesture closes the innermost one and leaves the page alone.
- `opaque` is not ported (`KunPopover`). It forces a panel opaque against a
  globally lowered `--kun-surface-opacity`, a CSS variable a site sets to
  frost every surface; this port has no such knob and paints `content1`
  opaque already.

## 0.6.6

- **A back gesture dismisses the innermost layer only.** 0.6.5 gave the
  `KunSelect` trigger a `PopScope`, which closed the popup instead of the
  page — but inside a `KunModal` it closed the popup *and* the modal,
  because a portal has no route of its own, so its scope registers with the
  route it was opened from and a route invokes every scope registered with
  it. The layers now share a stack: a modal route and an anchored popup
  each push themselves while open, and a scope acts only when it is on top.
  One back on a select open inside a modal closes the popup and leaves the
  modal; the next one closes the modal. A `showKunAlert` dialog registers
  the same way, so back still resolves its future with `false`. Nothing
  changes for a select or a modal on its own, and a closed one never blocks
  a back. Measured on a Pixel 10 Pro with the navigation bar's Back button:
  one press on a select open inside a modal left the modal standing, the
  next closed it, and on a plain page one press closed the popup with the
  app still in front. A *searchable* select takes two, because the first
  press closes the soft keyboard — Android's own behaviour, not ours.

## 0.6.5

- **A `KunSelect` trigger reads what it paints.** Its semantics value was
  the trigger *text*, which for a `multiple` select is a count, so a
  TalkBack user heard "2, Frameworks" while two named chips were on screen
  and had to swipe through them — nodes of their own — to learn which two.
  The web's `role="combobox"` has no value of its own: a screen reader
  reads its content, and the chips are that content. The value is now the
  painted chip labels (`Vue, Solid`, with `+N` when `maxVisibleTags`
  collapses the rest), and the painted content is no longer a node beside
  it. Measured on a Pixel 10 Pro: the node went from `2, Frameworks` with
  `Vue` and `Solid` beside it to `Vue, Solid, Frameworks` with no chip
  nodes. A single select reads as before, minus the duplicate child node
  that repeated its value.
- **The system back gesture closes an open popup instead of the page.**
  The popup is a portal, not a route, so back went past it to the page:
  with the popup open it popped the whole screen and dismissed nothing
  (measured with `handlePopRoute`, the message the engine sends on a back
  gesture). The trigger now carries a `PopScope` that blocks the pop while
  the popup is open and closes the popup instead — what Escape does on the
  web, and what Android's back means. A second back leaves the screen as
  usual, and a closed select never blocks anything. Inside a `KunModal`,
  back still closes the modal as well: both scopes are registered with the
  modal's route and a route invokes every one of them. That is what
  happened before this change too; dismissing only the innermost layer
  needs a shared scope, noted as an open gap in `docs/architecture.md`.

## 0.6.4

- Built on kun-ui 2.42.3 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.42.3). The contract and the generated packages are
  unchanged from 2.42.2; the release carries the web fix below.
- **A `KunTab` whose items all carry an `href` is navigation, not a
  tablist**, as on the web since kun-ui 2.42.3. Such a strip goes to pages,
  so nothing there controls a tab panel: it no longer reports
  `SemanticsRole.tabBar` or `SemanticsRole.tab`, and only the current item
  is reported selected — the flag Flutter renders as the web's
  `aria-current` — instead of every item carrying a selected-or-not tab
  role. Every enabled item is now its own tab stop, where a roving tab stop
  left only the current one reachable, and KunTab no longer handles the
  arrow keys, Home or End, each of which used to be a page navigation.
  Enter and Space still activate the focused item, which is what the web
  gets from the anchor. A mixed strip, where only some items link, stays a
  tablist. Measured on the gallery's release web build: `/kuntab/links`
  reports `role="button"` per item with `aria-current="true"` on the current
  one alone, while `/kuntab/basic` still reports `role="tablist"` and three
  `role="tab"`. The item stays a tappable node rather than a Flutter link:
  link semantics render an `<a>` whose `href` the browser may follow, and a
  `KunTabItem.href` is whatever string the app's `KunUIConfig.navigate`
  understands, not necessarily a URL.

## 0.6.3

- **A `KunInput` or `KunTextarea` hides its placeholder while an IME is
  composing.** The placeholder was painted under the composing text, because
  it was shown while the *reported* `value` was empty and composing text is
  deliberately not reported until it commits. It now follows what the field
  paints. Measured with Gboard's Simplified Chinese keyboard on a Pixel 10
  Pro: "Inline composing" ships off, and with it on, `ni hao` overlapped the
  placeholder. The web never had this: its `<input>` carries the composing
  text as its own value, so the browser drops the native placeholder.

## 0.6.2

- Built on kun-ui 2.42.2 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.42.2). The contract changed three descriptions and no
  names.
- **Screen readers find the clear button of a `KunSelect` again**, as on
  the web since kun-ui 2.42.2. 0.6.1 hid it, so a touch screen-reader user
  (TalkBack, VoiceOver) could not clear a `clearable` single-choice select.
  It is now a labelled button (`select.clear`) beside the trigger's value,
  not inside it, so its label is not read as part of the value. It is still
  not a keyboard focus stop, and Backspace or Delete remains the keyboard
  path.
- **Pressing the clear button while the popup is closed moves focus to the
  trigger.** The button disappears with the value, and a screen reader
  that was on it would otherwise have nowhere to be. After a mouse press
  the focus ring stays hidden until the next key press. With the popup
  open, focus stays where it was.
- The trigger's semantics node is now the value area, as the web's
  `role="combobox"` element is, rather than the whole box. Its label,
  value and actions are unchanged. The chip × is still hidden from screen
  readers. To remove a value with a screen reader, untick it in the popup.

## 0.6.1

- Built on kun-ui 2.42.1 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.42.1). The contract changed three descriptions and no
  names.
- **Backspace or Delete on a focused `KunSelect` trigger removes a value**,
  as on the web since kun-ui 2.42.1. A `KunSelect.multiple` loses its last
  value, `clearable` or not. A `clearable` single-choice select clears. A
  single-choice select that is not `clearable` ignores the key. The keys
  work with the popup open too. While the search field has focus, they edit
  the search text.
- **The chip × and the clear button of a `KunSelect` are pointer-only.**
  Screen readers no longer find them, and they were never keyboard focus
  stops. The web made them `aria-hidden` in the same release. Keyboard
  users now use Backspace or Delete. A screen reader user can deselect a
  `KunSelect.multiple` value from its popup.
- `KunTab` is unchanged: its keyboard focus ring was already in the tab's
  text colour from the first frame. kun-ui 2.42.1 fixed the web's ring,
  which used to fade in from primary.

## 0.6.0

- Built on kun-ui 2.42.0 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.42.0). The contract changed three descriptions and no
  names. The behaviour those releases changed is ported below.
- **Keyboard focus is visible** on `KunAvatar` and `KunUserChip` links, a
  `clickable` `KunCard` and the close button of a `KunMessage` toast. As on
  the web since kun-ui 2.41.0, a 2px line in primary at 50% sits 2px outside
  the control and follows its shape. Keyboard focus shows it and a tap does
  not.
- **`KunTab` shows keyboard focus** too, as the web has since 2.41.0: a line
  inside the tab, in the tab's text colour at 50%. A click leaves none, as
  the browser's `:focus-visible` does, and the next key press brings it back.
  The 0.2.0 (`KunCard`), 0.4.0 (`KunTab`) and 0.5.0 (`KunAvatar`) entries
  say these controls draw no focus indicator, like the web's. That was true
  of the web then and is no longer.
- **A horizontal `KunTab` with `fullWidth` splits the width between its
  tabs.** Before, the strip filled its parent and the tabs stayed packed at
  the start. Each tab now gets an equal share, and never less than its
  label needs. Tabs that do not fit still scroll. `align` places each label
  inside its tab. To keep the packed layout, drop `fullWidth`. A vertical
  strip is unchanged.
- **A disabled tab no longer changes colour under the mouse**, and every
  tab of a disabled `KunTab` shows the forbidden cursor. Before, a disabled
  tab took the foreground colour on hover, and only a disabled item showed
  the forbidden cursor.
- **A `KunUser` whose `id` is 0 is not a link.** `KunAvatar` and
  `KunUserChip` render it as plain content. kun-ui 2.42.0 documents `id: 0`
  as "no profile", which is what the web has always done. Pass 0 for an
  unknown or deleted author, or for a signed-out viewer.
- **`KunInput` and `KunTextarea` do not call `onChanged` while an input
  method is composing.** They report the committed text once the
  composition ends, as the web's fields do since kun-ui 2.40.3. Rebuilding
  the field during a composition no longer resets its text. Before, every
  composing edit reached `onChanged`, so a search driven by it ran on
  romanised input the user had not chosen yet.

## 0.5.0

- `KunSkeleton` — the loading placeholder: `text` (one em tall), `circle`
  and `rect`, with a `width` or a `widthFactor`, a `height` and `rounded`.
  It pulses as the web's does, and stops under reduced motion. With
  `loaded`, it shows its `child` instead. Screen readers skip it.
- `KunAvatar` and `KunUser` — a user's picture at the web's seven sizes. A
  user without a picture gets a pick from `avatarFallbackPool`, the same
  pick the web makes for the same name. A debug build warns once when the
  pool is empty. A picture that fails to load falls back to the bundled
  image. While the picture loads, the avatar pulses, and then the picture
  fades in. With a user and `isNavigation`, the avatar is a link that
  opens the profile through `KunUIConfigScope`. It scales up on hover and
  answers Space and Enter. Like the web's, it draws no focus indicator.
- `KunUserChip` — an avatar with a name and an optional description, each
  cut to one line. With a user and `isNavigation`, the whole chip is one
  link. A missing name reads as the unknown-user string. The web's chip
  is a block that fills its container, but this one is only as wide as its
  content.
- `KunSelect` and `KunSelect.multiple` — a select with a popup anchored to
  its trigger.
  - **Placement:** the popup opens below the trigger, or above it when its
    list does not fit below. It is at most 280 tall, stays 8px inside the
    screen and follows the trigger as the page scrolls.
  - **Width:** `popupWidth` makes the popup as wide as the trigger, as wide
    as its content (`auto`) or a fixed width.
  - **In a modal:** the popup is not a route, so it works inside a
    `KunModal`. Escape closes the popup first, then the modal.
  - **Multiple:** the chosen values show as removable chips in the order
    they were picked. `maxVisibleTags` collapses the rest into a `+N` chip,
    and a chosen value keeps its label after a search replaces `options`.
  - **Search:** `searchable` adds a search box. `manualFilter`, `debounce`,
    `onSearch` and `loading` cover a remote source, and filtering waits
    while an input method is composing.
  - **Keyboard:** matches the web. The arrow keys skip disabled options and
    wrap, Home and End jump, and typing on a list without a search box
    jumps to the matching option.
  - **Focus ring:** follows the browser's `:focus-visible`. A mouse press
    leaves none, and a key press brings it back.
  - **Custom rows:** `optionBuilder` builds each row, and a subclass of
    `KunSelectOption` carries extra fields to it.

## 0.4.0

- `KunBadge` — a count or a dot on the corner of any widget, or on its own
  inline: the web's three sizes, four corners, `max` (a count above it shows
  as `99+`), `showZero`, `show`, any `KunUIColor`, and the background-coloured
  ring that separates an anchored badge from what it sits on. With a
  `semanticLabel` it is announced as a live region, so a changing unread count
  is read out.
- `KunUIConfigScope` and `KunUIConfig` — the app-wide settings the web keeps
  on its `KunUIConfig`: `navigate` (the app's router, for the components
  that navigate), `userLinkTemplate`, `avatarFallbackPool` and
  `imageProvider` (every image URL KunUI loads goes through it, so an app
  brings its own cache). Optional, like `KunMessagesScope`. Without
  `navigate`, a tap that would navigate does nothing, and a debug build
  says so once. `kunPickAvatarFallback` is the web's fallback pick, hash
  for hash.
- `KunTab` — the tab strip: the web's five variants with the sliding
  indicator, three sizes, any `KunUIColor`, vertical strips, `fullWidth`,
  `align`, and disabled tabs or a disabled strip. The value is controlled
  (`value` + `onChanged`). An item with an `href` navigates through
  `KunUIConfigScope` on every tap, including a tap on the selected tab. A
  horizontal strip wider than its parent scrolls inside it: the edges that
  can scroll fade out, chevrons page through it, and the selected tab is
  kept in view. Arrow keys move the selection and focus with it, Home and
  End jump to the ends, and Tab visits only the selected tab. Screen
  readers hear a tab bar of tabs. `tabBuilder` replaces a tab's content and
  receives the app's own `KunTabItem` subclass. The indicator re-measures
  on any relayout, such as a parent resize or a text scale change. Under
  the platform's reduced-motion setting the indicator, colours and
  scrolling jump instead of animating, as the web's base stylesheet makes
  them. Like the web's, the strip draws no focus indicator.
  `KunTabPanels` is not ported: switch content on `value`.
- `KunModal` — the dialog. It is controlled (`value` + `onChanged`, then
  `onClose` after a dismissal by the user) and opens as a route on the root
  `Navigator`, so it draws nothing where it sits. It has the web's five
  sizes, `placement` (`auto` is a bottom sheet below `md` and follows a
  resize while open), inside or outside scrolling, the `alertdialog` role,
  `withContainer: false`, the header, the close button and the drag handle.
  The backdrop, Escape, the system back gesture and the close button
  dismiss it under the web's rules; with `isCloseRequestDismissable: false`,
  back closes the dialog and goes back on the page, as a browser's close
  request does. Focus moves into the dialog (onto its first control when it
  was opened from the keyboard), Tab stays inside, and focus returns to the
  trigger on close. On Android and iOS a sheet can be swiped down to
  dismiss, with the web's thresholds; a swipe never scrolls or taps what it
  started on, and scrolled content keeps the drag until it is back at its
  top. Screen readers hear a dialog named by its title. The content sees the
  theme, language and `KunUIConfigScope` in force where the `KunModal` sits.
  Under reduced motion it opens and closes at once. The panel is as wide as
  its content lays out, between the web's minimum and the size cap: a child
  that fills the width it is given, like a default `Row`, makes it as wide
  as the cap, where the browser would size it by its content.
- `showKunMessage` and `KunMessageProvider` — toasts. `showKunMessage`
  needs no `BuildContext`, so a repository or a notifier can raise one.
  Mount `KunMessageProvider` once, around the app's navigator
  (`WidgetsApp.builder`), and toasts render above every route, a `KunModal`
  included. It has the web's four types and six positions. An identical
  toast is counted instead of repeated, and each position shows at most
  five. The timer pauses while a mouse is over the toast or a pointer is
  pressed on it, and a progress bar shows the time left. A close button and
  a horizontal swipe dismiss a toast, and `dismissKunMessage` removes one by
  id. Toasts keep clear of the safe areas, and the bottom stacks rise above
  the on-screen keyboard, which the web's containers do not do. Screen
  readers hear `error` and `warn` toasts assertively and the others
  politely. `richText` is not ported, because it is HTML.
- `showKunAlert` — the confirm dialog, returning `Future<bool>`. It
  resolves `true` on confirm and `false` on cancel, Escape, back or the
  close button. A second call replaces the open dialog's content, and the
  first call then resolves `false`. The web's three types set the confirm
  color, and `confirmColor` overrides it. The backdrop does not dismiss it,
  as the `alertdialog` role requires. It needs no provider widget: the web
  has `KunAlertProvider` only because a Vue store cannot reach the component
  tree.
- `KunTheme`, `KunMessagesScope` and `KunUIConfigScope` are
  `InheritedTheme`s, so `InheritedTheme.capture` carries them into a route.
  A route is built under the navigator, not where it was opened: without
  this, a dialog opened inside a dark or differently localised subtree came
  up in the app's defaults.
- Built on kun-ui 2.40.2 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.40.2). The contract is unchanged for every claimed
  component. Font weights and the `border-kun` hairline now come from its
  `KunFontWeights` and `KunColorScheme.border`; no value changed.
- `KunCard` with `color: KunUIColor.neutral` is tinted at 21% instead of 30%.
  The web's `bg-default-100/30` starts from a `default-100` that already
  carries the global opacity (`KunColors.globalOpacity`, 0.7); the other
  colors' tints are unchanged.
- A tinted `KunCard` and `KunTab`'s scroll chevrons no longer show their
  shadow through their translucent fill. `BoxDecoration` paints a shadow
  under the box as well as around it, and CSS does not. 0.3.0 drew a
  tinted card about 6% darker than the web's, with a lighter rim inside
  its edge.
- `KunButton`'s focus ring fills its 2px gap as the web's
  `ring-offset-background` does: the page background at the global opacity,
  over the inner half of a 4px ring. 0.3.0 left the gap clear.
- Docs: `KunInput` and `KunTextarea` need an `Overlay` above them, as every
  Flutter text field does. 0.3.0 said every `WidgetsApp` provides one, which
  is not true: under `WidgetsApp.router` the `Overlay` comes from the
  `Navigator` the router delegate builds, and a delegate that builds none
  leaves the fields without one. A touch tap then asserts in a debug build.
  The dartdoc and `INTEGRATION.md` now say so.
- Reduced motion: when the platform asks for it
  (`MediaQuery.disableAnimations`), every transition is instant, as kun-ui's
  base stylesheet makes it under `prefers-reduced-motion`. That covers
  `KunButton`'s hover and press, `KunCard`'s hover layer and press,
  `KunChip`'s remove button, the focus ring and text colour of `KunInput`
  and `KunTextarea`, and `KunSwitch`'s track and thumb. `KunSpinner` keeps
  turning, as the web's does.

## 0.3.0

- `KunTextarea` — the multi-line text field: the shared control scale
  (padding and type), a label with a required marker, helper text and an
  error, `rows`, `autoGrow` with a `maxHeight` cap, a character counter,
  `readOnly`, and the same caret, selection, focus ring and accessibility
  behaviour as `KunInput`. `maxLength` is optional, as on the web since
  kun-ui 2.39.0: without it the counter shows the bare count. `maxLength` and
  the counter count user-perceived characters, where the browser counts
  UTF-16 code units. The web's `resize` handle is browser chrome and is not
  ported.
- `KunNull` — the empty state: the bundled mascot (`KunImages.nullImage`, no
  network request) above the locale's "nothing here" line. `image` takes any
  `ImageProvider` in place of the web's `src` URL. The mascot is decorative to
  assistive technology, where the web gives it an untranslated `alt="empty"`.
- `KunSwitch` — the toggle: the web's own five-step track and thumb scale, a
  label row that is the tap target, helper and error text, and a
  keyboard-only focus ring. The track colour eases, the thumb slides on
  `KunEasing.emphasized`. Screen readers hear a switch; the web's checkbox
  input has no `role="switch"`. As in a browser checkbox, Enter does not
  toggle it on the web; Space does, and Enter does elsewhere.
- Built on kun-ui 2.39.0 (`kun_ui_tokens`, `kun_ui_icons` and
  `kun_ui_messages` ^2.39.0). Its `KunShadows` convert the web's blur instead
  of copying it, so every elevation — `KunCard`, `KunInput`, `KunTextarea` —
  now draws as tight as the browser's; 2.38.0 drew each about 20% softer.
- The `shadow` variant (`KunButton`, `KunChip`) takes its glow from
  `KunShadows.glow`. The hand-copied glow had the same unconverted blur.
- `KunButton`'s hover and press, `KunChip`'s remove button and `KunCard`'s
  hover layer and press run on the web's default transition curve
  (`KunDefaultTransition`); they had `KunEasing.standard`, which their web
  classes never name.
- `KunBreakpoints` defaults come from `KunBreakpointWidths`. The values are
  unchanged.
- `KunButton` and `KunChip`'s remove button answer Enter in a browser. Flutter
  web sends Enter as `ButtonActivateIntent`, which neither handled, so only
  Space pressed them there; other platforms were unaffected.
- A `clickable` `KunCard` takes keyboard focus and is tapped by Space and
  Enter, as the web's `<button>` card is. Like the web's, it draws no focus
  indicator.
- `KunInput`: a click or tap places the caret, and a drag, double-tap or
  long-press selects. 0.2.0 moved the caret to the end on every tap and could
  not select with the pointer at all. Touch selection handles and a copy/paste
  toolbar are still absent.
- `KunInput`: with Flutter web's accessibility turned on, the field could not
  be typed into — its semantics node never said it was enabled, and the web
  engine renders such a field as a disabled `<input>`. It now reports its
  enabled state and answers the tap and focus actions.
- `KunInput`: the focus ring fades in and out over `KunDurations.fast`, as the
  web's `transition-[color,box-shadow]` does. The border colour still changes
  at once; the web does not transition it either.
- `KunInput`: a disabled field can no longer take focus, from the keyboard or
  otherwise. Disabling a focused field blurs it and calls `onBlur`.
- `KunInput` and `KunTextarea` need an `Overlay` ancestor, as every Flutter
  text field does. `WidgetsApp` — and so `MaterialApp` and `CupertinoApp` —
  provides one; a bare widget tree, such as a test, has to add it.

## 0.2.0

The first components ported on demand, chosen by how heavily the web library
is actually used across the ecosystem's sites.

- `KunCard` — the raised `content1` surface: header / cover / body / footer
  slots, the four-step padding scale, the colored tints, the hover state
  layer, and `clickable` for press feedback. Link mode stays with the app's
  router, as the contract specifies.
- `KunChip` — the pill: the variant x color matrix at chip scale, `start` and
  `end` widgets, and a removable x.
- `KunInput` — the single-line text field: the shared control scale (an input
  and a button of the same size line up), label with a required marker,
  helper text, an error that takes the border and ring to `danger`, prefix
  and suffix widgets, a clear button and a password reveal toggle.
- `KunChipMetrics` — the chip size scale, the translation of the web's
  `kunChipSizeClasses`.
- `KunMessagesScope` — the strings KunUI renders for itself (a chip's close
  button, an input's clear and reveal buttons) resolve from the generated
  `kun_ui_messages` catalogs, the same ones the web bundle resolves
  `t('chip.remove')` from; `kun_ui` re-exports the package. `zh-CN` is the
  built-in default and the scope is never required, so no widget gained an
  ancestor: wrap a subtree in `KunMessagesScope(messages: KunMessages.en,
  ...)` to switch language. It is deliberately not a field on `KunThemeData`
  — the web carries its locale on `KunUIConfig`, not on the theme, and an app
  that switches language does not switch colors.
- Spacing and type come from the tokens. `KunControlMetrics`,
  `KunChipMetrics`, `KunCardPadding` and every gap, margin, icon size and
  label style inside the widgets now read `KunSpacing` and `KunText` (new in
  `kun_ui_tokens` 2.38.0) instead of restating Tailwind's numbers, so a web
  class translates by reading its step (`px-2.5` is `KunSpacing.unit * 2.5`)
  and an upstream change reaches this port through the dependency. No value
  changed. `KunControlMetrics.textStyle` and `KunChipMetrics.textStyle` are
  now fields holding a `KunText` step; `fontSize` and `lineHeight` remain, as
  getters.
- Text sits in its line where the browser puts it. CSS splits a line's extra
  height evenly above and below the glyphs; Flutter's default splits it by
  the font's ascent/descent ratio, which set every KunUI label 1.2–2.6px
  lower than the web. Control and chip labels, input text, labels, helper
  text and errors now lay out with `TextLeadingDistribution.even`, and
  `KunTheme` sets it on the ambient text style, so an app's own text under a
  `KunTheme` that sets a `height` lines up the same way. No box changes size;
  only glyphs move inside their line.
- `KunSpinner` drops its bare black fallback color. It was unreachable:
  `IconTheme.of` already fills a missing color.
- Contract: adopted `kun_ui_tokens` / `kun_ui_icons` 2.38.0, up from the
  2.35.1 that 0.1.0 shipped against; `kun_ui_messages` arrives at the same
  version. Every hop to 2.37.0 was a lockstep version bump and 2.38.0 adds
  only the spacing and type scales above; the contract entries for
  everything this port claims are unchanged throughout — the adoption costs
  no new surface.
- `scripts/contract-lag.sh` and a weekly workflow behind it: the parity job
  pins itself to the contract in `pubspec.lock`, so it cannot see this port
  falling behind a newer upstream release. This reports that, with what
  adopting the newer contract would cost.

## 0.1.0

Initial release: the KunUI theme system and the first widgets.

- `KunTheme` / `KunThemeData` — KunUI's own `InheritedWidget` theme (no
  Material `ThemeData` coupling), carrying the generated `KunColorScheme`,
  the app-wide default corner rounding, and the responsive breakpoints.
- The design vocabulary as Dart enums: `KunUIVariant`, `KunUIColor`,
  `KunUISize`, `KunUIRounded` — the same unions the web contract speaks.
- `KunVariantStyle` — the variant × color matrix, resolved from tokens.
- `KunButton` — the full web contract surface: variants, semantic colors,
  the shared control size scale, loading, icon slots, icon-only squares.
- `KunSpinner` — the hand-written port of the one web icon no font glyph
  can carry (`svg-spinners:90-ring-with-bg`).
