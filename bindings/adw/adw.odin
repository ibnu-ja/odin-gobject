package adw

import gdk "../gdk"
import gio "../gio"
import glib "../glib"
import gobject "../gobject"
import gtk "../gtk"
import pango "../pango"
import "core:c"

// Describes the available system accent colors.
AccentColor :: enum c.int {
	// Use a blue color (`#3584e4`). This is the default value.
	BLUE   = 0,
	// Use a teal color (`#2190a4`).
	TEAL   = 1,
	// Use a green color (`#3a944a`).
	GREEN  = 2,
	// Use a yellow color (`#c88800`).
	YELLOW = 3,
	// Use a orange color (`#ed5b00`).
	ORANGE = 4,
	// Use a red color (`#e62d42`).
	RED    = 5,
	// Use a pink color (`#d56199`).
	PINK   = 6,
	// Use a purple color (`#9141ac`).
	PURPLE = 7,
	// Use a slate color (`#6f8396`).
	SLATE  = 8,
}

// Describes the possible states of an [class@Animation].
//
// The state can be controlled with [method@Animation.play],
// [method@Animation.pause], [method@Animation.resume],
// [method@Animation.reset] and [method@Animation.skip].
AnimationState :: enum c.int {
	// The animation hasn't started yet.
	IDLE     = 0,
	// The animation has been paused.
	PAUSED   = 1,
	// The animation is currently playing.
	PLAYING  = 2,
	// The animation has finished.
	FINISHED = 3,
}

// Describes the available button styles for [class@Banner].
//
// New values may be added to this enumeration over time.
//
// See [property@Banner:button-style].
BannerButtonStyle :: enum c.int {
	// The default button style.
	DEFAULT   = 0,
	// A button in the suggested action style.
	SUGGESTED = 1,
}

// Describes length types for [struct@BreakpointCondition].
//
// See [ctor@BreakpointCondition.new_length].
//
// New values may be added to this enumeration over time.
BreakpointConditionLengthType :: enum c.int {
	// true if the width is greater than or
	//   equal to the condition value
	MIN_WIDTH  = 0,
	// true if the width is less than or
	//   equal to the condition value
	MAX_WIDTH  = 1,
	// true if the height is greater than or
	//   equal to the condition value
	MIN_HEIGHT = 2,
	// true if the height is less than or
	//   equal to the condition value
	MAX_HEIGHT = 3,
}

// Describes ratio types for [struct@BreakpointCondition].
//
// See [ctor@BreakpointCondition.new_ratio].
//
// New values may be added to this enumeration over time.
BreakpointConditionRatioType :: enum c.int {
	// true if the aspect ratio is
	//   greater than or equal to the condition value
	MIN_ASPECT_RATIO = 0,
	// true if the aspect ratio is
	//   less than or equal to the condition value
	MAX_ASPECT_RATIO = 1,
}

// Describes title centering behavior of a [class@HeaderBar] widget.
CenteringPolicy :: enum c.int {
	// Keep the title centered when possible
	LOOSE  = 0,
	// Keep the title centered at all cost
	STRICT = 1,
}

// Application color schemes for [property@StyleManager:color-scheme].
ColorScheme :: enum c.int {
	// Inherit the parent color-scheme. When set on the
	//   `AdwStyleManager` returned by [func@StyleManager.get_default], it's
	//   equivalent to [enum@Adw.ColorScheme.prefer-light].
	DEFAULT      = 0,
	// Always use light appearance.
	FORCE_LIGHT  = 1,
	// Use light appearance unless the system
	//   prefers dark colors.
	PREFER_LIGHT = 2,
	// Use dark appearance unless the system prefers
	//   prefers light colors.
	PREFER_DARK  = 3,
	// Always use dark appearance.
	FORCE_DARK   = 4,
}

// Describes the available presentation modes for [class@Dialog].
//
// New values may be added to this enumeration over time.
//
// See [property@Dialog:presentation-mode].
DialogPresentationMode :: enum c.int {
	// Switch between [enum@Adw.DialogPresentationMode.floating]
	//   and [enum@Adw.DialogPresentationMode.bottom-sheet] depending on available
	//   size.
	AUTO         = 0,
	// Present dialog as a centered floating window.
	FLOATING     = 1,
	// Present dialog as a bottom sheet.
	BOTTOM_SHEET = 2,
}

// Describes the available easing functions for use with
// [class@TimedAnimation].
//
// New values may be added to this enumeration over time.
Easing :: enum c.int {
	// Linear tweening.
	LINEAR              = 0,
	// Quadratic tweening.
	EASE_IN_QUAD        = 1,
	// Quadratic tweening, inverse of
	//   [enum@Adw.Easing.ease-in-quad].
	EASE_OUT_QUAD       = 2,
	// Quadratic tweening, combining
	//   [enum@Adw.Easing.ease-in-quad] and [enum@Adw.Easing.ease-out-quad].
	EASE_IN_OUT_QUAD    = 3,
	// Cubic tweening.
	EASE_IN_CUBIC       = 4,
	// Cubic tweening, inverse of
	//   [enum@Adw.Easing.ease-in-cubic].
	EASE_OUT_CUBIC      = 5,
	// Cubic tweening, combining
	//   [enum@Adw.Easing.ease-in-cubic] and [enum@Adw.Easing.ease-out-cubic].
	EASE_IN_OUT_CUBIC   = 6,
	// Quartic tweening.
	EASE_IN_QUART       = 7,
	// Quartic tweening, inverse of
	//   [enum@Adw.Easing.ease-in-quart].
	EASE_OUT_QUART      = 8,
	// Quartic tweening, combining
	//   [enum@Adw.Easing.ease-in-quart] and [enum@Adw.Easing.ease-out-quart].
	EASE_IN_OUT_QUART   = 9,
	// Quintic tweening.
	EASE_IN_QUINT       = 10,
	// Quintic tweening, inverse of
	//   [enum@Adw.Easing.ease-in-quint].
	EASE_OUT_QUINT      = 11,
	// Quintic tweening, combining
	//   [enum@Adw.Easing.ease-in-quint] and [enum@Adw.Easing.ease-out-quint].
	EASE_IN_OUT_QUINT   = 12,
	// Sine wave tweening.
	EASE_IN_SINE        = 13,
	// Sine wave tweening, inverse of
	//   [enum@Adw.Easing.ease-in-sine].
	EASE_OUT_SINE       = 14,
	// Sine wave tweening, combining
	//   [enum@Adw.Easing.ease-in-sine] and [enum@Adw.Easing.ease-out-sine].
	EASE_IN_OUT_SINE    = 15,
	// Exponential tweening.
	EASE_IN_EXPO        = 16,
	// Exponential tweening, inverse of
	//   [enum@Adw.Easing.ease-in-expo].
	EASE_OUT_EXPO       = 17,
	// Exponential tweening, combining
	//   [enum@Adw.Easing.ease-in-expo] and [enum@Adw.Easing.ease-out-expo].
	EASE_IN_OUT_EXPO    = 18,
	// Circular tweening.
	EASE_IN_CIRC        = 19,
	// Circular tweening, inverse of
	//   [enum@Adw.Easing.ease-in-circ].
	EASE_OUT_CIRC       = 20,
	// Circular tweening, combining
	//   [enum@Adw.Easing.ease-in-circ] and [enum@Adw.Easing.ease-out-circ].
	EASE_IN_OUT_CIRC    = 21,
	// Elastic tweening, with offshoot on start.
	EASE_IN_ELASTIC     = 22,
	// Elastic tweening, with offshoot on end, inverse of
	//   [enum@Adw.Easing.ease-in-elastic].
	EASE_OUT_ELASTIC    = 23,
	// Elastic tweening, with offshoot on both ends,
	//   combining [enum@Adw.Easing.ease-in-elastic] and
	//   [enum@Adw.Easing.ease-out-elastic].
	EASE_IN_OUT_ELASTIC = 24,
	// Overshooting cubic tweening, with backtracking on start.
	EASE_IN_BACK        = 25,
	// Overshooting cubic tweening, with backtracking on end,
	//   inverse of [enum@Adw.Easing.ease-in-back].
	EASE_OUT_BACK       = 26,
	// Overshooting cubic tweening, with backtracking on both
	//   ends, combining [enum@Adw.Easing.ease-in-back] and
	//   [enum@Adw.Easing.ease-out-back].
	EASE_IN_OUT_BACK    = 27,
	// Exponentially decaying parabolic (bounce) tweening,
	//   on start.
	EASE_IN_BOUNCE      = 28,
	// Exponentially decaying parabolic (bounce) tweening,
	//   with bounce on end, inverse of [enum@Adw.Easing.ease-in-bounce].
	EASE_OUT_BOUNCE     = 29,
	// Exponentially decaying parabolic (bounce) tweening,
	//   with bounce on both ends, combining [enum@Adw.Easing.ease-in-bounce] and
	//   [enum@Adw.Easing.ease-out-bounce].
	EASE_IN_OUT_BOUNCE  = 30,
	// Cubic bezier tweening, with control points in (0.25, 0.1) and (0.25, 1.0).
	//
	// Increases in velocity towards the middle of the animation, slowing back down
	// at the end.
	EASE                = 31,
	// Cubic bezier tweening, with control points in (0.42, 0.0) and (1.0, 1.0).
	//
	// Starts off slowly, with the speed of the animation increasing until complete.
	EASE_IN             = 32,
	// Cubic bezier tweening, with control points in (0.0, 0.0) and (0.58, 1.0).
	//
	// Starts quickly, slowing down the animation until complete.
	EASE_OUT            = 33,
	// Cubic bezier tweening, with control points in (0.42, 0.0) and (0.58, 1.0).
	//
	// Starts off slowly, speeds up in the middle, and then slows down again.
	EASE_IN_OUT         = 34,
}

// Describes the possible folding behavior of a [class@Flap] widget.
FlapFoldPolicy :: enum c.int {
	// Disable folding, the flap cannot reach narrow
	//   sizes.
	NEVER  = 0,
	// Keep the flap always folded.
	ALWAYS = 1,
	// Fold and unfold the flap based on available
	//   space.
	AUTO   = 2,
}

// Describes transitions types of a [class@Flap] widget.
//
// It determines the type of animation when transitioning between children in a
// [class@Flap] widget, as well as which areas can be swiped via
// [property@Flap:swipe-to-open] and [property@Flap:swipe-to-close].
FlapTransitionType :: enum c.int {
	// The flap slides over the content, which is
	//   dimmed. When folded, only the flap can be swiped.
	OVER  = 0,
	// The content slides over the flap. Only the
	//   content can be swiped.
	UNDER = 1,
	// The flap slides offscreen when hidden,
	//   neither the flap nor content overlap each other. Both widgets can be
	//   swiped.
	SLIDE = 2,
}

// Determines when [class@Flap] and [class@Leaflet] will fold.
FoldThresholdPolicy :: enum c.int {
	// Folding is based on the minimum size
	MINIMUM = 0,
	// Folding is based on the natural size
	NATURAL = 1,
}

// Describes what [class@InlineViewSwitcher] toggles display.
//
// <picture>
//   <source srcset="inline-view-switcher-display-modes-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="inline-view-switcher-display-modes.png" alt="inline-view-switcher-display-modes">
// </picture>
InlineViewSwitcherDisplayMode :: enum c.int {
	// Toggles only display labels.
	LABELS = 0,
	// Toggles only display icons.
	ICONS  = 1,
	// Toggles display both icons and labels.
	BOTH   = 2,
}

// Describes line justify behaviors in a [class@WrapLayout] or [class@WrapBox].
//
// See [property@WrapLayout:justify] and [property@WrapBox:justify].
JustifyMode :: enum c.int {
	// Don't justify children within a line.
	NONE   = 0,
	// Stretch each child within the line, keeping consistent
	//     spacing, so that the line fills the entire length.
	FILL   = 1,
	// Increase spacing between children, moving the children
	//     so that the first and last child are aligned with the beginning and end
	//     of the line. If the line only contains a single widget, it will be
	//     stretched regardless.
	SPREAD = 2,
}

// Describes the possible transitions in a [class@Leaflet] widget.
//
// New values may be added to this enumeration over time.
LeafletTransitionType :: enum c.int {
	// Cover the old page or uncover the new page, sliding from or towards the end according to orientation, text direction and children order
	OVER  = 0,
	// Uncover the new page or cover the old page, sliding from or towards the start according to orientation, text direction and children order
	UNDER = 1,
	// Slide from left, right, up or down according to the orientation, text direction and the children order
	SLIDE = 2,
}

// Describes length units.
//
// | Unit | Regular Text | Large Text |
// | ---- | ------------ | ---------- |
// | 1px  | 1px          | 1px        |
// | 1pt  | 1.333333px   | 1.666667px |
// | 1sp  | 1px          | 1.25px     |
//
// New values may be added to this enumeration over time.
LengthUnit :: enum c.int {
	// pixels
	PX = 0,
	// points, changes with text scale factor
	PT = 1,
	// scale independent pixels, changes with text scale factor
	SP = 2,
}

// Describes the direction of a swipe navigation gesture.
NavigationDirection :: enum c.int {
	// Corresponds to start or top, depending on orientation and text direction
	BACK    = 0,
	// Corresponds to end or bottom, depending on orientation and text direction
	FORWARD = 1,
}

// Describes child packing behavior in a [class@WrapLayout] or [class@WrapBox].
//
// See [property@WrapLayout:pack-direction] and
// [property@WrapBox:pack-direction].
PackDirection :: enum c.int {
	// Pack children from left to right for LTR languages,
	//     or top to bottom vertically.
	START_TO_END = 0,
	// Pack children from right to left for LTR languages,
	//     or bottom to top vertically.
	END_TO_START = 1,
}

// Describes the possible styles of [class@AlertDialog] response buttons.
//
// See [method@AlertDialog.set_response_appearance].
ResponseAppearance :: enum c.int {
	// the default appearance.
	DEFAULT     = 0,
	// used to denote important responses such as the
	//     affirmative action.
	SUGGESTED   = 1,
	// used to draw attention to the potentially damaging
	//     consequences of using the response. This appearance acts as a warning to
	//     the user.
	DESTRUCTIVE = 2,
}

// Determines how an [class@Sidebar] should look and behave.
//
// See [property@Sidebar:mode] and [property@ViewSwitcherSidebar:mode].
SidebarMode :: enum c.int {
	// The sidebar should be displayed as a sidebar
	SIDEBAR = 0,
	// The sidebar should be displayed as boxed lists page
	PAGE    = 1,
}

// Describes the possible transitions in a [class@Squeezer] widget.
SqueezerTransitionType :: enum c.int {
	// No transition
	NONE      = 0,
	// A cross-fade
	CROSSFADE = 1,
}

// [class@Toast] behavior when another toast is already displayed.
ToastPriority :: enum c.int {
	// the toast will be queued if another toast is
	//   already displayed.
	NORMAL = 0,
	// the toast will be displayed immediately, pushing
	//   the previous toast into the queue instead.
	HIGH   = 1,
}

// Describes the possible top or bottom bar styles in an [class@ToolbarView]
// widget.
//
// [enum@Adw.ToolbarStyle.flat] is suitable for simple content, such as
// [class@StatusPage] or [class@PreferencesPage], where the background at the
// top and bottom parts of the page is uniform. Additionally, windows with
// sidebars should always use this style.
//
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-flat-1-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-flat-1.png" alt="toolbar-view-flat-1">
// </picture>
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-flat-2-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-flat-2.png" alt="toolbar-view-flat-2">
// </picture>
//
// [enum@Adw.ToolbarStyle.raised] style is suitable for content such as
// [utility panes](https://developer.gnome.org/hig/patterns/containers/utility-panes.html),
// where some elements are directly adjacent to the top/bottom bars, or
// [class@TabView], where each page can have a different background.
//
// [enum@Adw.ToolbarStyle.raised-border] style is similar to
// [enum@Adw.ToolbarStyle.raised], but with the shadow replaced with a more
// subtle border. It's intended to be used in applications like image viewers,
// where a shadow over the content might be undesired.
//
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-raised-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-raised.png" alt="toolbar-view-raised">
// </picture>
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-raised-border-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-raised-border.png" alt="toolbar-view-raised-border">
// </picture>
//
// See [property@ToolbarView:top-bar-style] and
// [property@ToolbarView:bottom-bar-style].
//
// New values may be added to this enumeration over time.
ToolbarStyle :: enum c.int {
	// No background, shadow only for scrolled content
	FLAT          = 0,
	// Opaque background with a persistent shadow
	RAISED        = 1,
	// Opaque background with a persistent border
	RAISED_BORDER = 2,
}

// Describes the adaptive modes of [class@ViewSwitcher].
ViewSwitcherPolicy :: enum c.int {
	// Force the narrow mode
	NARROW = 0,
	// Force the wide mode
	WIDE   = 1,
}

// Describes line wrapping behavior in a [class@WrapLayout] or [class@WrapBox].
//
// See [property@WrapLayout:wrap-policy] and [property@WrapBox:wrap-policy].
WrapPolicy :: enum c.int {
	// Fit as many children into each line as possible, shrinking
	//     them down to their minimum size before wrapping to the next line.
	MINIMUM = 0,
	// Wrap to the next line as soon as the previous line cannot
	//     fit any more children without shrinking them past their natural size.
	NATURAL = 1,
}

// Describes available shortcuts in an [class@TabView].
//
// Shortcuts can be set with [property@TabView:shortcuts], or added/removed
// individually with [method@TabView.add_shortcuts] and
// [method@TabView.remove_shortcuts].
//
// New values may be added to this enumeration over time.
TabViewShortcuts_Flag :: enum c.int {
	// <kbd>Ctrl</kbd>+<kbd>Tab</kbd> - switch to the next page
	CONTROL_TAB             = 0,
	// <kbd>Shift</kbd>+<kbd>Ctrl</kbd>+<kbd>Tab</kbd> - switch to the previous
	//   page
	CONTROL_SHIFT_TAB       = 1,
	// <kbd>Ctrl</kbd>+<kbd>Page Up</kbd> - switch to the previous page
	CONTROL_PAGE_UP         = 2,
	// <kbd>Ctrl</kbd>+<kbd>Page Down</kbd> - switch to the next page
	CONTROL_PAGE_DOWN       = 3,
	// <kbd>Ctrl</kbd>+<kbd>Home</kbd> - switch to the first page
	CONTROL_HOME            = 4,
	// <kbd>Ctrl</kbd>+<kbd>End</kbd> - switch to the last page
	CONTROL_END             = 5,
	// <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Page Up</kbd> - move the selected
	//   page backward
	CONTROL_SHIFT_PAGE_UP   = 6,
	// <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Page Down</kbd> - move the selected
	//   page forward
	CONTROL_SHIFT_PAGE_DOWN = 7,
	// <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Home</kbd> - move the selected page
	//   at the start
	CONTROL_SHIFT_HOME      = 8,
	// <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>End</kbd> - move the current page at
	//   the end
	CONTROL_SHIFT_END       = 9,
	// <kbd>Alt</kbd>+<kbd>1</kbd>⋯<kbd>9</kbd> - switch to pages 1-9
	ALT_DIGITS              = 10,
	// <kbd>Alt</kbd>+<kbd>0</kbd> - switch to page 10
	ALT_ZERO                = 11,
}
TabViewShortcuts :: bit_set[TabViewShortcuts_Flag;c.uint]
TabViewShortcuts_NONE :: TabViewShortcuts{}
TabViewShortcuts_ALL_SHORTCUTS :: TabViewShortcuts {
	.CONTROL_TAB,
	.CONTROL_SHIFT_TAB,
	.CONTROL_PAGE_UP,
	.CONTROL_PAGE_DOWN,
	.CONTROL_HOME,
	.CONTROL_END,
	.CONTROL_SHIFT_PAGE_UP,
	.CONTROL_SHIFT_PAGE_DOWN,
	.CONTROL_SHIFT_HOME,
	.CONTROL_SHIFT_END,
	.ALT_DIGITS,
	.ALT_ZERO,
}

// Prototype for animation targets based on user callbacks.
AnimationTargetFunc :: #type proc "c" (value: c.double, user_data: rawptr)

// Prototype for mapping properties to CSS classes for a [class@CssClassBinding].
CssClassBindingMapToClassFunc :: #type proc "c" (
	self: ^CssClassBinding,
	property_value: ^gobject.Value,
	user_data: rawptr,
) -> b32

// Prototype for mapping CSS classes to properties for a [class@CssClassBinding].
CssClassBindingMapToPropertyFunc :: #type proc "c" (
	self: ^CssClassBinding,
	class_applied: b32,
	property_value: ^gobject.Value,
	user_data: rawptr,
)

// Called for sidebars that are bound to a [iface@Gio.ListModel] with
// [method@SidebarSection.bind_model] for each
// item that gets added to the model.
SidebarSectionCreateItemFunc :: #type proc "c" (
	item: ^gobject.Object,
	user_data: rawptr,
) -> ^SidebarItem

AboutDialogClass :: struct {
	parent_class: DialogClass,
}

AboutWindowClass :: struct {
	parent_class: WindowClass,
}

ActionRowClass :: struct {
	// The parent class
	parent_class: PreferencesRowClass,
	// Activates the row to trigger its main action.
	activate:     #type proc "c" (self: ^ActionRow),
	padding:      [4]rawptr,
}

AlertDialogClass :: struct {
	parent_class: DialogClass,
	response:     #type proc "c" (self: ^AlertDialog, response: cstring),
	padding:      [4]rawptr,
}

AnimationClass :: struct {}

AnimationTargetClass :: struct {}

ApplicationClass :: struct {
	// The parent class
	parent_class: gtk.ApplicationClass,
	padding:      [4]rawptr,
}

ApplicationWindowClass :: struct {
	parent_class: gtk.ApplicationWindowClass,
	padding:      [4]rawptr,
}

AvatarClass :: struct {
	parent_class: gtk.WidgetClass,
}

BannerClass :: struct {
	parent_class: gtk.WidgetClass,
}

BinClass :: struct {
	parent_class: gtk.WidgetClass,
}

BottomSheetClass :: struct {
	parent_class: gtk.WidgetClass,
}

BreakpointBinClass :: struct {
	parent_class: gtk.WidgetClass,
	padding:      [4]rawptr,
}

BreakpointClass :: struct {
	parent_class: gobject.ObjectClass,
}

// Describes condition for an [class@Breakpoint].
BreakpointCondition :: struct {}

ButtonContentClass :: struct {
	parent_class: gtk.WidgetClass,
}

ButtonRowClass :: struct {
	parent_class: PreferencesRowClass,
}

CallbackAnimationTargetClass :: struct {}

CarouselClass :: struct {
	parent_class: gtk.WidgetClass,
}

CarouselIndicatorDotsClass :: struct {
	parent_class: gtk.WidgetClass,
}

CarouselIndicatorLinesClass :: struct {
	parent_class: gtk.WidgetClass,
}

ClampClass :: struct {
	parent_class: gtk.WidgetClass,
}

ClampLayoutClass :: struct {
	parent_class: gtk.LayoutManagerClass,
}

ClampScrollableClass :: struct {
	parent_class: gtk.WidgetClass,
}

ComboRowClass :: struct {
	// The parent class
	parent_class: ActionRowClass,
	padding:      [4]rawptr,
}

CssClassBindingClass :: struct {
	parent_class: gobject.ObjectClass,
}

DialogClass :: struct {
	parent_class:  gtk.WidgetClass,
	close_attempt: #type proc "c" (dialog: ^Dialog),
	closed:        #type proc "c" (dialog: ^Dialog),
	padding:       [4]rawptr,
}

EntryRowClass :: struct {
	// The parent class
	parent_class: PreferencesRowClass,
}

EnumListItemClass :: struct {
	parent_class: gobject.ObjectClass,
}

EnumListModelClass :: struct {
	parent_class: gobject.ObjectClass,
}

ExpanderRowClass :: struct {
	// The parent class
	parent_class: PreferencesRowClass,
	padding:      [4]rawptr,
}

FlapClass :: struct {
	parent_class: gtk.WidgetClass,
}

HeaderBarClass :: struct {
	parent_class: gtk.WidgetClass,
}

InlineViewSwitcherClass :: struct {
	parent_class: gtk.WidgetClass,
}

LayoutClass :: struct {
	parent_class: gobject.ObjectClass,
}

LayoutSlotClass :: struct {
	parent_class: gtk.WidgetClass,
}

LeafletClass :: struct {
	parent_class: gtk.WidgetClass,
}

LeafletPageClass :: struct {
	parent_class: gobject.ObjectClass,
}

MessageDialogClass :: struct {
	parent_class: gtk.WindowClass,
	response:     #type proc "c" (self: ^MessageDialog, response: cstring),
	padding:      [4]rawptr,
}

MultiLayoutViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

NavigationPageClass :: struct {
	parent_class: gtk.WidgetClass,
	showing:      #type proc "c" (self: ^NavigationPage),
	shown:        #type proc "c" (self: ^NavigationPage),
	hiding:       #type proc "c" (self: ^NavigationPage),
	hidden:       #type proc "c" (self: ^NavigationPage),
	padding:      [8]rawptr,
}

NavigationSplitViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

NavigationViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

NoneAnimationTargetClass :: struct {}

OverlaySplitViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

PasswordEntryRowClass :: struct {
	parent_class: EntryRowClass,
}

PreferencesDialogClass :: struct {
	// The parent class
	parent_class: DialogClass,
	padding:      [4]rawptr,
}

PreferencesGroupClass :: struct {
	// The parent class
	parent_class: gtk.WidgetClass,
	padding:      [4]rawptr,
}

PreferencesPageClass :: struct {
	// The parent class
	parent_class: gtk.WidgetClass,
	padding:      [4]rawptr,
}

PreferencesRowClass :: struct {
	// The parent class
	parent_class: gtk.ListBoxRowClass,
	padding:      [4]rawptr,
}

PreferencesWindowClass :: struct {
	// The parent class
	parent_class: WindowClass,
	padding:      [4]rawptr,
}

PropertyAnimationTargetClass :: struct {}

ShortcutLabelClass :: struct {
	parent_class: gtk.WidgetClass,
}

ShortcutsDialogClass :: struct {
	parent_class: DialogClass,
}

ShortcutsItemClass :: struct {
	parent_class: gobject.ObjectClass,
}

ShortcutsSectionClass :: struct {
	parent_class: gobject.ObjectClass,
}

SidebarClass :: struct {
	parent_class: gtk.WidgetClass,
}

SidebarItemClass :: struct {
	// The parent class
	parent_class: gobject.ObjectClass,
	padding:      [4]rawptr,
}

SidebarSectionClass :: struct {
	parent_class: gobject.ObjectClass,
}

SpinRowClass :: struct {
	parent_class: ActionRowClass,
}

SpinnerClass :: struct {
	parent_class: gtk.WidgetClass,
}

SpinnerPaintableClass :: struct {
	parent_class: gobject.ObjectClass,
}

SplitButtonClass :: struct {
	parent_class: gtk.WidgetClass,
}

SpringAnimationClass :: struct {}

// Physical parameters of a spring for [class@SpringAnimation].
//
// Any spring can be described by three parameters: mass, stiffness and damping.
//
// An undamped spring will produce an oscillatory motion which will go on
// forever.
//
// The frequency and amplitude of the oscillations will be determined by the
// stiffness (how "strong" the spring is) and its mass (how much "inertia" it
// has).
//
// If damping is larger than 0, the amplitude of that oscillating motion will
// exponientally decrease over time. If that damping is strong enough that the
// spring can't complete a full oscillation, it's called an overdamped spring.
//
// If we the spring can oscillate, it's called an underdamped spring.
//
// The value between these two behaviors is called critical damping; a
// critically damped spring will comes to rest in the minimum possible time
// without producing oscillations.
//
// The damping can be replaced by damping ratio, which produces the following
// springs:
//
// * 0: an undamped spring.
// * Between 0 and 1: an underdamped spring.
// * 1: a critically damped spring.
// * Larger than 1: an overdamped spring.
//
// As such
SpringParams :: struct {}

SqueezerClass :: struct {
	parent_class: gtk.WidgetClass,
}

SqueezerPageClass :: struct {
	parent_class: gobject.ObjectClass,
}

StatusPageClass :: struct {
	parent_class: gtk.WidgetClass,
}

StyleManagerClass :: struct {
	parent_class: gobject.ObjectClass,
}

SwipeTrackerClass :: struct {
	parent_class: gobject.ObjectClass,
}

// An interface for swipeable widgets.
SwipeableInterface :: struct {
	// The parent interface.
	parent:              gobject.TypeInterface,
	// Gets the swipe distance.
	get_distance:        #type proc "c" (self: ^Swipeable) -> c.double,
	// Gets the snap points.
	get_snap_points:     #type proc "c" (self: ^Swipeable, n_snap_points: ^c.int) -> [^]c.double,
	// Gets the current progress.
	get_progress:        #type proc "c" (self: ^Swipeable) -> c.double,
	// Gets the cancel progress.
	get_cancel_progress: #type proc "c" (self: ^Swipeable) -> c.double,
	// Gets the swipeable rectangle.
	get_swipe_area:      #type proc "c" (
		self: ^Swipeable,
		navigation_direction: NavigationDirection,
		is_drag: b32,
		rect: ^gdk.Rectangle,
	),
	padding:             [4]rawptr,
}

SwitchRowClass :: struct {
	parent_class: ActionRowClass,
}

TabBarClass :: struct {
	parent_class: gtk.WidgetClass,
}

TabButtonClass :: struct {
	parent_class: gtk.WidgetClass,
}

TabOverviewClass :: struct {
	parent_class: gtk.WidgetClass,
}

TabPageClass :: struct {
	parent_class: gobject.ObjectClass,
}

TabViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

TimedAnimationClass :: struct {}

ToastClass :: struct {
	parent_class: gobject.ObjectClass,
}

ToastOverlayClass :: struct {
	parent_class: gtk.WidgetClass,
}

ToggleClass :: struct {
	parent_class: gobject.ObjectClass,
}

ToggleGroupClass :: struct {
	parent_class: gtk.WidgetClass,
}

ToolbarViewClass :: struct {
	parent_class: gtk.WidgetClass,
}

ViewStackClass :: struct {
	parent_class: gtk.WidgetClass,
}

ViewStackPageClass :: struct {
	parent_class: gobject.ObjectClass,
}

ViewStackPagesClass :: struct {
	parent_class: gobject.ObjectClass,
}

ViewSwitcherBarClass :: struct {
	parent_class: gtk.WidgetClass,
}

ViewSwitcherClass :: struct {
	parent_class: gtk.WidgetClass,
}

ViewSwitcherSidebarClass :: struct {
	parent_class: gtk.WidgetClass,
}

ViewSwitcherTitleClass :: struct {
	parent_class: gtk.WidgetClass,
}

WindowClass :: struct {
	parent_class: gtk.WindowClass,
	padding:      [4]rawptr,
}

WindowTitleClass :: struct {
	parent_class: gtk.WidgetClass,
}

WrapBoxClass :: struct {
	parent_class: gtk.WidgetClass,
}

WrapLayoutClass :: struct {
	parent_class: gtk.LayoutManagerClass,
}

// A dialog showing information about the application.
//
// <picture>
//   <source srcset="about-dialog-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="about-dialog.png" alt="about-dialog">
// </picture>
//
// an about dialog is typically opened when the user activates the `About …`
// item in the application's primary menu. All parts of the dialog are optional.
//
// ## Main page
//
// `AdwAboutDialog` prominently displays the application's icon, name, developer
// name and version. They can be set with the [property@AboutDialog:application-icon],
// [property@AboutDialog:application-name],
// [property@AboutDialog:developer-name] and [property@AboutDialog:version]
// respectively.
//
// ## What's New
//
// `AdwAboutDialog` provides a way for applications to display their release
// notes, set with the [property@AboutDialog:release-notes] property.
//
// Release notes are formatted the same way as
// [AppStream descriptions](https://freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-description).
//
// The supported formatting options are:
//
// * Paragraph (`<p>`)
// * Ordered list (`<ol>`), with list items (`<li>`)
// * Unordered list (`<ul>`), with list items (`<li>`)
//
// Within paragraphs and list items, emphasis (`<em>`) and inline code
// (`<code>`) text styles are supported. The emphasis is rendered in italic,
// while inline code is shown in a monospaced font.
//
// Any text outside paragraphs or list items is ignored.
//
// Nested lists are not supported.
//
// Only one version can be shown at a time. By default, the displayed version
// number matches [property@AboutDialog:version]. Use
// [property@AboutDialog:release-notes-version] to override it.
//
// ## Details
//
// The Details page displays the application comments and links.
//
// The comments can be set with the [property@AboutDialog:comments] property.
// Unlike [property@Gtk.AboutDialog:comments], this string can be long and
// detailed. It can also contain links and Pango markup.
//
// To set the application website, use [property@AboutDialog:website].
// To add extra links below the website, use [method@AboutDialog.add_link].
//
// If the Details page doesn't have any other content besides website, the
// website will be displayed on the main page instead.
//
// ## Troubleshooting
//
// `AdwAboutDialog` displays the following two links on the main page:
//
// * Support Questions, set with the [property@AboutDialog:support-url] property,
// * Report an Issue, set with the [property@AboutDialog:issue-url] property.
//
// Additionally, applications can provide debugging information. It will be
// shown separately on the Troubleshooting page. Use the
// [property@AboutDialog:debug-info] property to specify it.
//
// It's intended to be attached to issue reports when reporting issues against
// the application. As such, it cannot contain markup or links.
//
// `AdwAboutDialog` provides a quick way to save debug information to a file.
// When saving, [property@AboutDialog:debug-info-filename] would be used as
// the suggested filename.
//
// ## Credits and Acknowledgements
//
// The Credits page has the following default sections:
//
// * Developers, set with the [property@AboutDialog:developers] property,
// * Designers, set with the [property@AboutDialog:designers] property,
// * Artists, set with the [property@AboutDialog:artists] property,
// * Documenters, set with the [property@AboutDialog:documenters] property,
// * Translators, set with the [property@AboutDialog:translator-credits] property.
//
// When setting translator credits, use the strings `"translator-credits"` or
// `"translator_credits"` and mark them as translatable.
//
// The default sections that don't contain any names won't be displayed.
//
// The Credits page can also contain an arbitrary number of extra sections below
// the default ones. Use [method@AboutDialog.add_credit_section] to add them.
//
// The Acknowledgements page can be used to acknowledge additional people and
// organizations for their non-development contributions. Use
// [method@AboutDialog.add_acknowledgement_section] to add sections to it. For
// example, it can be used to list backers in a crowdfunded project or to give
// special thanks.
//
// Each of the people or organizations can have an email address or a website
// specified. To add a email address, use a string like
// `Edgar Allan Poe <edgar@poe.com>`. To specify a website with a title, use a
// string like `The GNOME Project https://www.gnome.org`:
//
// <picture>
//   <source srcset="about-dialog-credits-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="about-dialog-credits.png" alt="about-dialog-credits">
// </picture>
//
// ## Legal
//
// The Legal page displays the copyright and licensing information for the
// application and other modules.
//
// The copyright string is set with the [property@AboutDialog:copyright]
// property and should be a short string of one or two lines, for example:
// `© 2022 Example`.
//
// Licensing information can be quickly set from a list of known licenses with
// the [property@AboutDialog:license-type] property. If the application's
// license is not in the list, [property@AboutDialog:license] can be used
// instead.
//
// To add information about other modules, such as application dependencies or
// data, use [method@AboutDialog.add_legal_section].
//
// ## Other applications
//
// `AdwAboutDialog` can show links to your other apps at the end of the main
// page. To add them, use [method@AboutDialog.add_other_app].
//
// By default the other apps section will have "Other Apps by
// [property@AboutDialog:developer-name]" as its title. Use
// [property@AboutDialog:other-apps-title] to override it.
//
// ## Constructing
//
// To make constructing an `AdwAboutDialog` as convenient as possible, you can
// use the function [func@show_about_dialog] which constructs and shows a
// dialog.
//
// ```c
// static void
// show_about (GtkApplication *app)
// {
//   const char *developers[] = {
//     "Angela Avery",
//     NULL
//   };
//
//   const char *designers[] = {
//     "GNOME Design Team",
//     NULL
//   };
//
//   adw_show_about_dialog (GTK_WIDGET (gtk_application_get_active_window (app)),
//                          "application-name", _("Example"),
//                          "application-icon", "org.example.App",
//                          "version", "1.2.3",
//                          "copyright", "© 2022 Angela Avery",
//                          "issue-url", "https://gitlab.gnome.org/example/example/-/issues/",
//                          "license-type", GTK_LICENSE_GPL_3_0,
//                          "developers", developers,
//                          "designers", designers,
//                          "translator-credits", _("translator-credits"),
//                          NULL);
// }
// ```
//
// ## CSS nodes
//
// `AdwAboutDialog` has a main CSS node with the name `dialog` and the
// style class `.about`.
// parent: Dialog
AboutDialog :: struct {
	using _: Dialog,
}

// A window showing information about the application.
//
// <picture>
//   <source srcset="about-window-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="about-window.png" alt="about-window">
// </picture>
//
// An about window is typically opened when the user activates the `About …`
// item in the application's primary menu. All parts of the window are optional.
//
// ## Main page
//
// `AdwAboutWindow` prominently displays the application's icon, name, developer
// name and version. They can be set with the [property@AboutWindow:application-icon],
// [property@AboutWindow:application-name],
// [property@AboutWindow:developer-name] and [property@AboutWindow:version]
// respectively.
//
// ## What's New
//
// `AdwAboutWindow` provides a way for applications to display their release
// notes, set with the [property@AboutWindow:release-notes] property.
//
// Release notes are formatted the same way as
// [AppStream descriptions](https://freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-description).
//
// The supported formatting options are:
//
// * Paragraph (`<p>`)
// * Ordered list (`<ol>`), with list items (`<li>`)
// * Unordered list (`<ul>`), with list items (`<li>`)
//
// Within paragraphs and list items, emphasis (`<em>`) and inline code
// (`<code>`) text styles are supported. The emphasis is rendered in italic,
// while inline code is shown in a monospaced font.
//
// Any text outside paragraphs or list items is ignored.
//
// Nested lists are not supported.
//
// Only one version can be shown at a time. By default, the displayed version
// number matches [property@AboutWindow:version]. Use
// [property@AboutWindow:release-notes-version] to override it.
//
// ## Details
//
// The Details page displays the application comments and links.
//
// The comments can be set with the [property@AboutWindow:comments] property.
// Unlike [property@Gtk.AboutDialog:comments], this string can be long and
// detailed. It can also contain links and Pango markup.
//
// To set the application website, use [property@AboutWindow:website].
// To add extra links below the website, use [method@AboutWindow.add_link].
//
// If the Details page doesn't have any other content besides website, the
// website will be displayed on the main page instead.
//
// ## Troubleshooting
//
// `AdwAboutWindow` displays the following two links on the main page:
//
// * Support Questions, set with the [property@AboutWindow:support-url] property,
// * Report an Issue, set with the [property@AboutWindow:issue-url] property.
//
// Additionally, applications can provide debugging information. It will be
// shown separately on the Troubleshooting page. Use the
// [property@AboutWindow:debug-info] property to specify it.
//
// It's intended to be attached to issue reports when reporting issues against
// the application. As such, it cannot contain markup or links.
//
// `AdwAboutWindow` provides a quick way to save debug information to a file.
// When saving, [property@AboutWindow:debug-info-filename] would be used as
// the suggested filename.
//
// ## Credits and Acknowledgements
//
// The Credits page has the following default sections:
//
// * Developers, set with the [property@AboutWindow:developers] property,
// * Designers, set with the [property@AboutWindow:designers] property,
// * Artists, set with the [property@AboutWindow:artists] property,
// * Documenters, set with the [property@AboutWindow:documenters] property,
// * Translators, set with the [property@AboutWindow:translator-credits] property.
//
// When setting translator credits, use the strings `"translator-credits"` or
// `"translator_credits"` and mark them as translatable.
//
// The default sections that don't contain any names won't be displayed.
//
// The Credits page can also contain an arbitrary number of extra sections below
// the default ones. Use [method@AboutWindow.add_credit_section] to add them.
//
// The Acknowledgements page can be used to acknowledge additional people and
// organizations for their non-development contributions. Use
// [method@AboutWindow.add_acknowledgement_section] to add sections to it. For
// example, it can be used to list backers in a crowdfunded project or to give
// special thanks.
//
// Each of the people or organizations can have an email address or a website
// specified. To add a email address, use a string like
// `Edgar Allan Poe <edgar@poe.com>`. To specify a website with a title, use a
// string like `The GNOME Project https://www.gnome.org`:
//
// <picture>
//   <source srcset="about-window-credits-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="about-window-credits.png" alt="about-window-credits">
// </picture>
//
// ## Legal
//
// The Legal page displays the copyright and licensing information for the
// application and other modules.
//
// The copyright string is set with the [property@AboutWindow:copyright]
// property and should be a short string of one or two lines, for example:
// `© 2022 Example`.
//
// Licensing information can be quickly set from a list of known licenses with
// the [property@AboutWindow:license-type] property. If the application's
// license is not in the list, [property@AboutWindow:license] can be used
// instead.
//
// To add information about other modules, such as application dependencies or
// data, use [method@AboutWindow.add_legal_section].
//
// ## Constructing
//
// To make constructing an `AdwAboutWindow` as convenient as possible, you can
// use the function [func@show_about_window] which constructs and shows a
// window.
//
// ```c
// static void
// show_about (GtkApplication *app)
// {
//   const char *developers[] = {
//     "Angela Avery",
//     NULL
//   };
//
//   const char *designers[] = {
//     "GNOME Design Team",
//     NULL
//   };
//
//   adw_show_about_window (gtk_application_get_active_window (app),
//                          "application-name", _("Example"),
//                          "application-icon", "org.example.App",
//                          "version", "1.2.3",
//                          "copyright", "© 2022 Angela Avery",
//                          "issue-url", "https://gitlab.gnome.org/example/example/-/issues/",
//                          "license-type", GTK_LICENSE_GPL_3_0,
//                          "developers", developers,
//                          "designers", designers,
//                          "translator-credits", _("translator-credits"),
//                          NULL);
// }
// ```
//
// ## CSS nodes
//
// `AdwAboutWindow` has a main CSS node with the name `window` and the
// style class `.about`.
// parent: Window
AboutWindow :: struct {
	using _: Window,
}

// A [class@Gtk.ListBoxRow] used to present actions.
//
// <picture>
//   <source srcset="action-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="action-row.png" alt="action-row">
// </picture>
//
// The `AdwActionRow` widget can have a title, a subtitle and an icon. The row
// can receive additional widgets at its end, or prefix widgets at its start.
//
// It is convenient to present a preference and its related actions.
//
// `AdwActionRow` is unactivatable by default, giving it an activatable widget
// will automatically make it activatable, but unsetting it won't change the
// row's activatability.
//
// ## AdwActionRow as GtkBuildable
//
// The `AdwActionRow` implementation of the [iface@Gtk.Buildable] interface
// supports adding a child at its end by specifying “suffix” or omitting the
// “type” attribute of a <child> element.
//
// It also supports adding a child as a prefix widget by specifying “prefix” as
// the “type” attribute of a <child> element.
//
// ## CSS nodes
//
// `AdwActionRow` has a main CSS node with name `row`.
//
// It contains the subnode `box.header` for its main horizontal box, and
// `box.title` for the vertical box containing the title and subtitle labels.
//
// It contains subnodes `label.title` and `label.subtitle` representing
// respectively the title label and subtitle label.
//
// ## Style classes
//
// `AdwActionRow` can use the [`.property`](style-classes.html#property-rows)
// style class to emphasize the row subtitle instead of the row title, which is
// useful for displaying read-only properties.
//
// <picture>
//   <source srcset="property-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="property-row.png" alt="property-row">
// </picture>
//
// When used together with the `.monospace` style class, only the subtitle
// becomes monospace, not the title or any extra widgets.
// parent: PreferencesRow
ActionRow :: struct {
	using _: PreferencesRow,
}

// A dialog presenting a message or a question.
//
// <picture>
//   <source srcset="alert-dialog-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="alert-dialog.png" alt="alert-dialog">
// </picture>
//
// Alert dialogs have a heading, a body, an optional child widget, and one or
// multiple responses, each presented as a button.
//
// Each response has a unique string ID, and a button label. Additionally, each
// response can be enabled or disabled, and can have a suggested or destructive
// appearance.
//
// When one of the responses is activated, or the dialog is closed, the
// [signal@AlertDialog::response] signal will be emitted. This signal is
// detailed, and the detail, as well as the `response` parameter will be set to
// the ID of the activated response, or to the value of the
// [property@AlertDialog:close-response] property if the dialog had been closed
// without activating any of the responses.
//
// Response buttons can be presented horizontally or vertically depending on
// available space.
//
// When a response is activated, `AdwAlertDialog` is closed automatically.
//
// An example of using an alert dialog:
//
// ```c
// AdwDialog *dialog;
//
// dialog = adw_alert_dialog_new (_("Replace File?"), NULL);
//
// adw_alert_dialog_format_body (ADW_ALERT_DIALOG (dialog),
//                               _("A file named “%s” already exists. Do you want to replace it?"),
//                               filename);
//
// adw_alert_dialog_add_responses (ADW_ALERT_DIALOG (dialog),
//                                 "cancel",  _("_Cancel"),
//                                 "replace", _("_Replace"),
//                                 NULL);
//
// adw_alert_dialog_set_response_appearance (ADW_ALERT_DIALOG (dialog),
//                                           "replace",
//                                           ADW_RESPONSE_DESTRUCTIVE);
//
// adw_alert_dialog_set_default_response (ADW_ALERT_DIALOG (dialog), "cancel");
// adw_alert_dialog_set_close_response (ADW_ALERT_DIALOG (dialog), "cancel");
//
// g_signal_connect (dialog, "response", G_CALLBACK (response_cb), self);
//
// adw_dialog_present (dialog, parent);
// ```
//
// ## Async API
//
// `AdwAlertDialog` can also be used via the [method@AlertDialog.choose] method.
// This API follows the GIO async pattern, for example:
//
// ```c
// static void
// dialog_cb (AdwAlertDialog *dialog,
//            GAsyncResult   *result,
//            MyWindow       *self)
// {
//   const char *response = adw_alert_dialog_choose_finish (dialog, result);
//
//   // ...
// }
//
// static void
// show_dialog (MyWindow *self)
// {
//   AdwDialog *dialog;
//
//   dialog = adw_alert_dialog_new (_("Replace File?"), NULL);
//
//   adw_alert_dialog_format_body (ADW_ALERT_DIALOG (dialog),
//                                 _("A file named “%s” already exists. Do you want to replace it?"),
//                                 filename);
//
//   adw_alert_dialog_add_responses (ADW_ALERT_DIALOG (dialog),
//                                   "cancel",  _("_Cancel"),
//                                   "replace", _("_Replace"),
//                                   NULL);
//
//   adw_alert_dialog_set_response_appearance (ADW_ALERT_DIALOG (dialog),
//                                             "replace",
//                                             ADW_RESPONSE_DESTRUCTIVE);
//
//   adw_alert_dialog_set_default_response (ADW_ALERT_DIALOG (dialog), "cancel");
//   adw_alert_dialog_set_close_response (ADW_ALERT_DIALOG (dialog), "cancel");
//
//   adw_alert_dialog_choose (ADW_ALERT_DIALOG (dialog), GTK_WIDGET (self),
//                            NULL, (GAsyncReadyCallback) dialog_cb, self);
// }
// ```
//
// ## AdwAlertDialog as GtkBuildable
//
// `AdwAlertDialog` supports adding responses in UI definitions by via the
// `<responses>` element that may contain multiple `<response>` elements, each
// representing a response.
//
// Each of the `<response>` elements must have the `id` attribute specifying the
// response ID. The contents of the element are used as the response label.
//
// Response labels can be translated with the usual `translatable`, `context`
// and `comments` attributes.
//
// The `<response>` elements can also have `enabled` and/or `appearance`
// attributes. See [method@AlertDialog.set_response_enabled] and
// [method@AlertDialog.set_response_appearance] for details.
//
// Example of an `AdwAlertDialog` UI definition:
//
// ```xml
// <object class="AdwAlertDialog" id="dialog">
//   <property name="heading" translatable="yes">Save Changes?</property>
//   <property name="body" translatable="yes">Open documents contain unsaved changes. Changes which are not saved will be permanently lost.</property>
//   <property name="default-response">save</property>
//   <property name="close-response">cancel</property>
//   <signal name="response" handler="response_cb"/>
//   <responses>
//     <response id="cancel" translatable="yes">_Cancel</response>
//     <response id="discard" translatable="yes" appearance="destructive">_Discard</response>
//     <response id="save" translatable="yes" appearance="suggested" enabled="false">_Save</response>
//   </responses>
// </object>
// ```
// parent: Dialog
AlertDialog :: struct {
	using _: Dialog,
}

// A base class for animations.
//
// `AdwAnimation` represents an animation on a widget. It has a target that
// provides a value to animate, and a state indicating whether the
// animation hasn't been started yet, is playing, paused or finished.
//
// Currently there are two concrete animation types:
// [class@TimedAnimation] and [class@SpringAnimation].
//
// `AdwAnimation` will automatically skip the animation if
// [property@Animation:widget] is unmapped, or if
// [property@Gtk.Settings:gtk-enable-animations] is `FALSE`.
//
// The [signal@Animation::done] signal can be used to perform an action after
// the animation ends, for example hiding a widget after animating its
// [property@Gtk.Widget:opacity] to 0.
//
// `AdwAnimation` will be kept alive while the animation is playing. As such,
// it's safe to create an animation, start it and immediately unref it:
// A fire-and-forget animation:
//
// ```c
// static void
// animation_cb (double    value,
//               MyObject *self)
// {
//   // Do something with @value
// }
//
// static void
// my_object_animate (MyObject *self)
// {
//   AdwAnimationTarget *target =
//     adw_callback_animation_target_new ((AdwAnimationTargetFunc) animation_cb,
//                                        self, NULL);
//   g_autoptr (AdwAnimation) animation =
//     adw_timed_animation_new (widget, 0, 1, 250, target);
//
//   adw_animation_play (animation);
// }
// ```
//
// If there's a chance the previous animation for the same target hasn't yet
// finished, the previous animation should be stopped first, or the existing
// `AdwAnimation` object can be reused.
// parent: GObject.Object
Animation :: struct {
	using _: gobject.Object,
}

// Represents a value [class@Animation] can animate.
// parent: GObject.Object
AnimationTarget :: struct {
	using _: gobject.Object,
}

// A base class for Adwaita applications.
//
// `AdwApplication` handles library initialization by calling [func@init] in the
// default [signal@Gio.Application::startup] signal handler, in turn chaining up
// as required by [class@Gtk.Application]. Therefore, any subclass of
// `AdwApplication` should always chain up its `startup` handler before using
// any Adwaita or GTK API.
//
// ## Automatic Resources
//
// `AdwApplication` will automatically load certain resources located in the
// application's resource base path (see
// [method@Gio.Application.set_resource_base_path], if they're present.
//
// ### Shortcuts Dialog
//
// If there's a resource located at `shortcuts-dialog.ui` which defines an
// [class@ShortcutsDialog] with the ID `shortcuts_dialog`, `AdwApplication`
// will set up an `app.shortcuts` action that creates and presents this dialog,
// as well as a <kbd>Ctrl</kbd><kbd>?</kbd> accelerator for it.
//
// ### Stylesheet
//
// If there's a resource located at `style.css`, `AdwApplication` will load
// styles from it. This can be used to add custom styles to the application.
//
// #### Additional styles (deprecated)
//
// `AdwApplication` will also load the following stylesheets conditionally:
//
// - `style-dark.css` when [property@StyleManager:dark] is `TRUE`.
//
// - `style-hc.css` when the system high contrast preference is enabled.
//
// - `style-hc-dark.css` when the system high contrast preference is enabled and
//   [property@StyleManager:dark] is `TRUE`.
//
// :::warning
//     These resources are deprecated since 1.9.
//
//     Use `style.css` with the following media queries instead:
//
//     - `prefers-color-scheme: dark` for styles used only for dark appearance.
//     - `prefers-contrast: more` for styles used only when the system high
//       contrast preference is enabled.
// parent: Gtk.Application
Application :: struct {
	using _: gtk.Application,
}

// A freeform application window.
//
// <picture>
//   <source srcset="application-window-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="application-window.png" alt="application-window">
// </picture>
//
// `AdwApplicationWindow` is a [class@Gtk.ApplicationWindow] subclass providing
// the same features as [class@Window].
//
// See [class@Window] for details.
//
// Example of an `AdwApplicationWindow` UI definition:
//
// ```xml
// <object class="AdwApplicationWindow">
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar"/>
//       </child>
//       <property name="content">
//         <!-- put your content here -->
//       </property>
//     </object>
//   </property>
// </object>
// ```
//
// Using [property@Gtk.Application:menubar] is not supported and may result in
// visual glitches.
// parent: Gtk.ApplicationWindow
ApplicationWindow :: struct {
	using _: gtk.ApplicationWindow,
}

// A widget displaying an image, with a generated fallback.
//
// <picture>
//   <source srcset="avatar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="avatar.png" alt="avatar">
// </picture>
//
// `AdwAvatar` is a widget that shows a round avatar.
//
// `AdwAvatar` generates an avatar with the initials of  the
// [property@Avatar:text] on top of a colored background.
//
// The color is picked based on the hash of the [property@Avatar:text].
//
// If [property@Avatar:show-initials] is set to `FALSE`,
// [property@Avatar:icon-name] or `adw-avatar-default-symbolic` is shown instead
// of the initials.
//
// Use [property@Avatar:custom-image] to set a custom image.
//
// ## CSS nodes
//
// `AdwAvatar` has a single CSS node with name `avatar`.
//
// ## Accessibility
//
// `AdwAvatar` uses the [enum@Gtk.AccessibleRole.img] role.
// parent: Gtk.Widget
Avatar :: struct {
	using _: gtk.Widget,
}

// A bar with contextual information.
//
// <picture>
//   <source srcset="banner-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="banner.png" alt="banner">
// </picture>
//
// Banners are hidden by default, use [property@Banner:revealed] to show them.
//
// Banners have a title, set with [property@Banner:title]. Titles can be marked
// up with Pango markup, use [property@Banner:use-markup] to enable it.
//
// The title will be shown centered or left-aligned depending on available
// space.
//
// Banners can optionally have a button with text on it, set through
// [property@Banner:button-label]. The button can be used with a `GAction`,
// or with the [signal@Banner::button-clicked] signal. The button can have
// different styles, a gray style and a suggested style.
//
// <picture>
//   <source srcset="banner-suggested-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="banner-suggested.png" alt="banner with suggested button style">
// </picture>
//
// ## CSS nodes
//
// `AdwBanner` has a main CSS node with the name `banner`.
// parent: Gtk.Widget
Banner :: struct {
	using _: gtk.Widget,
}

// A widget with one child.
//
// <picture>
//   <source srcset="bin-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="bin.png" alt="bin">
// </picture>
//
// The `AdwBin` widget has only one child, set with the [property@Bin:child]
// property.
//
// It is useful for deriving subclasses, since it provides common code needed
// for handling a single child widget.
// parent: Gtk.Widget
Bin :: struct {
	using _: gtk.Widget,
}

// A bottom sheet with an optional bottom bar.
//
// <picture>
//   <source srcset="bottom-sheet-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="bottom-sheet.png" alt="bottom-sheet">
// </picture>
//
// `AdwBottomSheet` has three child widgets. [property@BottomSheet:content] is
// shown persistently. [property@BottomSheet:sheet] is displayed above it when
// it's open, and [property@BottomSheet:bottom-bar] is displayed when it's not.
//
// Bottom sheet and bottom bar are attached to the bottom edge of the widget.
// They take the full width by default, but can only take a portion of it if
// [property@BottomSheet:full-width] is set to `FALSE`. In this case,
// [property@BottomSheet:align] determines where along the bottom edge they are
// placed.
//
// Bottom bar can be hidden using the [property@BottomSheet:reveal-bottom-bar]
// property.
//
// `AdwBottomSheet` can be useful for applications such as music players, that
// want to have a persistent bottom bar that expands into a bottom sheet when
// clicked. It's meant for cases where a bottom sheet is tightly integrated into
// the UI. For more transient bottom sheets, see [class@Dialog].
//
// To open or close the bottom sheet, use the [property@BottomSheet:open]
// property.
//
// By default, the bottom sheet has an overlaid drag handle. It can be disabled
// by setting [property@BottomSheet:show-drag-handle] to `FALSE`. Note that the
// handle also controls whether the sheet can be dragged using a pointer.
//
// Bottom sheets are modal by default, meaning that the content is dimmed and
// cannot be accessed while the sheet is open. Set [property@BottomSheet:modal]
// to `FALSE` if this behavior is unwanted.
//
// To disable user interactions for opening or closing the bottom sheet (such as
// swipes or clicking the bottom bar or close button), set
// [property@BottomSheet:can-open] or [property@BottomSheet:can-close] to
// `FALSE`.
//
// In some cases, particularly when using a full-width bottom bar, it may be
// necessary to shift [property@BottomSheet:content] upwards. Use the
// [property@BottomSheet:bottom-bar-height] and
// [property@BottomSheet:sheet-height] for that.
//
// `AdwBottomSheet` is not adaptive, and for larger window sizes applications
// may want to replace it with another UI, such as a sidebar. This can be done
// using [class@MultiLayoutView].
//
// ## Sizing
//
// Unlike [class@Dialog] presented as a bottom sheet, `AdwBottomSheet` just
// follows the content's natural size, and it's up to the applications to make
// sure their content provides one. For example, when using
// [class@Gtk.ScrolledWindow], make sure to set
// [property@Gtk.ScrolledWindow:propagate-natural-height] to `TRUE`.
//
// ## Header Bar Integration
//
// When placed inside an `AdwBottomSheet`, [class@HeaderBar] will not show the
// title when [property@BottomSheet:show-drag-handle] is `TRUE`, regardless of
// [property@HeaderBar:show-title]. This only applies to the default title,
// titles set with [property@HeaderBar:title-widget] will still be shown.
//
// ## `AdwBottomSheet` as `GtkBuildable`:
//
// The `AdwBottomSheet` implementation of the [iface@Gtk.Buildable] interface
// supports setting the sheet widget by specifying “sheet” as the “type”
// attribute of a `<child>` element, and the bottom bar by specifying
// “bottom-bar”. Specifying “content” or omitting the child type results in
// setting the content child.
// parent: Gtk.Widget
BottomSheet :: struct {
	using _: gtk.Widget,
}

// Describes a breakpoint for [class@Window] or [class@Dialog].
//
// Breakpoints are used to create adaptive UI, allowing to change the layout
// depending on available size.
//
// Breakpoint is a size threshold, specified by its condition, as well as one or
// more setters.
//
// Each setter has a target object, a property and a value. When a breakpoint
// is applied, each setter sets the target property on their target object to
// the specified value, and reset it back to the original value when it's
// unapplied.
//
// For more complicated scenarios, [signal@Breakpoint::apply] and
// [signal@Breakpoint::unapply] can be used instead.
//
// Breakpoints can be used within [class@Window], [class@ApplicationWindow],
// [class@Dialog] or [class@BreakpointBin].
//
// ## `AdwBreakpoint` as `GtkBuildable`:
//
// `AdwBreakpoint` supports specifying its condition via the `<condition>`
// element. The contents of the element must be a string in a format accepted by
// [func@BreakpointCondition.parse].
//
// It also supports adding setters via the `<setter>` element. Each `<setter>`
// element must have the `object` attribute specifying the target object, and
// the `property` attribute specifying the property name. The contents of the
// element are used as the setter value.
//
// For `G_TYPE_OBJECT` and `G_TYPE_BOXED` derived properties, empty contents are
// treated as `NULL`.
//
// Setter values can be translated with the usual `translatable`, `context` and
// `comments` attributes.
//
// Example of an `AdwBreakpoint` UI definition:
//
// ```xml
// <object class="AdwBreakpoint">
//   <condition>max-width: 400px</condition>
//   <setter object="button" property="visible">True</setter>
//   <setter object="box" property="orientation">vertical</setter>
//   <setter object="page" property="title" translatable="yes">Example</setter>
// </object>
// ```
// parent: GObject.Object
Breakpoint :: struct {
	using _: gobject.Object,
}

// A widget that changes layout based on available size.
//
// <picture>
//   <source srcset="breakpoint-bin-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="breakpoint-bin.png" alt="breakpoint-bin">
// </picture>
//
// `AdwBreakpointBin` provides a way to use breakpoints without [class@Window],
// [class@ApplicationWindow] or [class@Dialog]. It can be useful for limiting
// breakpoints to a single page and similar purposes. Most applications
// shouldn't need it.
//
// `AdwBreakpointBin` is similar to [class@Bin]. It has one child, set via the
// [property@BreakpointBin:child] property.
//
// When `AdwBreakpointBin` is resized, its child widget can rearrange its layout
// at specific thresholds.
//
// The thresholds and layout changes are defined via [class@Breakpoint] objects.
// They can be added using [method@BreakpointBin.add_breakpoint].
//
// Each breakpoint has a condition, specifying the bin's size and/or aspect
// ratio, and setters that automatically set object properties when that
// happens. The [signal@Breakpoint::apply] and [signal@Breakpoint::unapply] can
// be used instead for more complex scenarios.
//
// Breakpoints are only allowed to modify widgets inside the `AdwBreakpointBin`,
// but not on the `AdwBreakpointBin` itself or any other widgets.
//
// If multiple breakpoints can be used for the current size, the last one is
// always picked. The current breakpoint can be tracked using the
// [property@BreakpointBin:current-breakpoint] property.
//
// If none of the breakpoints can be used, that property will be set to `NULL`,
// and the original property values will be used instead.
//
// ## Minimum Size
//
// Adding a breakpoint to `AdwBreakpointBin` will result in it having no minimum
// size. The [property@Gtk.Widget:width-request] and
// [property@Gtk.Widget:height-request] properties must always be set when using
// breakpoints, indicating the smallest size you want to support.
//
// The minimum size and breakpoint conditions must be carefully selected so that
// the child widget completely fits. If it doesn't, it will overflow and a
// warning message will be printed.
//
// When choosing minimum size, consider translations and text scale factor
// changes. Make sure to leave enough space for text labels, and enable
// ellipsizing or wrapping if they might not fit.
//
// For [class@Gtk.Label] this can be done via [property@Gtk.Label:ellipsize], or
// via [property@Gtk.Label:wrap] together with [property@Gtk.Label:wrap-mode].
//
// For buttons, use [property@Gtk.Button:can-shrink],
// [property@Gtk.MenuButton:can-shrink], [property@Adw.SplitButton:can-shrink],
// or [property@Adw.ButtonContent:can-shrink].
//
// ## Example
//
// ```c
// GtkWidget *bin, *child;
// AdwBreakpoint *breakpoint;
//
// bin = adw_breakpoint_bin_new ();
// gtk_widget_set_size_request (bin, 150, 150);
//
// child = gtk_label_new ("Wide");
// gtk_label_set_ellipsize (GTK_LABEL (label), PANGO_ELLIPSIZE_END);
// gtk_widget_add_css_class (child, "title-1");
// adw_breakpoint_bin_set_child (ADW_BREAKPOINT_BIN (bin), child);
//
// breakpoint = adw_breakpoint_new (adw_breakpoint_condition_parse ("max-width: 200px"));
// adw_breakpoint_add_setters (breakpoint,
//                             G_OBJECT (child), "label", "Narrow",
//                             NULL);
// adw_breakpoint_bin_add_breakpoint (ADW_BREAKPOINT_BIN (bin), breakpoint);
// ```
//
// The bin has a single label inside it, displaying "Wide". When the bin's width
// is smaller than or equal to 200px, it changes to "Narrow".
//
// ## `AdwBreakpointBin` as `GtkBuildable`
//
// `AdwBreakpointBin` allows adding `AdwBreakpoint` objects as children.
//
// Example of an `AdwBreakpointBin` UI definition:
//
// ```xml
// <object class="AdwBreakpointBin">
//   <property name="width-request">150</property>
//   <property name="height-request">150</property>
//   <property name="child">
//     <object class="GtkLabel" id="child">
//       <property name="label">Wide</property>
//       <property name="ellipsize">end</property>
//       <style>
//         <class name="title-1"/>
//       </style>
//     </object>
//   </property>
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 200px</condition>
//       <setter object="child" property="label">Narrow</setter>
//     </object>
//   </child>
// </object>
// ```
//
// See [class@Breakpoint] documentation for details.
// parent: Gtk.Widget
BreakpointBin :: struct {
	using _: gtk.Widget,
}

// A helper widget for creating buttons.
//
// <picture>
//   <source srcset="button-content-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="button-content.png" alt="button-content">
// </picture>
//
// `AdwButtonContent` is a box-like widget with an icon and a label.
//
// It's intended to be used as a direct child of [class@Gtk.Button],
// [class@Gtk.MenuButton] or [class@SplitButton], when they need to have both an
// icon and a label, as follows:
//
// ```xml
// <object class="GtkButton">
//   <property name="child">
//     <object class="AdwButtonContent">
//       <property name="icon-name">document-open-symbolic</property>
//       <property name="label" translatable="yes">_Open</property>
//       <property name="use-underline">True</property>
//     </object>
//   </property>
// </object>
// ```
//
// `AdwButtonContent` handles style classes and connecting the mnemonic to the
// button automatically.
//
// ## CSS nodes
//
// ```
// buttoncontent
// ╰── box
//     ├── image
//     ╰── label
// ```
//
// `AdwButtonContent`'s CSS node is called `buttoncontent`. It contains a `box`
// subnode that serves as a container for the  `image` and `label` nodes.
//
// When inside a `GtkButton` or `AdwSplitButton`, the button will receive the
// `.image-text-button` style class. When inside a `GtkMenuButton`, the
// internal `GtkButton` will receive it instead.
//
// ## Accessibility
//
// `AdwButtonContent` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
ButtonContent :: struct {
	using _: gtk.Widget,
}

// A [class@Gtk.ListBoxRow] that looks like a button.
//
// <picture>
//   <source srcset="button-rows-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="button-rows.png" alt="button-rows">
// </picture>
//
// The `AdwButtonRow` widget has a title and two icons: before and after the
// title.
//
// It is convenient for presenting actions like "Delete" at the end of a boxed
// list.
//
// `AdwButtonRow` is always activatable.
//
// ## CSS nodes
//
// `AdwButtonRow` has a main CSS node with name `row` and the style class
// `.button`.
//
// It contains the subnode `box` for its main horizontal box, which contains the
// nodes: `image.icon.start` for the start icon, `label.title` for the title,
// and `image.icon.end` for the end icon.
//
// ## Style classes
//
// The [`.suggested-action`](style-classes.html#suggested-action) style class
// makes `AdwButtonRow` use accent color for its background. It should be used
// very sparingly to denote important buttons.
//
// <picture>
//   <source srcset="button-row-suggested-action-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="button-row-suggested-action.png" alt="button-row-suggested-action">
// </picture>
//
// The [`.destructive-action`](style-classes.html#destructive-action) style
// makes the row use destructive colors. It can be used to draw attention to the
// potentially damaging consequences of using it. This style acts as a warning
// to the user.
//
// <picture>
//   <source srcset="button-row-destructive-action-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="button-row-destructive-action.png" alt="button-row-destructive-action">
// </picture>
// parent: PreferencesRow
ButtonRow :: struct {
	using _: PreferencesRow,
}

// An [class@AnimationTarget] that calls a given callback during the
// animation.
// parent: AnimationTarget
CallbackAnimationTarget :: struct {
	using _: AnimationTarget,
}

// A paginated scrolling widget.
//
// <picture>
//   <source srcset="carousel-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="carousel.png" alt="carousel">
// </picture>
//
// The `AdwCarousel` widget can be used to display a set of pages with
// swipe-based navigation between them.
//
// [class@CarouselIndicatorDots] and [class@CarouselIndicatorLines] can be used
// to provide page indicators for `AdwCarousel`.
//
// ## CSS nodes
//
// `AdwCarousel` has a single CSS node with name `carousel`.
// parent: Gtk.Widget
Carousel :: struct {
	using _: gtk.Widget,
}

// A dots indicator for [class@Carousel].
//
// <picture>
//   <source srcset="carousel-indicator-dots-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="carousel-indicator-dots.png" alt="carousel-indicator-dots">
// </picture>
//
// The `AdwCarouselIndicatorDots` widget shows a set of dots for each page of a
// given [class@Carousel]. The dot representing the carousel's active page is
// larger and more opaque than the others, the transition to the active and
// inactive state is gradual to match the carousel's position.
//
// See also [class@CarouselIndicatorLines].
//
// ## CSS nodes
//
// `AdwCarouselIndicatorDots` has a single CSS node with name
// `carouselindicatordots`.
// parent: Gtk.Widget
CarouselIndicatorDots :: struct {
	using _: gtk.Widget,
}

// A lines indicator for [class@Carousel].
//
// <picture>
//   <source srcset="carousel-indicator-lines-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="carousel-indicator-lines.png" alt="carousel-indicator-lines">
// </picture>
//
// The `AdwCarouselIndicatorLines` widget shows a set of lines for each page of
// a given [class@Carousel]. The carousel's active page is shown as another line
// that moves between them to match the carousel's position.
//
// See also [class@CarouselIndicatorDots].
//
// ## CSS nodes
//
// `AdwCarouselIndicatorLines` has a single CSS node with name
// `carouselindicatorlines`.
// parent: Gtk.Widget
CarouselIndicatorLines :: struct {
	using _: gtk.Widget,
}

// A widget constraining its child to a given size.
//
// <picture>
//   <source srcset="clamp-wide-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="clamp-wide.png" alt="clamp-wide">
// </picture>
// <picture>
//   <source srcset="clamp-narrow-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="clamp-narrow.png" alt="clamp-narrow">
// </picture>
//
// The `AdwClamp` widget constrains the size of the widget it contains to a
// given maximum size. It will constrain the width if it is horizontal, or the
// height if it is vertical. The expansion of the child from its minimum to its
// maximum size is eased out for a smooth transition.
//
// If the child requires more than the requested maximum size, it will be
// allocated the minimum size it can fit in instead.
//
// `AdwClamp` can scale with the text scale factor, use the
// [property@Clamp:unit] property to enable that behavior.
//
// See also: [class@ClampLayout], [class@ClampScrollable].
//
// ## CSS nodes
//
// `AdwClamp` has a single CSS node with name `clamp`.
// parent: Gtk.Widget
Clamp :: struct {
	using _: gtk.Widget,
}

// A layout manager constraining its children to a given size.
//
// <picture>
//   <source srcset="clamp-wide-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="clamp-wide.png" alt="clamp-wide">
// </picture>
// <picture>
//   <source srcset="clamp-narrow-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="clamp-narrow.png" alt="clamp-narrow">
// </picture>
//
// `AdwClampLayout` constraints the size of the widgets it contains to a given
// maximum size. It will constrain the width if it is horizontal, or the height
// if it is vertical. The expansion of the children from their minimum to their
// maximum size is eased out for a smooth transition.
//
// If a child requires more than the requested maximum size, it will be
// allocated the minimum size it can fit in instead.
//
// `AdwClampLayout` can scale with the text scale factor, use the
// [property@ClampLayout:unit] property to enable that behavior.
//
// See also: [class@Clamp], [class@ClampScrollable].
// parent: Gtk.LayoutManager
ClampLayout :: struct {
	using _: gtk.LayoutManager,
}

// A scrollable [class@Clamp].
//
// `AdwClampScrollable` is a variant of [class@Clamp] that implements the
// [iface@Gtk.Scrollable] interface.
//
// The primary use case for `AdwClampScrollable` is clamping
// [class@Gtk.ListView].
//
// See also: [class@ClampLayout].
// parent: Gtk.Widget
ClampScrollable :: struct {
	using _: gtk.Widget,
}

// A [class@Gtk.ListBoxRow] used to choose from a list of items.
//
// <picture>
//   <source srcset="combo-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="combo-row.png" alt="combo-row">
// </picture>
//
// The `AdwComboRow` widget allows the user to choose from a list of valid
// choices. The row displays the selected choice. When activated, the row
// displays a popover which allows the user to make a new choice.
//
// Example of an `AdwComboRow` UI definition:
// ```xml
// <object class="AdwComboRow">
//   <property name="title" translatable="yes">Combo Row</property>
//   <property name="model">
//     <object class="GtkStringList">
//       <items>
//         <item translatable="yes">Foo</item>
//         <item translatable="yes">Bar</item>
//         <item translatable="yes">Baz</item>
//       </items>
//     </object>
//   </property>
// </object>
// ```
//
// The [property@ComboRow:selected] and [property@ComboRow:selected-item]
// properties can be used to keep track of the selected item and react to their
// changes.
//
// `AdwComboRow` mirrors [class@Gtk.DropDown], see that widget for details.
//
// `AdwComboRow` is [property@Gtk.ListBoxRow:activatable] if a model is set.
//
// ## CSS nodes
//
// `AdwComboRow` has a main CSS node with name `row` and the `.combo` style
// class.
//
// Its popover has the node named `popover` with the `.menu` style class, it
// contains a [class@Gtk.ScrolledWindow], which in turn contains a
// [class@Gtk.ListView], both are accessible via their regular nodes.
//
// ## Accessibility
//
// `AdwComboRow` uses the [enum@Gtk.AccessibleRole.combo-box] role.
// parent: ActionRow
ComboRow :: struct {
	using _: ActionRow,
}

// A binding between a [class@GObject.Object] property and a CSS class on a
// [class@Gtk.Widget].
//
// To create a binding, use [func@Adw.bind_property_to_css_class].
//
// Whenever the source property changes, a CSS class is toggled on the target
// object; for instance, given the following binding:
//
// ```c
// adw_bind_property_to_css_class (source, "property",
//                                 target, "css-class",
//                                 G_BINDING_DEFAULT);
// ```
//
// when `property` is a boolean property, `css-class` will be set every time the
// value of `property` is changed to `TRUE`, and vice versa.
//
// Using [func@Adw.bind_property_to_css_class_full], it's possible to define a
// custom mapping between a property and the boolean enable state, that is,
// defining a mapping between any arbitrary property type and a boolean type.
// This allows for any property, not just boolean properties, to be bound to a
// CSS class; for instance, the following binding
//
// ```c
// adw_bind_property_to_css_class_full (source, "property",
//                                      target, "css-class",
//                                      G_BINDING_DEFAULT,
//                                      int_to_bool,
//                                      bool_to_int,
//                                      NULL, NULL);
// ```
//
// will map an integer-typed `property` to a boolean value, and use the value of
// that boolean to toggle the CSS class.
//
// It is possible to invert the type of a boolean without using a custom map
// function by using the [flags@GObject.BindingFlags.INVERT_BOOLEAN] flag.
//
// A binding will be removed, and any allocated resources freed, whenever either
// one of the source or target instances are finalized, or when the binding
// instances loses its last reference.
//
// Languages with garbage collection, or developers wanting to fully control the
// lifecycle of a binding may use [method@CssClassBinding.unbind] to expliticly
// release a binding, instead of relying on the last reference on the binding,
// source, and target instances to drop.
// parent: GObject.Object
CssClassBinding :: struct {
	using _: gobject.Object,
}

// An adaptive dialog container.
//
// <picture>
//   <source srcset="dialog-floating-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="dialog-floating.png" alt="dialog-floating">
// </picture>
// <picture>
//   <source srcset="dialog-bottom-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="dialog-bottom.png" alt="dialog-bottom">
// </picture>
//
// `AdwDialog` is similar to a window, but is shown within another window. It
// can be used with [class@Window] and [class@ApplicationWindow], use
// [method@Dialog.present] to show it.
//
// `AdwDialog` is not resizable. Use the [property@Dialog:content-width] and
// [property@Dialog:content-height] properties to set its size, or set
// [property@Dialog:follows-content-size] to `TRUE` to make the dialog track the
// content's size as it changes. `AdwDialog` can never be larger than its parent
// window.
//
// `AdwDialog` can be presented as a centered floating window or a bottom sheet.
// By default it's automatic depending on the available size.
// [property@Dialog:presentation-mode] can be used to change that.
//
// `AdwDialog` can be closed via [method@Dialog.close].
//
// When presented as a bottom sheet, `AdwDialog` can also be closed via swiping
// it down.
//
// The [property@Dialog:can-close] can be used to prevent closing. In that case,
// [signal@Dialog::close-attempt] gets emitted instead.
//
// Use [method@Dialog.force_close] to close the dialog even when `can-close` is set to
// `FALSE`.
//
// `AdwDialog` is transient and doesn't integrate with the window below it, for
// example it's not possible to collapse it into a bottom bar. See
// [class@BottomSheet] for persistent and more tightly integrated bottom sheets.
//
// ## Header Bar Integration
//
// When placed inside an `AdwDialog`, [class@HeaderBar] will display the dialog
// title instead of window title. It will also adjust the decoration layout to
// ensure it always has a close button and nothing else. Set
// [property@HeaderBar:show-start-title-buttons] and
// [property@HeaderBar:show-end-title-buttons] to `FALSE` to remove it if it's
// unwanted.
//
// ## Breakpoints
//
// `AdwDialog` can be used with [class@Breakpoint] the same way as
// [class@BreakpointBin]. Refer to that widget's documentation for details.
//
// Like `AdwBreakpointBin`, if breakpoints are used, `AdwDialog` doesn't have a
// minimum size, and [property@Gtk.Widget:width-request] and
// [property@Gtk.Widget:height-request] properties must be set manually.
// parent: Gtk.Widget
Dialog :: struct {
	using _: gtk.Widget,
}

// A [class@Gtk.ListBoxRow] with an embedded text entry.
//
// <picture>
//   <source srcset="entry-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="entry-row.png" alt="entry-row">
// </picture>
//
// `AdwEntryRow` has a title that doubles as placeholder text. It shows an icon
// indicating that it's editable and can receive additional widgets before or
// after the editable part.
//
// If [property@EntryRow:show-apply-button] is set to `TRUE`, `AdwEntryRow` can
// show an apply button when editing its contents. This can be useful if
// changing its contents can result in an expensive operation, such as network
// activity.
//
// `AdwEntryRow` provides only minimal API and should be used with the
// [iface@Gtk.Editable] API.
//
// See also [class@PasswordEntryRow].
//
// ## AdwEntryRow as GtkBuildable
//
// The `AdwEntryRow` implementation of the [iface@Gtk.Buildable] interface
// supports adding a child at its end by specifying “suffix” or omitting the
// “type” attribute of a <child> element.
//
// It also supports adding a child as a prefix widget by specifying “prefix” as
// the “type” attribute of a <child> element.
//
// ## CSS nodes
//
// `AdwEntryRow` has a single CSS node with name `row` and the `.entry` style
// class.
// parent: PreferencesRow
EntryRow :: struct {
	using _: PreferencesRow,
}

// `AdwEnumListItem` is the type of items in a [class@EnumListModel].
// parent: GObject.Object
EnumListItem :: struct {
	using _: gobject.Object,
}

// A [iface@Gio.ListModel] representing values of a given enum.
//
// `AdwEnumListModel` contains objects of type [class@EnumListItem].
// parent: GObject.Object
EnumListModel :: struct {
	using _: gobject.Object,
}

// A [class@Gtk.ListBoxRow] used to reveal widgets.
//
// <picture>
//   <source srcset="expander-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="expander-row.png" alt="expander-row">
// </picture>
//
// The `AdwExpanderRow` widget allows the user to reveal or hide widgets below
// it. It also allows the user to enable the expansion of the row, allowing to
// disable all that the row contains.
//
// ## AdwExpanderRow as GtkBuildable
//
// The `AdwExpanderRow` implementation of the [iface@Gtk.Buildable] interface
// supports adding a child as an suffix widget by specifying “suffix” as the
// “type” attribute of a <child> element.
//
// It also supports adding it as a prefix widget by specifying “prefix” as the
// “type” attribute of a <child> element.
//
// ## CSS nodes
//
// `AdwExpanderRow` has a main CSS node with name `row` and the `.expander`
// style class. It has the `.empty` style class when it contains no children.
//
// It contains the subnodes `row.header` for its main embedded row,
// `list.nested` for the list it can expand, and `image.expander-row-arrow` for
// its arrow.
//
// ## Style classes
//
// `AdwExpanderRow` can use the [`.`](style-classes.html#property-rows)
// style class to emphasize the row subtitle instead of the row title, which is
// useful for displaying read-only properties.
//
// When used together with the `.monospace` style class, only the subtitle
// becomes monospace, not the title or any extra widgets.
// parent: PreferencesRow
ExpanderRow :: struct {
	using _: PreferencesRow,
}

// An adaptive container acting like a box or an overlay.
//
// <picture>
//   <source srcset="flap-wide-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="flap-wide.png" alt="flap-wide">
// </picture>
// <picture>
//   <source srcset="flap-narrow-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="flap-narrow.png" alt="flap-narrow">
// </picture>
//
// The `AdwFlap` widget can display its children like a [class@Gtk.Box] does or
// like a [class@Gtk.Overlay] does, according to the
// [property@Flap:fold-policy] value.
//
// `AdwFlap` has at most three children: [property@Flap:content],
// [property@Flap:flap] and [property@Flap:separator]. Content is the primary
// child, flap is displayed next to it when unfolded, or overlays it when
// folded. Flap can be shown or hidden by changing the
// [property@Flap:reveal-flap] value, as well as via swipe gestures if
// [property@Flap:swipe-to-open] and/or [property@Flap:swipe-to-close] are set
// to `TRUE`.
//
// Optionally, a separator can be provided, which would be displayed between
// the content and the flap when there's no shadow to separate them, depending
// on the transition type.
//
// [property@Flap:flap] is transparent by default; add the
// [`.background`](style-classes.html#background) style class to it if this is
// unwanted.
//
// If [property@Flap:modal] is set to `TRUE`, content becomes completely
// inaccessible when the flap is revealed while folded.
//
// The position of the flap and separator children relative to the content is
// determined by orientation, as well as the [property@Flap:flap-position]
// value.
//
// Folding the flap will automatically hide the flap widget, and unfolding it
// will automatically reveal it. If this behavior is not desired, the
// [property@Flap:locked] property can be used to override it.
//
// Common use cases include sidebars, header bars that need to be able to
// overlap the window content (for example, in fullscreen mode) and bottom
// sheets.
//
// ## AdwFlap as GtkBuildable
//
// The `AdwFlap` implementation of the [iface@Gtk.Buildable] interface supports
// setting the flap child by specifying “flap” as the “type” attribute of a
// `<child>` element, and separator by specifying “separator”. Specifying
// “content” child type or omitting it results in setting the content child.
//
// ## CSS nodes
//
// `AdwFlap` has a single CSS node with name `flap`. The node will get the style
// classes `.folded` when it is folded, and `.unfolded` when it's not.
// parent: Gtk.Widget
Flap :: struct {
	using _: gtk.Widget,
}

// A title bar widget.
//
// <picture>
//   <source srcset="header-bar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="header-bar.png" alt="header-bar">
// </picture>
//
// `AdwHeaderBar` is similar to [class@Gtk.HeaderBar], but provides additional
// features compared to it. Refer to `GtkHeaderBar` for details. It is typically
// used as a top bar within [class@ToolbarView].
//
// ## Dialog Integration
//
// When placed inside an [class@Dialog], `AdwHeaderBar` will display the dialog
// title instead of window title. It will also adjust the decoration layout to
// ensure it always has a close button and nothing else. Set
// [property@HeaderBar:show-start-title-buttons] and
// [property@HeaderBar:show-end-title-buttons] to `FALSE` to remove it if it's
// unwanted.
//
// ## Navigation View Integration
//
// When placed inside an [class@NavigationPage], `AdwHeaderBar` will display the
// page title instead of window title.
//
// When used together with [class@NavigationView] or [class@NavigationSplitView],
// it will also display a back button that can be used to go back to the previous
// page. The button also has a context menu, allowing to pop multiple pages at
// once, potentially across multiple navigation views.
//
// Set [property@HeaderBar:show-back-button] to `FALSE` to disable this behavior
// in rare scenarios where it's unwanted.
//
// ## Split View Integration
//
// When placed inside [class@NavigationSplitView] or [class@OverlaySplitView],
// `AdwHeaderBar` will automatically hide the title buttons other than at the
// edges of the window.
//
// ## Bottom Sheet Integration
//
// When played inside [class@BottomSheet], `AdwHeaderBar` will not show the title
// unless [property@BottomSheet:show-drag-handle] is set to `FALSE`, regardless
// of [property@HeaderBar:show-title]. This only applies to the default title,
// titles set with [property@HeaderBar:title-widget] will still be shown.
//
// ## Centering Policy
//
// [property@HeaderBar:centering-policy] allows to enforce strict centering of
// the title widget. This can be useful for entries inside [class@Clamp].
//
// ## Title Buttons
//
// Unlike `GtkHeaderBar`, `AdwHeaderBar` allows to toggle title button
// visibility for each side individually, using the
// [property@HeaderBar:show-start-title-buttons] and
// [property@HeaderBar:show-end-title-buttons] properties.
//
// ## CSS nodes
//
// ```
// headerbar
// ╰── windowhandle
//     ╰── box
//         ├── widget
//         │   ╰── box.start
//         │       ├── windowcontrols.start
//         │       ├── widget
//         │       │   ╰── [button.back]
//         │       ╰── [other children]
//         ├── widget
//         │   ╰── [Title Widget]
//         ╰── widget
//             ╰── box.end
//                 ├── [other children]
//                 ╰── windowcontrols.end
// ```
//
// `AdwHeaderBar`'s CSS node is called `headerbar`. It contains a `windowhandle`
// subnode, which contains a `box` subnode, which contains three `widget`
// subnodes at the start, center and end of the header bar. The start and end
// subnodes contain a `box` subnode with the `.start` and `.end` style classes
// respectively, and the center node contains a node that represents the title.
//
// Each of the boxes contains a `windowcontrols` subnode, see
// [class@Gtk.WindowControls] for details, as well as other children.
//
// When [property@HeaderBar:show-back-button] is `TRUE`, the start box also
// contains a node with the name `widget` that contains a node with the name
// `button` and `.back` style class.
//
// ## Accessibility
//
// `AdwHeaderBar` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
HeaderBar :: struct {
	using _: gtk.Widget,
}

// A view switcher that uses a toggle group.
//
// <picture>
//   <source srcset="inline-view-switcher-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="inline-view-switcher.png" alt="inline-view-switcher">
// </picture>
//
// A view switcher showing pages of an [class@ViewStack] within an
// [class@ToggleGroup], similar to [class@ViewSwitcher].
//
// The toggles can display either an icon, a label or both. Use the
// [property@InlineViewSwitcher:display-mode] to control this.
//
// <picture>
//   <source srcset="inline-view-switcher-display-modes-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="inline-view-switcher-display-modes.png" alt="inline-view-switcher-display-modes">
// </picture>
//
// ## CSS nodes
//
// `AdwInlineViewSwitcher` has a single CSS node with the name
// `inline-view-switcher`.
//
// ## Style classes
//
// Like `AdwToggleGroup`, it can accept the [`.flat`](style-classes.html#flat_1)
// and [`.round`](style-classes.html#round) style classes.
//
// <picture>
//   <source srcset="inline-view-switcher-style-classes-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="inline-view-switcher-style-classes.png" alt="inline-view-switcher-style-classes">
// </picture>
//
// ## Accessibility
//
// The internal toggle group uses the [enum@Gtk.AccessibleRole.tab-list] role.
// Its toggles use the [enum@Gtk.AccessibleRole.tab] role.
//
// See also: [class@ViewSwitcher], [class@ViewSwitcherBar],
// [class@ViewSwitcherSidebar].
// parent: Gtk.Widget
InlineViewSwitcher :: struct {
	using _: gtk.Widget,
}

// An individual layout in [class@MultiLayoutView].
// parent: GObject.Object
Layout :: struct {
	using _: gobject.Object,
}

// A child slot within [class@Layout].
//
// While it contains a layout child, the [property@Gtk.Widget:visible] property
// of the slot is updated to match that of the layout child.
//
// See [class@MultiLayoutView].
// parent: Gtk.Widget
LayoutSlot :: struct {
	using _: gtk.Widget,
}

// An adaptive container acting like a box or a stack.
//
// <picture>
//   <source srcset="leaflet-wide-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="leaflet-wide.png" alt="leaflet-wide">
// </picture>
// <picture>
//   <source srcset="leaflet-narrow-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="leaflet-narrow.png" alt="leaflet-narrow">
// </picture>
//
// The `AdwLeaflet` widget can display its children like a [class@Gtk.Box] does
// or like a [class@Gtk.Stack] does, adapting to size changes by switching
// between the two modes.
//
// When there is enough space the children are displayed side by side, otherwise
// only one is displayed and the leaflet is said to be “folded”.
// The threshold is dictated by the preferred minimum sizes of the children.
// When a leaflet is folded, the children can be navigated using swipe gestures.
//
// The “over” and “under” transition types stack the children one on top of the
// other, while the “slide” transition puts the children side by side. While
// navigating to a child on the side or below can be performed by swiping the
// current child away, navigating to an upper child requires dragging it from
// the edge where it resides. This doesn't affect non-dragging swipes.
//
// ## CSS nodes
//
// `AdwLeaflet` has a single CSS node with name `leaflet`. The node will get the
// style classes `.folded` when it is folded, `.unfolded` when it's not, or none
// if it hasn't computed its fold yet.
// parent: Gtk.Widget
Leaflet :: struct {
	using _: gtk.Widget,
}

// An auxiliary class used by [class@Leaflet].
// parent: GObject.Object
LeafletPage :: struct {
	using _: gobject.Object,
}

// A dialog presenting a message or a question.
//
// <picture>
//   <source srcset="message-dialog-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="message-dialog.png" alt="message-dialog">
// </picture>
//
// Message dialogs have a heading, a body, an optional child widget, and one or
// multiple responses, each presented as a button.
//
// Each response has a unique string ID, and a button label. Additionally, each
// response can be enabled or disabled, and can have a suggested or destructive
// appearance.
//
// When one of the responses is activated, or the dialog is closed, the
// [signal@MessageDialog::response] signal will be emitted. This signal is
// detailed, and the detail, as well as the `response` parameter will be set to
// the ID of the activated response, or to the value of the
// [property@MessageDialog:close-response] property if the dialog had been
// closed without activating any of the responses.
//
// Response buttons can be presented horizontally or vertically depending on
// available space.
//
// When a response is activated, `AdwMessageDialog` is closed automatically.
//
// An example of using a message dialog:
//
// ```c
// GtkWidget *dialog;
//
// dialog = adw_message_dialog_new (parent, _("Replace File?"), NULL);
//
// adw_message_dialog_format_body (ADW_MESSAGE_DIALOG (dialog),
//                                 _("A file named “%s” already exists. Do you want to replace it?"),
//                                 filename);
//
// adw_message_dialog_add_responses (ADW_MESSAGE_DIALOG (dialog),
//                                   "cancel",  _("_Cancel"),
//                                   "replace", _("_Replace"),
//                                   NULL);
//
// adw_message_dialog_set_response_appearance (ADW_MESSAGE_DIALOG (dialog), "replace", ADW_RESPONSE_DESTRUCTIVE);
//
// adw_message_dialog_set_default_response (ADW_MESSAGE_DIALOG (dialog), "cancel");
// adw_message_dialog_set_close_response (ADW_MESSAGE_DIALOG (dialog), "cancel");
//
// g_signal_connect (dialog, "response", G_CALLBACK (response_cb), self);
//
// gtk_window_present (GTK_WINDOW (dialog));
// ```
//
// ## Async API
//
// `AdwMessageDialog` can also be used via the [method@MessageDialog.choose]
// method. This API follows the GIO async pattern, for example:
//
// ```c
// static void
// dialog_cb (AdwMessageDialog *dialog,
//            GAsyncResult     *result,
//            MyWindow         *self)
// {
//   const char *response = adw_message_dialog_choose_finish (dialog, result);
//
//   // ...
// }
//
// static void
// show_dialog (MyWindow *self)
// {
//   GtkWidget *dialog;
//
//   dialog = adw_message_dialog_new (GTK_WINDOW (self), _("Replace File?"), NULL);
//
//   adw_message_dialog_format_body (ADW_MESSAGE_DIALOG (dialog),
//                                   _("A file named “%s” already exists. Do you want to replace it?"),
//                                   filename);
//
//   adw_message_dialog_add_responses (ADW_MESSAGE_DIALOG (dialog),
//                                     "cancel",  _("_Cancel"),
//                                     "replace", _("_Replace"),
//                                     NULL);
//
//   adw_message_dialog_set_response_appearance (ADW_MESSAGE_DIALOG (dialog), "replace", ADW_RESPONSE_DESTRUCTIVE);
//
//   adw_message_dialog_set_default_response (ADW_MESSAGE_DIALOG (dialog), "cancel");
//   adw_message_dialog_set_close_response (ADW_MESSAGE_DIALOG (dialog), "cancel");
//
//   adw_message_dialog_choose (ADW_MESSAGE_DIALOG (dialog), NULL, (GAsyncReadyCallback) dialog_cb, self);
// }
// ```
//
// ## AdwMessageDialog as GtkBuildable
//
// `AdwMessageDialog` supports adding responses in UI definitions by via the
// `<responses>` element that may contain multiple `<response>` elements, each
// representing a response.
//
// Each of the `<response>` elements must have the `id` attribute specifying the
// response ID. The contents of the element are used as the response label.
//
// Response labels can be translated with the usual `translatable`, `context`
// and `comments` attributes.
//
// The `<response>` elements can also have `enabled` and/or `appearance`
// attributes. See [method@MessageDialog.set_response_enabled] and
// [method@MessageDialog.set_response_appearance] for details.
//
// Example of an `AdwMessageDialog` UI definition:
//
// ```xml
// <object class="AdwMessageDialog" id="dialog">
//   <property name="heading" translatable="yes">Save Changes?</property>
//   <property name="body" translatable="yes">Open documents contain unsaved changes. Changes which are not saved will be permanently lost.</property>
//   <property name="default-response">save</property>
//   <property name="close-response">cancel</property>
//   <signal name="response" handler="response_cb"/>
//   <responses>
//     <response id="cancel" translatable="yes">_Cancel</response>
//     <response id="discard" translatable="yes" appearance="destructive">_Discard</response>
//     <response id="save" translatable="yes" appearance="suggested" enabled="false">_Save</response>
//   </responses>
// </object>
// ```
//
// ## Accessibility
//
// `AdwMessageDialog` uses the [enum@Gtk.AccessibleRole.dialog] role.
// parent: Gtk.Window
MessageDialog :: struct {
	using _: gtk.Window,
}

// A widget for switching between different layouts.
//
// `AdwMultiLayoutView` contains layouts and children. Each child has
// an ID, each layout has slots inside it, each slot also has an ID. When
// switching layouts, children are inserted into slots with matching IDs. The
// [property@Gtk.Widget:visible] property of each slot is updated to match
// that of the inserted child.
//
// This can be useful for rearranging children when it's difficult to do so
// otherwise, for example to move a child from a sidebar to a bottom bar.
//
// The currently used layout can be switched using the
// [property@MultiLayoutView:layout] or [property@MultiLayoutView:layout-name]
// properties. For example, it can be done via a [class@Adw.Breakpoint] setter
// to change layouts depending on the window size.
//
// ## AdwMultiLayoutView as GtkBuildable
//
// The `AdwMultiLayoutView` implementation of the [iface@Gtk.Buildable]
// interface supports adding layouts via `<child>` element with the `type`
// attribute omitted.
//
// It also supports setting children via `<child type="ID">`.
//
// Example of an `AdwMultiLayoutView` UI definition that can display a secondary
// child as either a sidebar or a bottom sheet.
//
// ```xml
// <object class="AdwMultiLayoutView">
//   <child>
//     <object class="AdwLayout">
//       <property name="name">sidebar</property>
//       <property name="content">
//         <object class="AdwOverlaySplitView">
//           <property name="sidebar">
//             <object class="AdwLayoutSlot">
//               <property name="id">secondary</property>
//             </object>
//           </property>
//           <property name="content">
//             <object class="AdwLayoutSlot">
//               <property name="id">primary</property>
//             </object>
//           </property>
//         </object>
//       </property>
//     </object>
//   </child>
//   <child>
//     <object class="AdwLayout">
//       <property name="name">bottom-sheet</property>
//       <property name="content">
//         <object class="AdwBottomSheet">
//           <property name="open">True</property>
//           <property name="content">
//             <object class="AdwLayoutSlot">
//               <property name="id">primary</property>
//             </object>
//           </property>
//           <property name="sheet">
//             <object class="AdwLayoutSlot">
//               <property name="id">secondary</property>
//             </object>
//           </property>
//         </object>
//       </property>
//     </object>
//   </child>
//   <child type="primary">
//     <!-- put your primary child here -->
//   </child>
//   <child type="secondary">
//     <!-- put your secondary child here -->
//   </child>
// </object>
// ```
//
// ## CSS nodes
//
// `AdwMultiLayoutView` has a single CSS node with name `multi-layout-view`.
// parent: Gtk.Widget
MultiLayoutView :: struct {
	using _: gtk.Widget,
}

// A page within [class@NavigationView] or [class@NavigationSplitView].
//
// Each page has a child widget, a title and optionally a tag.
//
// The [signal@NavigationPage::showing], [signal@NavigationPage::shown],
// [signal@NavigationPage::hiding] and [signal@NavigationPage::hidden] signals
// can be used to track the page's visibility within its `AdwNavigationView`.
//
// ## Header Bar Integration
//
// When placed inside `AdwNavigationPage`, [class@HeaderBar] will display the
// page title instead of window title.
//
// When used together with [class@NavigationView], it will also display a back
// button that can be used to go back to the previous page. Set
// [property@HeaderBar:show-back-button] to `FALSE` to disable that behavior if
// it's unwanted.
//
// ## CSS Nodes
//
// `AdwNavigationPage` has a single CSS node with name
// `navigation-view-page`.
//
// ## Accessibility
//
// `AdwNavigationPage` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
NavigationPage :: struct {
	using _: gtk.Widget,
}

// A widget presenting sidebar and content side by side or as a navigation view.
//
// <picture>
//   <source srcset="navigation-split-view-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="navigation-split-view.png" alt="navigation-split-view">
// </picture>
// <picture>
//   <source srcset="navigation-split-view-collapsed-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="navigation-split-view-collapsed.png" alt="navigation-split-view-collapsed">
// </picture>
//
// `AdwNavigationSplitView` has two [class@NavigationPage] children: sidebar and
// content, and displays them side by side.
//
// When [property@NavigationSplitView:collapsed] is set to `TRUE`, it instead
// puts both children inside an [class@NavigationView]. The
// [property@NavigationSplitView:show-content] controls which child is visible
// while collapsed.
//
// See also [class@OverlaySplitView].
//
// `AdwNavigationSplitView` is typically used together with an [class@Breakpoint]
// setting the `collapsed` property to `TRUE` on small widths, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <property name="default-width">800</property>
//   <property name="default-height">800</property>
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 400sp</condition>
//       <setter object="split_view" property="collapsed">True</setter>
//     </object>
//   </child>
//   <property name="content">
//     <object class="AdwNavigationSplitView" id="split_view">
//       <property name="sidebar">
//         <object class="AdwNavigationPage">
//           <property name="title" translatable="yes">Sidebar</property>
//           <property name="child">
//             <object class="AdwToolbarView">
//               <child type="top">
//                 <object class="AdwHeaderBar"/>
//               </child>
//               <property name="content">
//                 <!-- put your sidebar here, e.g.
//                      AdwSidebar or AdwViewSwitcherSidebar -->
//               </property>
//             <object>
//           </property>
//         </object>
//       </property>
//       <property name="content">
//         <object class="AdwNavigationPage">
//           <property name="title" translatable="yes">Content</property>
//           <property name="child">
//             <object class="AdwToolbarView">
//               <child type="top">
//                 <object class="AdwHeaderBar"/>
//               </child>
//               <property name="content">
//                 <!-- put your content here -->
//               </property>
//             <object>
//           </property>
//         </object>
//       </property>
//     </object>
//   </property>
// </object>
// ```
//
// ## Sizing
//
// When not collapsed, `AdwNavigationSplitView` changes the sidebar width
// depending on its own width.
//
// If possible, it tries to allocate a fraction of the total width, controlled
// with the [property@NavigationSplitView:sidebar-width-fraction] property.
//
// The sidebar also has minimum and maximum sizes, controlled with the
// [property@NavigationSplitView:min-sidebar-width] and
// [property@NavigationSplitView:max-sidebar-width] properties.
//
// The minimum and maximum sizes are using the length unit specified with the
// [property@NavigationSplitView:sidebar-width-unit].
//
// By default, sidebar is using 25% of the total width, with 180sp as the
// minimum size and 280sp as the maximum size.
//
// ## Header Bar Integration
//
// When used inside `AdwNavigationSplitView`, [class@HeaderBar] will
// automatically hide the window buttons in the middle.
//
// When collapsed, it also displays a back button for the content widget, as
// well as the page titles. See [class@NavigationView] documentation for details.
//
// ## Actions
//
// `AdwNavigationSplitView` defines the same actions as `AdwNavigationView`, but
// they can be used even when the split view is not collapsed:
//
// - `navigation.push` takes a string parameter specifying the tag of the page
// to push. If it matches the tag of the content widget, it sets
// [property@NavigationSplitView:show-content] to `TRUE`.
//
// - `navigation.pop` doesn't take any parameters and sets
// [property@NavigationSplitView:show-content] to `FALSE`.
//
// ## `AdwNavigationSplitView` as `GtkBuildable`
//
// The `AdwNavigationSplitView` implementation of the [iface@Gtk.Buildable]
// interface supports setting the sidebar widget by specifying “sidebar” as the
// “type” attribute of a `<child>` element, Specifying “content” child type or
// omitting it results in setting the content widget.
//
// ## CSS nodes
//
// `AdwNavigationSplitView` has a single CSS node with the name
// `navigation-split-view`.
//
// When collapsed, it contains a child node with the name `navigation-view`
// containing both children.
//
// ```
// navigation-split-view
// ╰── navigation-view
//     ├── [sidebar child]
//     ╰── [content child]
// ```
//
// When not collapsed, it contains two nodes with the name `widget`, one with
// the `.sidebar-pane` style class, the other one with `.content-view` style
// class, containing the sidebar and content children respectively.
//
// ```
// navigation-split-view
// ├── widget.sidebar-pane
// │   ╰── [sidebar child]
// ╰── widget.content-pane
//     ╰── [content child]
// ```
//
// ## Accessibility
//
// `AdwNavigationSplitView` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
NavigationSplitView :: struct {
	using _: gtk.Widget,
}

// A page-based navigation container.
//
// <picture>
//   <source srcset="navigation-view-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="navigation-view.png" alt="navigation-view">
// </picture>
//
// `AdwNavigationView` presents one child at a time, similar to
// [class@Gtk.Stack].
//
// `AdwNavigationView` can only contain [class@NavigationPage] children.
//
// It maintains a navigation stack that can be controlled with
// [method@NavigationView.push] and [method@NavigationView.pop]. The whole
// navigation stack can also be replaced using [method@NavigationView.replace].
//
// `AdwNavigationView` allows to manage pages statically or dynamically.
//
// Static pages can be added using the [method@NavigationView.add] method. The
// `AdwNavigationView` will keep a reference to these pages, but they aren't
// accessible to the user until [method@NavigationView.push] is called (except
// for the first page, which is pushed automatically). Use the
// [method@NavigationView.remove] method to remove them. This is useful for
// applications that have a small number of unique pages and just need
// navigation between them.
//
// Dynamic pages are automatically destroyed once they are popped off the
// navigation stack. To add a page like this, push it using the
// [method@NavigationView.push] method without calling
// [method@NavigationView.add] first.
//
// ## Tags
//
// Static pages, as well as any pages in the navigation stack, can be accessed
// by their [property@NavigationPage:tag]. For example,
// [method@NavigationView.push_by_tag] can be used to push a static page that's
// not in the navigation stack without having to keep a reference to it manually.
//
// ## Header Bar Integration
//
// When used inside `AdwNavigationView`, [class@HeaderBar] will automatically
// display a back button that can be used to go back to the previous page when
// possible. The button also has a context menu, allowing to pop multiple pages
// at once, potentially across multiple navigation views.
//
// Set [property@HeaderBar:show-back-button] to `FALSE` to disable this behavior
// in rare scenarios where it's unwanted.
//
// `AdwHeaderBar` will also display the title of the `AdwNavigationPage` it's
// placed into, so most applications shouldn't need to customize it at all.
//
// ## Shortcuts and Gestures
//
// `AdwNavigationView` supports the following shortcuts for going to the
// previous page:
//
// - <kbd>Escape</kbd> (unless [property@NavigationView:pop-on-escape] is set to
//   `FALSE`)
// - <kbd>Alt</kbd>+<kbd>←</kbd>
// - Back mouse button
//
// Additionally, it supports interactive gestures:
//
// - One-finger swipe towards the right on touchscreens
// - Scrolling towards the right on touchpads (usually two-finger swipe)
//
// These gestures have transitions enabled regardless of the
// [property@NavigationView:animate-transitions] value.
//
// Applications can also enable shortcuts for pushing another page onto the
// navigation stack via connecting to the [signal@NavigationView::get-next-page]
// signal, in that case the following shortcuts are supported:
//
// - <kbd>Alt</kbd>+<kbd>→</kbd>
// - Forward mouse button
// - Swipe/scrolling towards the left
//
// For right-to-left locales, the gestures and shortcuts are reversed.
//
// [property@NavigationPage:can-pop] can be used to disable them, along with the
// header bar back buttons.
//
// ## Actions
//
// `AdwNavigationView` defines actions for controlling the navigation stack.
// actions for controlling the navigation stack:
//
// - `navigation.push` takes a string parameter specifying the tag of the page to
// push, and is equivalent to calling [method@NavigationView.push_by_tag].
//
// - `navigation.pop` doesn't take any parameters and pops the current page from
// the navigation stack, equivalent to calling [method@NavigationView.pop].
//
// ## `AdwNavigationView` as `GtkBuildable`
//
// `AdwNavigationView` allows to add pages as children, equivalent to using the
// [method@NavigationView.add] method.
//
// Example of an `AdwNavigationView` UI definition:
//
// ```xml
// <object class="AdwNavigationView">
//   <child>
//     <object class="AdwNavigationPage">
//       <property name="title" translatable="yes">Page 1</property>
//       <property name="child">
//         <object class="AdwToolbarView">
//           <child type="top">
//             <object class="AdwHeaderBar"/>
//           </child>
//           <property name="content">
//             <object class="GtkButton">
//               <property name="label" translatable="yes">Open Page 2</property>
//               <property name="halign">center</property>
//               <property name="valign">center</property>
//               <property name="action-name">navigation.push</property>
//               <property name="action-target">'page-2'</property>
//               <style>
//                 <class name="pill"/>
//                </style>
//             </object>
//           </property>
//         </object>
//       </property>
//     </object>
//   </child>
//   <child>
//     <object class="AdwNavigationPage">
//       <property name="title" translatable="yes">Page 2</property>
//       <property name="tag">page-2</property>
//       <property name="child">
//         <object class="AdwToolbarView">
//           <child type="top">
//             <object class="AdwHeaderBar"/>
//           </child>
//           <property name="content">
//             <!-- put your content here -->
//           </property>
//         </object>
//       </property>
//     </object>
//   </child>
// </object>
// ```
//
// <picture>
//   <source srcset="navigation-view-example-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="navigation-view-example.png" alt="navigation-view-example">
// </picture>
//
// ## CSS nodes
//
// `AdwNavigationView` has a single CSS node with the name `navigation-view`.
//
// ## Accessibility
//
// `AdwNavigationView` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
NavigationView :: struct {
	using _: gtk.Widget,
}

// An [class@AnimationTarget] that doesn't do anything.
// parent: AnimationTarget
NoneAnimationTarget :: struct {
	using _: AnimationTarget,
}

// A widget presenting sidebar and content side by side or as an overlay.
//
// <picture>
//   <source srcset="overlay-split-view-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="overlay-split-view.png" alt="overlay-split-view">
// </picture>
// <picture>
//   <source srcset="overlay-split-view-collapsed-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="overlay-split-view-collapsed.png" alt="overlay-split-view-collapsed">
// </picture>
//
// `AdwOverlaySplitView` has two children: sidebar and content, and displays
// them side by side.
//
// When [property@OverlaySplitView:collapsed] is set to `TRUE`, the sidebar is
// instead shown as an overlay above the content widget.
//
// The sidebar can be hidden or shown using the
// [property@OverlaySplitView:show-sidebar] property.
//
// Sidebar can be displayed before or after the content, this can be controlled
// with the [property@OverlaySplitView:sidebar-position] property.
//
// Collapsing the split view automatically hides the sidebar widget, and
// uncollapsing it shows the sidebar. If this behavior is not desired, the
// [property@OverlaySplitView:pin-sidebar] property can be used to override it.
//
// `AdwOverlaySplitView` supports an edge swipe gesture for showing the sidebar,
// and a swipe from the sidebar for hiding it. Gestures are only supported on
// touchscreen, but not touchpad. Gestures can be controlled with the
// [property@OverlaySplitView:enable-show-gesture] and
// [property@OverlaySplitView:enable-hide-gesture] properties.
//
// See also [class@NavigationSplitView].
//
// `AdwOverlaySplitView` is typically used together with an [class@Breakpoint]
// setting the `collapsed` property to `TRUE` on small widths, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <property name="default-width">800</property>
//   <property name="default-height">800</property>
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 400sp</condition>
//       <setter object="split_view" property="collapsed">True</setter>
//     </object>
//   </child>
//   <property name="content">
//     <object class="AdwOverlaySplitView" id="split_view">
//       <property name="sidebar">
//         <!-- put your sidebar here -->
//       </property>
//       <property name="content">
//         <!-- put your content here -->
//       </property>
//     </object>
//   </property>
// </object>
// ```
//
// `AdwOverlaySplitView` is often used for implementing the
// [utility pane](https://developer.gnome.org/hig/patterns/containers/utility-panes.html)
// pattern.
//
// ## Sizing
//
// When not collapsed, `AdwOverlaySplitView` changes the sidebar width
// depending on its own width.
//
// If possible, it tries to allocate a fraction of the total width, controlled
// with the [property@OverlaySplitView:sidebar-width-fraction] property.
//
// The sidebar also has minimum and maximum sizes, controlled with the
// [property@OverlaySplitView:min-sidebar-width] and
// [property@OverlaySplitView:max-sidebar-width] properties.
//
// The minimum and maximum sizes are using the length unit specified with the
// [property@OverlaySplitView:sidebar-width-unit].
//
// By default, sidebar is using 25% of the total width, with 180sp as the
// minimum size and 280sp as the maximum size.
//
// When collapsed, the preferred width fraction is ignored and the sidebar uses
// [property@OverlaySplitView:max-sidebar-width] when possible.
//
// ## Header Bar Integration
//
// When used inside `AdwOverlaySplitView`, [class@HeaderBar] will automatically
// hide the window buttons in the middle.
//
// ## `AdwOverlaySplitView` as `GtkBuildable`
//
// The `AdwOverlaySplitView` implementation of the [iface@Gtk.Buildable]
// interface supports setting the sidebar widget by specifying “sidebar” as the
// “type” attribute of a `<child>` element, Specifying “content” child type or
// omitting it results in setting the content widget.
//
// ## CSS nodes
//
// `AdwOverlaySplitView` has a single CSS node with the name
// `overlay-split-view`.
//
// It contains two nodes with the name `widget`, containing the sidebar and
// content children.
//
// When not collapsed, they have the `.sidebar-view` and `.content-view` style
// classes respectively.
//
// ```
// overlay-split-view
// ├── widget.sidebar-pane
// │   ╰── [sidebar child]
// ╰── widget.content-pane
//     ╰── [content child]
// ```
//
// When collapsed, the one containing the sidebar child has the `.overlay-pane`
// style class and the other one has no style classes.
//
// ```
// overlay-split-view
// ├── widget.overlay-pane
// │   ╰── [sidebar child]
// ╰── widget
//     ╰── [content child]
// ```
//
// ## Accessibility
//
// `AdwOverlaySplitView` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
OverlaySplitView :: struct {
	using _: gtk.Widget,
}

// A [class@EntryRow] tailored for entering secrets.
//
// <picture>
//   <source srcset="password-entry-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="password-entry-row.png" alt="password-entry-row">
// </picture>
//
// It does not show its contents in clear text, does not allow to copy it to the
// clipboard, and shows a warning when Caps Lock is engaged. If the underlying
// platform allows it, `AdwPasswordEntryRow` will also place the text in a
// non-pageable memory area, to avoid it being written out to disk by the
// operating system.
//
// It offer a way to reveal the contents in clear text.
//
// ## CSS Nodes
//
// `AdwPasswordEntryRow` has a single CSS node with name `row` that carries
// `.entry` and `.password` style classes.
// parent: EntryRow
PasswordEntryRow :: struct {
	using _: EntryRow,
}

// A dialog showing application's preferences.
//
// <picture>
//   <source srcset="preferences-dialog-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="preferences-dialog.png" alt="preferences-dialog">
// </picture>
//
// The `AdwPreferencesDialog` widget presents an application's preferences
// gathered into pages and groups. The preferences are searchable by the user.
//
// ## Actions
//
// `AdwPrefencesDialog` defines the `navigation.pop` action, it doesn't take any
// parameters and pops the current subpage from the navigation stack, equivalent
// to calling [method@PreferencesDialog.pop_subpage].
//
// ## CSS nodes
//
// `AdwPreferencesDialog` has a main CSS node with the name `dialog` and the
// style class `.preferences`.
// parent: Dialog
PreferencesDialog :: struct {
	using _: Dialog,
}

// A group of preference rows.
//
// <picture>
//   <source srcset="preferences-group-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="preferences-group.png" alt="preferences-group">
// </picture>
//
// An `AdwPreferencesGroup` represents a group or tightly related preferences,
// which in turn are represented by [class@PreferencesRow].
//
// To summarize the role of the preferences it gathers, a group can have both a
// title and a description. The title will be used by [class@PreferencesDialog]
// to let the user look for a preference.
//
// The [property@PreferencesGroup:separate-rows] property can be used to
// separate the rows within the group, same as when using the
// [`.boxed-list-separate`](style-classes.html#boxed-lists-cards) style class
// instead of `.boxed-list`.
//
// ## AdwPreferencesGroup as GtkBuildable
//
// The `AdwPreferencesGroup` implementation of the [iface@Gtk.Buildable] interface
// supports adding [class@PreferencesRow]s to the list by omitting "type". If "type"
// is omitted and the widget isn't a [class@PreferencesRow] the child is added to
// a box below the list.
//
// When the "type" attribute of a child is `header-suffix`, the child
// is set as the suffix on the end of the title and description.
//
// ## CSS nodes
//
// `AdwPreferencesGroup` has a single CSS node with name `preferencesgroup`.
//
// ## Accessibility
//
// `AdwPreferencesGroup` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
PreferencesGroup :: struct {
	using _: gtk.Widget,
}

// A page from [class@PreferencesDialog].
//
// <picture>
//   <source srcset="preferences-page-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="preferences-page.png" alt="preferences-page">
// </picture>
//
// The `AdwPreferencesPage` widget gathers preferences groups into a single page
// of a preferences window.
//
// ## CSS nodes
//
// `AdwPreferencesPage` has a single CSS node with name `preferencespage`.
//
// ## Accessibility
//
// `AdwPreferencesPage` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
PreferencesPage :: struct {
	using _: gtk.Widget,
}

// A [class@Gtk.ListBoxRow] used to present preferences.
//
// The `AdwPreferencesRow` widget has a title that [class@PreferencesDialog]
// will use to let the user look for a preference. It doesn't present the title
// in any way and lets you present the preference as you please.
//
// [class@ActionRow] and its derivatives are convenient to use as preference
// rows as they take care of presenting the preference's title while letting you
// compose the inputs of the preference around it.
// parent: Gtk.ListBoxRow
PreferencesRow :: struct {
	using _: gtk.ListBoxRow,
}

// A window to present an application's preferences.
//
// <picture>
//   <source srcset="preferences-window-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="preferences-window.png" alt="preferences-window">
// </picture>
//
// The `AdwPreferencesWindow` widget presents an application's preferences
// gathered into pages and groups. The preferences are searchable by the user.
//
// ## CSS nodes
//
// `AdwPreferencesWindow` has a main CSS node with the name `window` and the
// style class `.preferences`.
// parent: Window
PreferencesWindow :: struct {
	using _: Window,
}

// An [class@AnimationTarget] changing the value of a property of a
// [class@GObject.Object] instance.
// parent: AnimationTarget
PropertyAnimationTarget :: struct {
	using _: AnimationTarget,
}

// A widget that displays a keyboard shortcut.
//
// <picture>
//   <source srcset="shortcut-label-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="shortcut-label.png" alt="shortcut-label">
// </picture>
//
// The shown shortcut can be set using the [property@ShortcutLabel:accelerator]
// property.
//
// Optionally, if no shortcut is set, `AdwShortcutLabel` will display a
// placeholder set with the [property@ShortcutLabel:disabled-text] property.
//
// The following types of shortcuts can be displayed:
//
// - A single shortcut in [func@Gtk.accelerator_parse] format, e.g. `<Control>C`:
//
//     <picture>
//       <source srcset="shortcut-label-single-dark.png" media="(prefers-color-scheme: dark)">
//       <img src="shortcut-label-single.png" alt="shortcut-label-single">
//     </picture>
//
// - Multiple alternative shortcuts, separated with spaces, e.g. `<Shift>A Home`:
//
//     <picture>
//       <source srcset="shortcut-label-alternative-dark.png" media="(prefers-color-scheme: dark)">
//       <img src="shortcut-label-alternative.png" alt="shortcut-label-alternative">
//     </picture>
//
// - A range of shortcuts, separated with `...`, e.g. `<Alt>1...9`:
//
//     <picture>
//       <source srcset="shortcut-label-range-dark.png" media="(prefers-color-scheme: dark)">
//       <img src="shortcut-label-range.png" alt="shortcut-label-range">
//     </picture>
//
// - Multiple keys pressed at once, separated with `&`, e.g. `Control_L&Control_R`:
//
//     <picture>
//       <source srcset="shortcut-label-multiple-dark.png" media="(prefers-color-scheme: dark)">
//       <img src="shortcut-label-multiple.png" alt="shortcut-label-multiple">
//     </picture>
//
// - Multiple shortcuts or keys, pressed sequentially, separated with `+`, e.g. `<Control>C+<Control>X`:
//
//     <picture>
//       <source srcset="shortcut-label-sequence-dark.png" media="(prefers-color-scheme: dark)">
//       <img src="shortcut-label-sequence.png" alt="shortcut-label-sequence">
//     </picture>
//
// ::: note
//     `<`, `>` and `&` need to be escaped as `&lt;`, `&gt;` and `&amp;` when used in UI files.
//
// ## CSS nodes
//
// `AdwShortcutLabel` has a single CSS node with name `shortcut-label`. The
// individual keycap labels each have the `.keycap` style class, while the
// labels separating them have the `.dimmed` style class.
//
// ## Accessibility
//
// `AdwShortcutLabel` uses the [enum@Gtk.AccessibleRole.label] role.
//
// See also: [class@ShortcutsDialog].
// parent: Gtk.Widget
ShortcutLabel :: struct {
	using _: gtk.Widget,
}

// A dialog that displays application's keyboard shortcuts.
//
// <picture>
//   <source srcset="shortcuts-dialog-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="shortcuts-dialog.png" alt="shortcuts-dialog">
// </picture>
//
// Shortcuts are grouped into sections, represented by [class@ShortcutsSection]
// objects. Each section has one or more items, represented by
// [class@ShortcutsItem] objects.
//
// To add a section to the dialog, use [method@ShortcutsDialog.add], or add it
// as a child when using UI files.
//
// Sections without titles can be used to further subdivide each section into
// groups.
//
// Example of an `AdwShortcutsDialog` UI definition:
//
// ```xml
// <object class="AdwShortcutsDialog" id="shortcuts_dialog">
//   <child>
//     <object class="AdwShortcutsSection">
//       <property name="title" translatable="yes">General</property>
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Open Menu</property>
//           <property name="accelerator">F10</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Quit</property>
//           <property name="action-name">app.quit</property>
//         </object>
//       </child>
//     </object>
//   </child>
//   <child>
//     <object class="AdwShortcutsSection">
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Move Tab Left</property>
//           <property name="accelerator">&lt;Shift&gt;&lt;Ctrl&gt;Page_Up</property>
//           <property name="direction">ltr</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Move Tab Right</property>
//           <property name="accelerator">&lt;Shift&gt;&lt;Ctrl&gt;Page_Down</property>
//           <property name="direction">ltr</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Move Tab Right</property>
//           <property name="accelerator">&lt;Shift&gt;&lt;Ctrl&gt;Page_Up</property>
//           <property name="direction">rtl</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwShortcutsItem">
//           <property name="title" translatable="yes">Move Tab Left</property>
//           <property name="accelerator">&lt;Shift&gt;&lt;Ctrl&gt;Page_Down</property>
//           <property name="direction">rtl</property>
//         </object>
//       </child>
//     </object>
//   </child>
// </object>
// ```
//
// If the `app.quit` action has the <kbd>Ctrl</kbd><kbd>Q</kbd> accelerator
// associated with it, the result will look as follows:
//
// <picture>
//   <source srcset="shortcuts-dialog-example-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="shortcuts-dialog-example.png" alt="shortcuts-dialog-example">
// </picture>
//
// The recommended way to use `AdwShortcutsDialog` is via [class@Application]'s
// automatic resource loading.
//
// See also: [class@ShortcutLabel].
// parent: Dialog
ShortcutsDialog :: struct {
	using _: Dialog,
}

// An object representing an individual shortcut in [class@ShortcutsSection].
//
// A shortcut has a title, an optional subtitle, and an accelerator.
//
// Accelerator must be specified in the format [class@ShortcutLabel] accepts.
//
// Alternatively, the [property@ShortcutsItem:action-name] property can be used
// to automatically get accelerator associated with the specified action, as set
// via [method@Gtk.Application.set_accels_for_action].
//
// If both are specified, the accelerator will be used if the action couldn't
// be found or doesn't have an accelerator associated for it.
//
// If [property@ShortcutsItem:direction] is set, the shortcut will only be
// displayed for the specified text direction. This allows to display different
// shortcuts for different text directions.
// parent: GObject.Object
ShortcutsItem :: struct {
	using _: gobject.Object,
}

// An object representing a section in [class@ShortcutsDialog].
//
// It contains [class@ShortcutsItem] objects, use [method@ShortcutsSection.add] to
// add them.
//
// `AdwShortcutsSection` implements the [iface@Gio.ListModel] interface and
// allows to access the added shortcut items through it.
//
// ## `AdwShortcutsSection` as `GtkBuildable`
//
// `AdwShortcutsSection` allows adding `AdwShortcutsItem` objects as children.
// parent: GObject.Object
ShortcutsSection :: struct {
	using _: gobject.Object,
}

// Adaptive sidebar widget.
//
// <picture>
//   <source srcset="sidebar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="sidebar.png" alt="sidebar">
// </picture>
//
// `AdwSidebar` contains [class@SidebarSection] objects, which in turn contain
// [class@SidebarItem] objects.
//
// To add sections, use [method@Sidebar.append], [method@Sidebar.prepend] or
// [method@Sidebar.insert].
//
// To remove sections, use [method@Sidebar.remove] or
// [method@Sidebar.remove_all].
//
// To inspect the items, use [method@Sidebar.get_item] or
// [property@Sidebar:items].
//
// To inspect sections themselves, use [method@Sidebar.get_section] or
// [property@Sidebar:sections].
//
// ## Selection and activation
//
// `AdwSidebar` has zero or one selected items. The index of the item can be
// accessed and changed via [property@Sidebar:selected]. Set it to
// [const@Gtk.INVALID_LIST_POSITION] to remove selection.
//
// Selection cannot be permanently disabled.
//
// [property@Sidebar:selected-item] can be used to access the selected item.
//
// Connect to the [signal@Sidebar::activated] signal to run code when an item
// has been activated. This can be used to toggle the visible pane when used in
// a split view.
//
// See also: [class@ViewSwitcherSidebar].
//
// ## Modes
//
// <picture>
//   <source srcset="sidebar-modes-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="sidebar-modes.png" alt="sidebar-modes">
// </picture>
//
// `AdwSidebar` is adaptive and can act as either a regular sidebar, or a page
// of boxed lists.
//
// Use the [property@Sidebar:mode] to determine its look and behavior.
//
// A typical use case involves using `AdwSidebar` inside the sidebar pane of a
// [class@NavigationSplitView], and switching mode to page whenever it's
// collapsed, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <property name="default-width">800</property>
//   <property name="default-height">600</property>
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 400sp</condition>
//       <setter object="split_view" property="collapsed">True</setter>
//       <setter object="sidebar" property="mode">page</setter>
//     </object>
//   </child>
//   <property name="content">
//     <object class="AdwNavigationSplitView" id="split_view">
//       <property name="sidebar">
//         <object class="AdwNavigationPage">
//           <property name="title" translatable="yes">Items</property>
//           <property name="child">
//             <object class="AdwToolbarView">
//               <child type="top">
//                 <object class="AdwHeaderBar"/>
//               </child>
//               <property name="content">
//                 <object class="AdwSidebar" id="sidebar">
//                   <!-- Calls adw_navigation_split_view_set_show_content (split_view, TRUE); -->
//                   <signal name="activated" handler="sidebar_activated_cb"/>
//                   <!-- put your items here -->
//                 </object>
//               </property>
//             </object>
//           </property>
//         </object>
//       </property>
//       <property name="content">
//         <object class="AdwNavigationPage">
//           <property name="title" translatable="yes">Details</property>
//           <property name="child">
//             <!-- put your details view here -->
//           </property>
//         </object>
//       </property>
//     </object>
//   </property>
// </object>
// ```
//
// When used with [class@OverlaySplitView], the sidebar should stay in sidebar
// mode, as the sidebar pane is still a sidebar when collapsed.
//
// ## Search
//
// `AdwSidebar` supports filtering items via the [property@Sidebar:filter]
// property.
//
// Use [property@Sidebar:placeholder] to provide an empty state widget. It will
// be shown when all items have been filtered out, or the sidebar has no items
// otherwise.
//
// ## Context Menu
//
// To create a context menu for the sidebar items, use the
// [property@Sidebar:menu-model] property to provide a menu model, and the
// [signal@Sidebar::setup-menu] signal to set up actions for the given item.
//
// To set or override the menu for just one section, use
// [property@SidebarSection:menu-model] instead.
//
// ## Drag-and-Drop
//
// `AdwSidebar` items can have a drop target for arbitrary content.
//
// Use [method@Sidebar.setup_drop_target] to set it up, specifying the
// supported content types and drag actions, then connect to
// [signal@Sidebar::drop] to handle drops.
//
// In some cases, it may be necessary to determine the used action based on the
// dragged content, or the hovered item.
//
// To determine it based on the sidebar item, connect to the
// [signal@Sidebar::drop-enter] signal and return the action from its handler.
//
// To determine it based on the content, set [property@Sidebar:drop-preload] to
// `TRUE`, then connect to [signal@Sidebar::drop-value-loaded] signal and return
// the action from its handler.
//
// In both cases the action will be passed as a parameter to the
// [signal@Sidebar::drop] signal.
//
// Regardless of whether a drop target was set up, dragging content over sidebar
// items activates them after a timeout. To disable this behavior for specific
// items, set [property@SidebarItem:drag-motion-activate] to `FALSE` on them.
//
// ## Prefix and Suffix
//
// `AdwSidebar` can display additional widgets before and after the sidebar
// items. Use the [property@Sidebar:prefix] and [property@Sidebar:suffix]
// properties to add them.
//
// ## `AdwSidebar` as `GtkBuildable`
//
// `AdwSidebar` allows adding sections as children.
//
// Example of an `AdwSidebar` UI definition:
//
// ```xml
// <object class="AdwSidebar">
//   <child>
//     <object class="AdwSidebarSection">
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Recent</property>
//           <property name="icon-name">document-open-recent-symbolic</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Starred</property>
//           <property name="icon-name">starred-symbolic</property>
//         </object>
//       </child>
//     </object>
//   </child>
//   <child>
//     <object class="AdwSidebarSection">
//       <property name="title" translatable="yes">Places</property>
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Music</property>
//           <property name="icon-name">folder-music-symbolic</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Pictures</property>
//           <property name="icon-name">folder-pictures-symbolic</property>
//         </object>
//       </child>
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Videos</property>
//           <property name="icon-name">folder-videos-symbolic</property>
//         </object>
//       </child>
//     </object>
//   </child>
//   <child>
//     <object class="AdwSidebarSection">
//       <child>
//         <object class="AdwSidebarItem">
//           <property name="title" translatable="yes">Trash</property>
//           <property name="icon-name">user-trash-symbolic</property>
//         </object>
//       </child>
//     </object>
//   </child>
// </object>
// ```
//
// ## CSS nodes
//
// `AdwSidebar` has a main CSS node with the name `sidebar`.
//
// Internally, it's using a [class@Gtk.ListBox] with the
// [`.navigation-sidebar`](style-classes.html#sidebars) style class in sidebar
// mode, or an [class@PreferencesPage] in page mode.
//
// ## Accessibility
//
// `AdwSidebar` uses the [enum@Gtk.AccessibleRole.generic] role.
// parent: Gtk.Widget
Sidebar :: struct {
	using _: gtk.Widget,
}

// An item within [class@SidebarSection].
//
// Sidebar items must have a title, set via [property@SidebarItem:title].
//
// Sidebar items should, but are not required to, have an icon. Icons can be set
// from an icon name, via [property@SidebarItem:icon-name], or a
// [iface@Gdk.Paintable], via [property@SidebarItem:icon-paintable].
//
// Items can also have subtitles, set with the [property@SidebarItem:subtitle]
// property. Subtitles should be used sparingly.
//
// To add a tooltip, use [property@SidebarItem:tooltip]. Tooltips always use
// Pango markup.
//
// Items can have an arbitrary prefix and suffix widgets, set with the
// [property@SidebarItem:prefix] and [property@SidebarItem:suffix] properties.
// They will be displayed at the start (before icon) and end of its row, and
// before the arrow in the [enum@Adw.SidebarMode.page] mode.
//
// To hide or disable the item, use the [property@SidebarItem:visible] and
// [property@SidebarItem:enabled] properties respectively.
//
// To access the items's section, use [property@SidebarItem:section].
//
// It's also possible to access the index of the item in both the section and
// the sidebar, using [method@SidebarItem.get_section_index] and
// [method@SidebarItem.get_index] respectively.
//
// Dragging content over sidebar items activates them by default. To disable
// this behavior, set [property@SidebarItem:drag-motion-activate] to `FALSE`.
//
// `AdwSidebarItem` is derivable, and applications that need to associate each
// page with data can store it in the items themselves  this way.
// parent: GObject.Object
SidebarItem :: struct {
	using _: gobject.Object,
}

// A section within [class@Sidebar].
//
// `AdwSidebarSection` contains [class@SidebarItem] objects.
//
// Section can optionally have a title, set with the
// [property@SidebarSection:title] property. If a title is not set, the section
// will have a separator in front of it, or just spacing in the
// [enum@Adw.SidebarMode.page] mode.
//
// Sections can also have an arbitrary suffix widget, set with the
// [property@SidebarSection:suffix] properties. It will be displayed at the end
// of its header.
//
// To add items, use [method@SidebarSection.append],
// [method@SidebarSection.prepend] or [method@SidebarSection.insert].
//
// To remove items, use [method@SidebarSection.remove] or
// [method@SidebarSection.remove_all].
//
// To inspect the items, use [method@SidebarSection.get_item] or
// [property@SidebarSection:items].
//
// To get the sidebar the section is in, use[property@SidebarSection:sidebar].
//
// ## Binding models
//
// `AdwSidebarSection` can show items from a provided [iface@Gio.ListModel],
// using [method@SidebarSection.bind_model]. It works the same way as
// [method@Gtk.ListBox.bind_model], except the provided function creates an
// [class@SidebarItem] rather than a [class@Gtk.ListBoxRow].
//
// While a model is bound, adding or removing items manually is not allowed.
// Inspecting them is still allowed, but discouraged.
//
// ## `AdwSidebarSection` as `GtkBuildable`
//
// `AdwSidebarSection` allows adding items as children.
//
// Example of an `AdwSidebarSection` UI definition:
//
// ```xml
// <object class="AdwSidebarSection">
//   <property name="title" translatable="yes">Places</property>
//   <child>
//     <object class="AdwSidebarItem">
//       <property name="title" translatable="yes">Music</property>
//       <property name="icon-name">folder-music-symbolic</property>
//     </object>
//   </child>
//   <child>
//     <object class="AdwSidebarItem">
//       <property name="title" translatable="yes">Pictures</property>
//       <property name="icon-name">folder-pictures-symbolic</property>
//     </object>
//   </child>
//   <child>
//     <object class="AdwSidebarItem">
//       <property name="title" translatable="yes">Videos</property>
//       <property name="icon-name">folder-videos-symbolic</property>
//     </object>
//   </child>
// </object>
// ```
//
// Result:
//
// <picture>
//   <source srcset="sidebar-section-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="sidebar-section.png" alt="sidebar-section">
// </picture>
// parent: GObject.Object
SidebarSection :: struct {
	using _: gobject.Object,
}

// An [class@ActionRow] with an embedded spin button.
//
// <picture>
//   <source srcset="spin-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="spin-row.png" alt="spin-row">
// </picture>
//
// Example of an `AdwSpinRow` UI definition:
//
// ```xml
// <object class="AdwSpinRow">
//   <property name="title" translatable="yes">Spin Row</property>
//   <property name="adjustment">
//     <object class="GtkAdjustment">
//       <property name="lower">0</property>
//       <property name="upper">100</property>
//       <property name="value">50</property>
//       <property name="page-increment">10</property>
//       <property name="step-increment">1</property>
//     </object>
//   </property>
// </object>
// ```
//
// See [class@Gtk.SpinButton] for details.
//
// ## CSS nodes
//
// `AdwSpinRow` has the same structure as [class@ActionRow], as well as the
// `.spin` style class on the main node.
//
// ## Accessibility
//
// `AdwSpinRow` uses an internal `GtkSpinButton` with the
// [enum@Gtk.AccessibleRole.spin-button] role.
// parent: ActionRow
SpinRow :: struct {
	using _: ActionRow,
}

// A widget showing a loading spinner.
//
// <picture>
//   <source srcset="spinner-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="spinner.png" alt="spinner">
// </picture>
//
// The size of the spinner depends on the available size, never smaller than
// 16×16 pixels and never larger than 64×64 pixels.
//
// Use the [property@Gtk.Widget:halign] and [property@Gtk.Widget:valign]
// properties in combination with [property@Gtk.Widget:width-request] and
// [property@Gtk.Widget:height-request] for fine sizing control.
//
// For example, the following snippet shows the spinner at 48×48 pixels:
//
// ```xml
// <object class="AdwSpinner">
//   <property name="halign">center</property>
//   <property name="valign">center</property>
//   <property name="width-request">48</property>
//   <property name="height-request">48</property>
// </object>
// ```
//
// See [class@SpinnerPaintable] for cases where using a widget is impractical or
// impossible, such as [property@StatusPage:paintable].
//
// ## CSS nodes
//
// `AdwSpinner` has a single node with the name `image` and the style class
// `.spinner`.
//
// ## Accessibility
//
// `AdwSpinner` uses the [enum@Gtk.AccessibleRole.progress-bar] role.
// parent: Gtk.Widget
Spinner :: struct {
	using _: gtk.Widget,
}

// A paintable showing a loading spinner.
//
// <picture>
//   <source srcset="spinner-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="spinner.png" alt="spinner">
// </picture>
//
// `AdwSpinnerPaintable` size varies depending on the available space, but is
// capped at 64×64 pixels.
//
// To be able to animate, `AdwSpinnerPaintable` needs a widget. It will be
// animated according to that widget's frame clock, and only if that widget is
// mapped. Ideally it should be the same widget the paintable is displayed in,
// but that's not a requirement.
//
// Most applications should be using [class@Spinner] instead.
// `AdwSpinnerPaintable` is provided for the cases where using a widget is
// impractical or impossible, such as [property@StatusPage:paintable]:
//
// ```xml
// <object class="AdwStatusPage" id="status_page">
//   <property name="paintable">
//     <object class="AdwSpinnerPaintable">
//       <property name="widget">status_page</property>
//     </object>
//   </property>
//   <!-- ... -->
// </object>
// ```
// parent: GObject.Object
SpinnerPaintable :: struct {
	using _: gobject.Object,
}

// A combined button and dropdown widget.
//
// <picture>
//   <source srcset="split-button-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="split-button.png" alt="split-button">
// </picture>
//
// `AdwSplitButton` is typically used to present a set of actions in a menu,
// but allow access to one of them with a single click.
//
// The API is very similar to [class@Gtk.Button] and [class@Gtk.MenuButton], see
// their documentation for details.
//
// ## CSS nodes
//
// ```
// splitbutton[.image-button][.text-button]
// ├── button
// │   ╰── <content>
// ├── separator
// ╰── menubutton
//     ╰── button.toggle
//         ╰── arrow
// ```
//
// `AdwSplitButton`'s CSS node is called `splitbutton`. It contains the css
// nodes: `button`, `separator`, `menubutton`. See [class@Gtk.MenuButton]
// documentation for the `menubutton` contents.
//
// The main CSS node will contain the `.image-button` or `.text-button` style
// classes matching the button contents. The nested button nodes will never
// contain them.
//
// ## Style classes
//
// `AdwSplitButton` can use some of the same style classes as [class@Gtk.Button]:
//
// - [`.suggested-action`](style-classes.html#suggested-action)
// - [`.destructive-action`](style-classes.html#destructive-action)
// - [`.flat`](style-classes.html#flat)
// - [`.raised`](style-classes.html#raised)
//
// Other style classes, like `.pill`, cannot be used.
//
// ## Accessibility
//
// `AdwSplitButton` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
SplitButton :: struct {
	using _: gtk.Widget,
}

// A spring-based [class@Animation].
//
// `AdwSpringAnimation` implements an animation driven by a physical model of a
// spring described by [struct@SpringParams], with a resting position in
// [property@SpringAnimation:value-to], stretched to
// [property@SpringAnimation:value-from].
//
// Since the animation is physically simulated, spring animations don't have a
// fixed duration. The animation will stop when the simulated spring comes to a
// rest - when the amplitude of the oscillations becomes smaller than
// [property@SpringAnimation:epsilon], or immediately when it reaches
// [property@SpringAnimation:value-to] if
// [property@SpringAnimation:clamp] is set to `TRUE`. The estimated duration can
// be obtained with [property@SpringAnimation:estimated-duration].
//
// Due to the nature of spring-driven motion the animation can overshoot
// [property@SpringAnimation:value-to] before coming to a rest. Whether the
// animation will overshoot or not depends on the damping ratio of the spring.
// See [struct@SpringParams] for more information about specific damping ratio
// values.
//
// If [property@SpringAnimation:clamp] is `TRUE`, the animation will abruptly
// end as soon as it reaches the final value, preventing overshooting.
//
// Animations can have an initial velocity value, set via
// [property@SpringAnimation:initial-velocity], which adjusts the curve without
// changing the duration. This makes spring animations useful for deceleration
// at the end of gestures.
//
// If the initial and final values are equal, and the initial velocity is not 0,
// the animation value will bounce and return to its resting position.
// parent: Animation
SpringAnimation :: struct {
	using _: Animation,
}

// A best fit container.
//
// <picture>
//   <source srcset="squeezer-wide-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="squeezer-wide.png" alt="squeezer-wide">
// </picture>
// <picture>
//   <source srcset="squeezer-narrow-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="squeezer-narrow.png" alt="squeezer-narrow">
// </picture>
//
// The `AdwSqueezer` widget is a container which only shows the first of its
// children that fits in the available size. It is convenient to offer different
// widgets to represent the same data with different levels of detail, making
// the widget seem to squeeze itself to fit in the available space.
//
// Transitions between children can be animated as fades. This can be controlled
// with [property@Squeezer:transition-type].
//
// ## CSS nodes
//
// `AdwSqueezer` has a single CSS node with name `squeezer`.
// parent: Gtk.Widget
Squeezer :: struct {
	using _: gtk.Widget,
}

// An auxiliary class used by [class@Squeezer].
// parent: GObject.Object
SqueezerPage :: struct {
	using _: gobject.Object,
}

// A page used for empty/error states and similar use-cases.
//
// <picture>
//   <source srcset="status-page-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="status-page.png" alt="status-page">
// </picture>
//
// The `AdwStatusPage` widget can have an icon, a title, a description and a
// custom widget which is displayed below them.
//
// ## CSS nodes
//
// `AdwStatusPage` has a main CSS node with name `statuspage`.
//
// When setting an [class@SpinnerPaintable] as [property@StatusPage:paintable],
// the main nodes gains the `.spinner` style class for a more compact
// appearance.
//
// ## Style classes
//
// `AdwStatusPage` can use the
// [`.compact`](style-classes.html#compact-status-page) style class for when it
// needs to fit into a small space such a sidebar or a popover, similar to when
// using a spinner as the paintable.
//
// <picture>
//   <source srcset="status-page-compact-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="status-page-compact.png" alt="status-page-compact">
// </picture>
// parent: Gtk.Widget
StatusPage :: struct {
	using _: gtk.Widget,
}

// A class for managing application-wide styling.
//
// `AdwStyleManager` provides a way to query and influence the application
// styles, such as whether to use dark style, the system accent color or high
// contrast appearance.
//
// It allows to set the color scheme via the
// [property@StyleManager:color-scheme] property, and to query the current
// appearance, as well as whether a system-wide color scheme and accent color
// preferences exists.
// parent: GObject.Object
StyleManager :: struct {
	using _: gobject.Object,
}

// A swipe tracker used in [class@Carousel], [class@NavigationView] and
// [class@OverlaySplitView].
//
// The `AdwSwipeTracker` object can be used for implementing widgets with swipe
// gestures. It supports touch-based swipes, pointer dragging, and touchpad
// scrolling.
//
// The widgets will probably want to expose the [property@SwipeTracker:enabled]
// property. If they expect to use horizontal orientation,
// [property@SwipeTracker:reversed] can be used for supporting RTL text
// direction.
// parent: GObject.Object
SwipeTracker :: struct {
	using _: gobject.Object,
}

// A [class@Gtk.ListBoxRow] used to represent two states.
//
// <picture>
//   <source srcset="switch-row-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="switch-row.png" alt="switch-row">
// </picture>
//
// The `AdwSwitchRow` widget contains a [class@Gtk.Switch] that allows the user
// to select between two states: "on" or "off". When activated, the row will
// invert its active state.
//
// The user can control the switch by activating the row or by dragging on the
// switch handle.
//
// See [class@Gtk.Switch] for details.
//
// Example of an `AdwSwitchRow` UI definition:
// ```xml
// <object class="AdwSwitchRow">
//   <property name="title" translatable="yes">Switch Row</property>
//   <signal name="notify::active" handler="switch_row_notify_active_cb"/>
// </object>
// ```
//
// The [property@SwitchRow:active] property should be connected to in order to
// monitor changes to the active state.
//
// ## Accessibility
//
// `AdwSwitchRow` uses the [enum@Gtk.AccessibleRole.switch] role.
// parent: ActionRow
SwitchRow :: struct {
	using _: ActionRow,
}

// A tab bar for [class@TabView].
//
// <picture>
//   <source srcset="tab-bar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="tab-bar.png" alt="tab-bar">
// </picture>
//
// The `AdwTabBar` widget is a tab bar that can be used with conjunction with
// `AdwTabView`. It is typically used as a top bar within [class@ToolbarView].
//
// `AdwTabBar` can autohide and can optionally contain action widgets on both
// sides of the tabs.
//
// When there's not enough space to show all the tabs, `AdwTabBar` will scroll
// them. Pinned tabs always stay visible and aren't a part of the scrollable
// area.
//
// ## Drag-and-Drop
//
// `AdwTabBar` tabs can have an additional drop target for arbitrary content.
//
// Use [method@TabBar.setup_extra_drop_target] to set it up, specifying the
// supported content types and drag actions, then connect to
// [signal@TabBar::extra-drag-drop] to handle a drop.
//
// In some cases, it may be necessary to determine the used action based on the
// content. In that case, set [property@TabBar:extra-drag-preload] to `TRUE`
// and connect to [signal@TabBar::extra-drag-value] signal, then return the
// action from its handler. To access this action from the
// [signal@TabBar::extra-drag-drop] handler, use the
// [property@TabBar:extra-drag-preferred-action] property.
//
// [signal@TabBar::extra-drag-value] is also always emitted when starting to
// hover an item, with a `NULL` value. This happens even when
// [property@TabBar:extra-drag-preload] is `FALSE`.
//
// ## CSS nodes
//
// `AdwTabBar` has a single CSS node with name `tabbar`.
//
// ## Style classes
//
// By default `AdwTabBar` look like a part of an `AdwHeaderBar` and is intended
// to be used directly attached to one or used as a [class@ToolbarView] toolbar.
// The [`.inline`](style-classes.html#inline) style class removes its background,
// so that it can be used in different contexts instead.
//
// <picture>
//   <source srcset="tab-bar-inline-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="tab-bar-inline.png" alt="tab-bar-inline">
// </picture>
// parent: Gtk.Widget
TabBar :: struct {
	using _: gtk.Widget,
}

// A button that displays the number of [class@TabView] pages.
//
// <picture>
//   <source srcset="tab-button-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="tab-button.png" alt="tab-button">
// </picture>
//
// `AdwTabButton` is a button that displays the number of pages in a given
// `AdwTabView`, as well as whether one of the inactive pages needs attention.
//
// It's intended to be used as a visible indicator when there's no visible tab
// bar, typically opening an [class@TabOverview] on click, e.g. via the
// `overview.open` action name:
//
// ```xml
// <object class="AdwTabButton">
//   <property name="view">view</property>
//   <property name="action-name">overview.open</property>
// </object>
// ```
//
// ## CSS nodes
//
// `AdwTabButton` has a main CSS node with name `tabbutton`.
//
// # Accessibility
//
// `AdwTabButton` uses the [enum@Gtk.AccessibleRole.button] role.
// parent: Gtk.Widget
TabButton :: struct {
	using _: gtk.Widget,
}

// A tab overview for [class@TabView].
//
// <picture>
//   <source srcset="tab-overview-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="tab-overview.png" alt="tab-overview">
// </picture>
//
// `AdwTabOverview` is a widget that can display tabs from an `AdwTabView` in a
// grid.
//
// `AdwTabOverview` shows a thumbnail for each tab. By default thumbnails are
// static for all pages except the selected one. They can be made always live
// by setting [property@TabPage:live-thumbnail] to `TRUE`, or refreshed with
// [method@TabPage.invalidate_thumbnail] or
// [method@TabView.invalidate_thumbnails] otherwise.
//
// If the pages are too tall or too wide, the thumbnails will be cropped; use
// [property@TabPage:thumbnail-xalign] and [property@TabPage:thumbnail-yalign] to
// control which part of the page should be visible in this case.
//
// Pinned tabs are shown as smaller cards without thumbnails above the other
// tabs. Unlike in [class@TabBar], they still have titles, as well as an unpin
// button.
//
// `AdwTabOverview` provides search in open tabs. It searches in tab titles and
// tooltips, as well as [property@TabPage:keyword].
//
// If [property@TabOverview:enable-new-tab] is set to `TRUE`, a new tab button
// will be shown. Connect to the [signal@TabOverview::create-tab] signal to use
// it.
//
// [property@TabOverview:secondary-menu] can be used to provide a secondary menu
// for the overview. Use it to add extra actions, e.g. to open a new window or
// undo closed tab.
//
// `AdwTabOverview` is intended to be used as the direct child of the window,
// with the rest of the window contents set as the [property@TabOverview:child].
// The child is expected to contain an [class@TabView].
//
// `AdwTabOverview` shows window buttons by default. They can be disabled by
// setting [property@TabOverview:show-start-title-buttons] and/or
// [property@TabOverview:show-start-title-buttons] and/or
// [property@TabOverview:show-end-title-buttons] to `FALSE`.
//
// If search and window buttons are disabled, and secondary menu is not set, the
// header bar will be hidden.
//
// ## Drag-and-Drop
//
// `AdwTabOverview` thumbnails can have an additional drop target for arbitrary
// content.
//
// Use [method@TabOverview.setup_extra_drop_target] to set it up, specifying the
// supported content types and drag actions, then connect to
// [signal@TabOverview::extra-drag-drop] to handle a drop.
//
// In some cases, it may be necessary to determine the used action based on the
// content. In that case, set [property@TabOverview:extra-drag-preload] to
// `TRUE` and connect to [signal@TabOverview::extra-drag-value] signal, then
// return the action from its handler. To access this action from the
// [signal@TabOverview::extra-drag-drop] handler, use the
// [property@TabOverview:extra-drag-preferred-action] property.
//
// [signal@TabOverview::extra-drag-value] is also always emitted when starting to
// hover an item, with a `NULL` value. This happens even when
// [property@TabOverview:extra-drag-preload] is `FALSE`.
//
// ## Actions
//
// `AdwTabOverview` defines the `overview.open` and `overview.close` actions for
// opening and closing itself. They can be convenient when used together with
// [class@TabButton].
//
// ## CSS nodes
//
// `AdwTabOverview` has a single CSS node with name `taboverview`.
// parent: Gtk.Widget
TabOverview :: struct {
	using _: gtk.Widget,
}

// An auxiliary class used by [class@TabView].
// parent: GObject.Object
TabPage :: struct {
	using _: gobject.Object,
}

// A dynamic tabbed container.
//
// `AdwTabView` is a container which shows one child at a time. While it
// provides keyboard shortcuts for switching between pages, it does not provide
// a visible tab switcher and relies on external widgets for that, such as
// [class@TabBar], [class@TabOverview] and [class@TabButton].
//
// `AdwTabView` maintains a [class@TabPage] object for each page, which holds
// additional per-page properties. You can obtain the `AdwTabPage` for a page
// with [method@TabView.get_page], and as the return value for
// [method@TabView.append] and other functions for adding children.
//
// `AdwTabView` only aims to be useful for dynamic tabs in multi-window
// document-based applications, such as web browsers, file managers, text
// editors or terminals. It does not aim to replace [class@Gtk.Notebook] for use
// cases such as tabbed dialogs.
//
// As such, it does not support disabling page reordering or detaching.
//
// `AdwTabView` adds a number of global page switching and reordering shortcuts.
// The [property@TabView:shortcuts] property can be used to manage them.
//
// See [flags@TabViewShortcuts] for the list of the available shortcuts. All of
// the shortcuts are enabled by default.
//
// [method@TabView.add_shortcuts] and [method@TabView.remove_shortcuts] can be
// used to manage shortcuts in a convenient way, for example:
//
// ```c
// adw_tab_view_remove_shortcuts (view, ADW_TAB_VIEW_SHORTCUT_CONTROL_HOME |
//                                      ADW_TAB_VIEW_SHORTCUT_CONTROL_END);
// ```
//
// ## CSS nodes
//
// `AdwTabView` has a main CSS node with the name `tabview`.
//
// ## Accessibility
//
// `AdwTabView` uses the [enum@Gtk.AccessibleRole.tab-panel] role for the tab
// pages which are the accessible parent objects of the child widgets.
// parent: Gtk.Widget
TabView :: struct {
	using _: gtk.Widget,
}

// A time-based [class@Animation].
//
// `AdwTimedAnimation` implements a simple animation interpolating the given
// value from [property@TimedAnimation:value-from] to
// [property@TimedAnimation:value-to] over
// [property@TimedAnimation:duration] milliseconds using the curve described by
// [property@TimedAnimation:easing].
//
// If [property@TimedAnimation:reverse] is set to `TRUE`, `AdwTimedAnimation`
// will instead animate from [property@TimedAnimation:value-to] to
// [property@TimedAnimation:value-from], and the easing curve will be inverted.
//
// The animation can repeat a certain amount of times, or endlessly, depending
// on the [property@TimedAnimation:repeat-count] value. If
// [property@TimedAnimation:alternate] is set to `TRUE`, it will also change the
// direction every other iteration.
// parent: Animation
TimedAnimation :: struct {
	using _: Animation,
}

// A helper object for [class@ToastOverlay].
//
// Toasts are meant to be passed into [method@ToastOverlay.add_toast] as
// follows:
//
// ```c
// adw_toast_overlay_add_toast (overlay, adw_toast_new (_("Simple Toast")));
// ```
//
// <picture>
//   <source srcset="toast-simple-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toast-simple.png" alt="toast-simple">
// </picture>
//
// Toasts always have a close button. They emit the [signal@Toast::dismissed]
// signal when disappearing.
//
// [property@Toast:timeout] determines how long the toast stays on screen, while
// [property@Toast:priority] determines how it behaves if another toast is
// already being displayed.
//
// Toast titles use Pango markup by default, set [property@Toast:use-markup] to
// `FALSE` if this is unwanted.
//
// [property@Toast:custom-title] can be used to replace the title label with a
// custom widget.
//
// ## Actions
//
// Toasts can have one button on them, with a label and an attached
// [iface@Gio.Action].
//
// ```c
// AdwToast *toast = adw_toast_new (_("Toast with Action"));
//
// adw_toast_set_button_label (toast, _("_Example"));
// adw_toast_set_action_name (toast, "win.example");
//
// adw_toast_overlay_add_toast (overlay, toast);
// ```
//
// <picture>
//   <source srcset="toast-action-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toast-action.png" alt="toast-action">
// </picture>
//
// ## Modifying toasts
//
// Toasts can be modified after they have been shown. For this, an `AdwToast`
// reference must be kept around while the toast is visible.
//
// A common use case for this is using toasts as undo prompts that stack with
// each other, allowing to batch undo the last deleted items:
//
// ```c
//
// static void
// toast_undo_cb (GtkWidget  *sender,
//                const char *action,
//                GVariant   *param)
// {
//   // Undo the deletion
// }
//
// static void
// dismissed_cb (MyWindow *self)
// {
//   self->undo_toast = NULL;
//
//   // Permanently delete the items
// }
//
// static void
// delete_item (MyWindow *self,
//              MyItem   *item)
// {
//   g_autofree char *title = NULL;
//   int n_items;
//
//   // Mark the item as waiting for deletion
//   n_items = ... // The number of waiting items
//
//   if (!self->undo_toast) {
//     self->undo_toast = adw_toast_new_format (_("‘%s’ deleted"), ...);
//
//     adw_toast_set_priority (self->undo_toast, ADW_TOAST_PRIORITY_HIGH);
//     adw_toast_set_button_label (self->undo_toast, _("_Undo"));
//     adw_toast_set_action_name (self->undo_toast, "toast.undo");
//
//     g_signal_connect_swapped (self->undo_toast, "dismissed",
//                               G_CALLBACK (dismissed_cb), self);
//
//     adw_toast_overlay_add_toast (self->toast_overlay, self->undo_toast);
//
//     return;
//   }
//
//   title =
//     g_strdup_printf (ngettext ("<span font_features='tnum=1'>%d</span> item deleted",
//                                "<span font_features='tnum=1'>%d</span> items deleted",
//                                n_items), n_items);
//
//   adw_toast_set_title (self->undo_toast, title);
//
//   // Bump the toast timeout
//   adw_toast_overlay_add_toast (self->toast_overlay, g_object_ref (self->undo_toast));
// }
//
// static void
// my_window_class_init (MyWindowClass *klass)
// {
//   GtkWidgetClass *widget_class = GTK_WIDGET_CLASS (klass);
//
//   gtk_widget_class_install_action (widget_class, "toast.undo", NULL, toast_undo_cb);
// }
// ```
//
// <picture>
//   <source srcset="toast-undo-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toast-undo.png" alt="toast-undo">
// </picture>
// parent: GObject.Object
Toast :: struct {
	using _: gobject.Object,
}

// A widget showing toasts above its content.
//
// <picture>
//   <source srcset="toast-overlay-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toast-overlay.png" alt="toast-overlay">
// </picture>
//
// Much like [class@Gtk.Overlay], `AdwToastOverlay` is a container with a single
// main child, on top of which it can display a [class@Toast], overlaid.
// Toasts can be shown with [method@ToastOverlay.add_toast].
//
// Use [method@ToastOverlay.dismiss_all] to dismiss all toasts at once, or
// [method@Toast.dismiss] to dismiss a single toast.
//
// See [class@Toast] for details.
//
// ## CSS nodes
//
// ```
// toastoverlay
// ├── [child]
// ├── toast
// ┊   ├── widget
// ┊   │   ├── [label.heading]
//     │   ╰── [custom title]
//     ├── [button]
//     ╰── button.circular.flat
// ```
//
// `AdwToastOverlay`'s CSS node is called `toastoverlay`. It contains the child,
// as well as zero or more `toast` subnodes.
//
// Each of the `toast` nodes contains a `widget` subnode, optionally a `button`
// subnode, and another `button` subnode with `.circular` and `.flat` style
// classes.
//
// The `widget` subnode contains a `label` subnode with the `.heading` style
// class, or a custom widget provided by the application.
//
// ## Accessibility
//
// `AdwToastOverlay` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
ToastOverlay :: struct {
	using _: gtk.Widget,
}

// A toggle within [class@ToggleGroup].
//
// `AdwToggle` can optionally have a name, set with [property@Toggle:name].
// If the name is set, [property@ToggleGroup:active-name] can be used to access
// toggles instead of index.
// parent: GObject.Object
Toggle :: struct {
	using _: gobject.Object,
}

// A group of exclusive toggles.
//
// <picture>
//   <source srcset="toggle-group-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toggle-group.png" alt="toggle-group">
// </picture>
//
// `AdwToggleGroup` presents a set of exclusive toggles, represented as
// [class@Toggle] objects. Each toggle can display an icon, a label, an icon
// and a label, or a custom child.
//
// Toggles are indexed by their position, with the first toggle being equivalent
// to 0, and so on. Use the [property@ToggleGroup:active] to get that position.
//
// Toggles can also have optional names, set via the [property@Toggle:name]
// property. The name of the active toggle can be accessed via the
// [property@ToggleGroup:active-name] property.
//
// `AdwToggle` objects can be retrieved via their index or name, using
// [method@ToggleGroup.get_toggle] or [method@ToggleGroup.get_toggle_by_name]
// respectively. `AdwToggleGroup` also provides a [iface@Gtk.SelectionModel] of
// its toggles via the [property@ToggleGroup:toggles] property.
//
// `AdwToggleGroup` is orientable, and the toggles can be displayed horizontally
// or vertically. This is mostly useful for icon-only toggles.
//
// Use the [property@ToggleGroup:homogeneous] property to make the toggles take
// the same size, and the [property@ToggleGroup:can-shrink] to control whether
// the toggles can ellipsize.
//
// Example of an `AdwToggleGroup` UI definition:
//
// ```xml
//  <object class="AdwToggleGroup">
//    <property name="active-name">picture</property>
//    <child>
//      <object class="AdwToggle">
//        <property name="icon-name">camera-photo-symbolic</property>
//        <property name="tooltip" translatable="yes">Picture Mode</property>
//        <property name="name">picture</property>
//      </object>
//    </child>
//    <child>
//      <object class="AdwToggle">
//        <property name="icon-name">camera-video-symbolic</property>
//        <property name="tooltip" translatable="yes">Recording Mode</property>
//        <property name="name">recording</property>
//      </object>
//    </child>
//  </object>
// ```
//
// See also: [class@InlineViewSwitcher].
//
// ## CSS nodes
//
// `AdwToggleGroup` has a main CSS node with the name `toggle-group`.
//
// Its toggles have CSS nodes with the name `toggle`, and its separators have nodes
// with the name `separator`.
//
// Toggle nodes will have a different style classes depending on their content:
// `.text-button` for labels, `.image-button` for icons, `.image-text-button`
// for both or no style class for custom children.
//
// The hidden separators use the `.hidden` style class.
//
// ## Style classes
//
// `AdwToggleGroup` can use the [`.flat`](style-classes.html#flat_1) style class
// to remove its background and make it look like a group of buttons.
//
// <picture>
//   <source srcset="toggle-group-flat-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toggle-group-flat.png" alt="toggle-group-flat">
// </picture>
//
// It can also use the [`.round`](style-classes.html#round) style class to make
// its toggles and the group itself rounded.
//
// <picture>
//   <source srcset="toggle-group-round-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toggle-group-round.png" alt="toggle-group-round">
// </picture>
//
// They can also be combined with each other.
//
// <picture>
//   <source srcset="toggle-group-flat-round-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toggle-group-flat-round.png" alt="toggle-group-flat-round">
// </picture>
//
// ## Accessibility
//
// `AdwToggleGroup` uses the [enum@Gtk.AccessibleRole.radio-group] role. Its
// toggles use the [enum@Gtk.AccessibleRole.radio] role.
// parent: Gtk.Widget
ToggleGroup :: struct {
	using _: gtk.Widget,
}

// A widget containing a page, as well as top and/or bottom bars.
//
// <picture>
//   <source srcset="toolbar-view-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view.png" alt="toolbar-view">
// </picture>
//
// `AdwToolbarView` has a single content widget and one or multiple top and
// bottom bars, shown at the top and bottom sides respectively.
//
// Example of an `AdwToolbarView` UI definition:
// ```xml
// <object class="AdwToolbarView">
//   <child type="top">
//     <object class="AdwHeaderBar"/>
//   </child>
//   <property name="content">
//     <object class="AdwPreferencesPage">
//       <!-- ... -->
//     </object>
//   </property>
// </object>
// ```
//
// The following kinds of top and bottom bars are supported:
//
// - [class@HeaderBar]
// - [class@TabBar]
// - [class@ViewSwitcherBar]
// - [class@Gtk.ActionBar]
// - [class@Gtk.HeaderBar]
// - [class@Gtk.PopoverMenuBar]
// - [class@Gtk.SearchBar]
// - Any [class@Gtk.Box] or a similar widget with the
//   [`.toolbar`](style-classes.html#toolbars) style class
//
// By default, top and bottom bars are flat and scrolling content has a subtle
// undershoot shadow, same as when using the
// [`.undershoot-top`](style-classes.html#undershoot-indicators) and
// [`.undershoot-bottom`](style-classes.html#undershoot-indicators) style
// classes. This works well in most cases, e.g. with [class@StatusPage] or
// [class@PreferencesPage], where the background at the top and bottom parts of
// the page is uniform. Additionally, windows with sidebars should always use
// this style.
//
// [property@ToolbarView:top-bar-style] and
// [property@ToolbarView:bottom-bar-style] properties can be used add an opaque
// background and a persistent shadow to top and bottom bars, this can be useful
// for content such as [utility panes](https://developer.gnome.org/hig/patterns/containers/utility-panes.html),
// where some elements are adjacent to the top/bottom bars, or [class@TabView],
// where each page can have a different background.
//
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-flat-1-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-flat-1.png" alt="toolbar-view-flat-1">
// </picture>
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-flat-2-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-flat-2.png" alt="toolbar-view-flat-2">
// </picture>
// <picture style="min-width: 33%; display: inline-block;">
//   <source srcset="toolbar-view-raised-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-raised.png" alt="toolbar-view-raised">
// </picture>
//
// `AdwToolbarView` ensures the top and bottom bars have consistent backdrop
// styles and vertical spacing. For comparison:
//
// <picture style="min-width: 40%; display: inline-block;">
//   <source srcset="toolbar-view-spacing-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-spacing.png" alt="toolbar-view-spacing">
// </picture>
// <picture style="min-width: 40%; display: inline-block;">
//   <source srcset="toolbar-view-spacing-box-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="toolbar-view-spacing-box.png" alt="toolbar-view-spacing-box">
// </picture>
//
// Any top and bottom bars can also be dragged to move the window, equivalent
// to putting them into a [class@Gtk.WindowHandle].
//
// Content is typically place between top and bottom bars, but can also extend
// behind them. This is controlled with the
// [property@ToolbarView:extend-content-to-top-edge] and
// [property@ToolbarView:extend-content-to-bottom-edge] properties.
//
// Top and bottom bars can be hidden and revealed with an animation using the
// [property@ToolbarView:reveal-top-bars] and
// [property@ToolbarView:reveal-bottom-bars] properties.
//
// ## `AdwToolbarView` as `GtkBuildable`
//
// The `AdwToolbarView` implementation of the [iface@Gtk.Buildable] interface
// supports adding a top bar by specifying “top” as the “type” attribute of a
// `<child>` element, or adding a bottom bar by specifying “bottom”.
//
// ## Accessibility
//
// `AdwToolbarView` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
ToolbarView :: struct {
	using _: gtk.Widget,
}

// A view container for [class@ViewSwitcher].
//
// `AdwViewStack` is a container which only shows one page at a time.
// It is typically used to hold an application's main views.
//
// It doesn't provide a way to transition between pages.
// Instead, a separate widget such as [class@ViewSwitcher],
// [class@InlineViewSwitcher] or [class@ViewSwitcherSidebar] can be used with
// `AdwViewStack` to provide this functionality.
//
// `AdwViewStack` pages can have a title, an icon, an attention request, and a
// numbered badge that [class@ViewSwitcher] will use to let users identify which
// page is which. Set them using the [property@ViewStackPage:title],
// [property@ViewStackPage:icon-name],
// [property@ViewStackPage:needs-attention], and
// [property@ViewStackPage:badge-number] properties.
//
// `AdwViewStack` pages can also be grouped into sections, using the
// [property@ViewStackPage:starts-section] and
// [property@ViewStackPage:section-title] properties. Currently, only
// [class@ViewSwitcherSidebar] displays groups.
//
// Unlike [class@Gtk.Stack], transitions between views can only be animated via
// a crossfade and size changes are always interpolated. Animations are disabled
// by default. Use [property@ViewStack:enable-transitions] to enable them.
//
// `AdwViewStack` maintains a [class@ViewStackPage] object for each added child,
// which holds additional per-child properties. You obtain the
// [class@ViewStackPage] for a child with [method@ViewStack.get_page] and you
// can obtain a [iface@Gtk.SelectionModel] containing all the pages with
// [method@ViewStack.get_pages].
//
// ## AdwViewStack as GtkBuildable
//
// To set child-specific properties in a .ui file, create
// [class@ViewStackPage] objects explicitly, and set the child widget as a
// property on it:
//
// ```xml
//   <object class="AdwViewStack" id="stack">
//     <child>
//       <object class="AdwViewStackPage">
//         <property name="name">overview</property>
//         <property name="title">Overview</property>
//         <property name="child">
//           <object class="AdwStatusPage">
//             <property name="title">Welcome!</property>
//           </object>
//         </property>
//       </object>
//     </child>
//   </object>
// ```
//
// ## CSS nodes
//
// `AdwViewStack` has a single CSS node named `stack`.
//
// ## Accessibility
//
// `AdwViewStack` uses the [enum@Gtk.AccessibleRole.tab-panel] for the stack
// pages which are the accessible parent objects of the child widgets.
// parent: Gtk.Widget
ViewStack :: struct {
	using _: gtk.Widget,
}

// An auxiliary class used by [class@ViewStack].
// parent: GObject.Object
ViewStackPage :: struct {
	using _: gobject.Object,
}

// An auxiliary class used by [class@ViewStack].
//
// See [property@ViewStack:pages].
// parent: GObject.Object
ViewStackPages :: struct {
	using _: gobject.Object,
}

// An adaptive view switcher.
//
// <picture>
//   <source srcset="view-switcher-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="view-switcher.png" alt="view-switcher">
// </picture>
//
// An adaptive view switcher designed to switch between multiple views
// contained in a [class@ViewStack] in a similar fashion to
// [class@Gtk.StackSwitcher].
//
// `AdwViewSwitcher` buttons always have an icon and a label. They can be
// displayed side by side, or icon on top of the label. This can be controlled
// via the [property@ViewSwitcher:policy] property.
//
// `AdwViewSwitcher` is intended to be used in a header bar together with
// [class@ViewSwitcherBar] at the bottom of the window, and a [class@Breakpoint]
// showing the view switcher bar on narrow sizes, while removing the view
// switcher from the header bar, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 550sp</condition>
//       <setter object="switcher_bar" property="reveal">True</setter>
//       <setter object="header_bar" property="title-widget"/>
//     </object>
//   </child>
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar" id="header_bar">
//           <property name="title-widget">
//             <object class="AdwViewSwitcher">
//               <property name="stack">stack</property>
//               <property name="policy">wide</property>
//             </object>
//           </property>
//         </object>
//       </child>
//       <property name="content">
//         <object class="AdwViewStack" id="stack"/>
//       </property>
//       <child type="bottom">
//         <object class="AdwViewSwitcherBar" id="switcher_bar">
//           <property name="stack">stack</property>
//         </object>
//       </child>
//     </object>
//   </property>
// </object>
// ```
//
// It's recommended to set [property@ViewSwitcher:policy] to
// [enum@Adw.ViewSwitcherPolicy.wide] in this case.
//
// You may have to adjust the breakpoint condition for your specific pages.
//
// ## CSS nodes
//
// `AdwViewSwitcher` has a single CSS node with name `viewswitcher`. It can have
// the style classes `.wide` and `.narrow`, matching its policy.
//
// ## Accessibility
//
// `AdwViewSwitcher` uses the [enum@Gtk.AccessibleRole.tab-list] role and the
// [enum@Gtk.AccessibleRole.tab] role for its buttons.
//
// See also: [class@ViewSwitcherBar], [class@InlineViewSwitcher],
// [class@ViewSwitcherSidebar].
// parent: Gtk.Widget
ViewSwitcher :: struct {
	using _: gtk.Widget,
}

// A view switcher action bar.
//
// <picture>
//   <source srcset="view-switcher-bar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="view-switcher-bar.png" alt="view-switcher-bar">
// </picture>
//
// An action bar letting you switch between multiple views contained in a
// [class@ViewStack], via an [class@ViewSwitcher]. It is designed to be put at
// the bottom of a window and to be revealed only on really narrow windows, e.g.
// on mobile phones. It can't be revealed if there are less than two pages.
//
// `AdwViewSwitcherBar` is intended to be used together with
// `AdwViewSwitcher` in a header bar, and a [class@Breakpoint] showing the view
// switcher bar on narrow sizes, while removing the view switcher from the
// header bar, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 550sp</condition>
//       <setter object="switcher_bar" property="reveal">True</setter>
//       <setter object="header_bar" property="title-widget"/>
//     </object>
//   </child>
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar" id="header_bar">
//           <property name="title-widget">
//             <object class="AdwViewSwitcher">
//               <property name="stack">stack</property>
//               <property name="policy">wide</property>
//             </object>
//           </property>
//         </object>
//       </child>
//       <property name="content">
//         <object class="AdwViewStack" id="stack"/>
//       </property>
//       <child type="bottom">
//         <object class="AdwViewSwitcherBar" id="switcher_bar">
//           <property name="stack">stack</property>
//         </object>
//       </child>
//     </object>
//   </property>
// </object>
// ```
//
// It's recommended to set [property@ViewSwitcher:policy] to
// [enum@Adw.ViewSwitcherPolicy.wide] in this case.
//
// You may have to adjust the breakpoint condition for your specific pages.
//
// ## CSS nodes
//
// `AdwViewSwitcherBar` has a single CSS node with name` viewswitcherbar`.
//
// See also: [class@ViewSwitcher], [class@InlineViewSwitcher],
// [class@ViewSwitcherSidebar].
// parent: Gtk.Widget
ViewSwitcherBar :: struct {
	using _: gtk.Widget,
}

// An adaptive sidebar that controls an [class@ViewStack].
//
// <picture>
//   <source srcset="view-switcher-sidebar-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="view-switcher-sidebar.png" alt="view-switcher-sidebar">
// </picture>
//
// `AdwViewSwitcherSidebar` is a view switcher implemented using a
// [class@Sidebar], in a similar fashion to [class@Gtk.StackSidebar].
//
// `AdwViewSwitcherSidebar` items have an icon, a label, as well as an unread
// dot or a badge.
//
// Unlike other switchers, `AdwViewSwitcherSidebar` supports grouping pages into
// sections, using the [property@ViewStackPage:starts-section] and
// [property@ViewStackPage:section-title] properties.
//
// Like [class@Sidebar], `AdwViewSwitcherSidebar` is adaptive and can behave as
// a sidebar or a page, via the [property@ViewSwitcherSidebar:mode] property.
//
// <picture>
//   <source srcset="view-switcher-sidebar-modes-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="view-switcher-sidebar-modes.png" alt="view-switcher-sidebar-modes">
// </picture>
//
// Connect to the [signal@ViewSwitcherSidebar::activated] signal to run code when
// an item has been activated. This can be used to toggle the visible pane when
// used in a split view.
//
// Like `AdwSidebar`, `AdwViewSwitcherSidebar` supports filtering items via the
// [property@ViewSwitcherSidebar:filter] property.
//
// Use [property@ViewSwitcherSidebar:placeholder] to provide an empty state
// widget. It will be shown when all items have been filtered out, or the
// sidebar has no items otherwise.
//
// Like `AdwSidebar`, `AdwViewSwitcherSidebar` supports prefix and suffix
// widgets via the [property@Sidebar:prefix] and [property@Sidebar:suffix]
// properties.
//
// ## CSS nodes
//
// `AdwViewSwitcherSidebar` has a single CSS node with name
// `view-switcher-sidebar`.
//
// See also: [class@ViewSwitcher], [class@ViewSwitcherBar],
// [class@InlineViewSwitcher].
// parent: Gtk.Widget
ViewSwitcherSidebar :: struct {
	using _: gtk.Widget,
}

// A view switcher title.
//
// <picture>
//   <source srcset="view-switcher-title-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="view-switcher-title.png" alt="view-switcher-title">
// </picture>
//
// A widget letting you switch between multiple views contained by a
// [class@ViewStack] via an [class@ViewSwitcher].
//
// It is designed to be used as the title widget of a [class@HeaderBar], and
// will display the window's title when the window is too narrow to fit the view
// switcher e.g. on mobile phones, or if there are less than two views.
//
// In order to center the title in narrow windows, the header bar should have
// [property@HeaderBar:centering-policy] set to
// [enum@Adw.CenteringPolicy.strict].
//
// `AdwViewSwitcherTitle` is intended to be used together with
// [class@ViewSwitcherBar].
//
// A common use case is to bind the [property@ViewSwitcherBar:reveal] property
// to [property@ViewSwitcherTitle:title-visible] to automatically reveal the
// view switcher bar when the title label is displayed in place of the view
// switcher, as follows:
//
// ```xml
// <object class="AdwWindow">
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar">
//           <property name="centering-policy">strict</property>
//           <property name="title-widget">
//             <object class="AdwViewSwitcherTitle" id="title">
//               <property name="stack">stack</property>
//             </object>
//           </property>
//         </object>
//       </child>
//       <property name="content">
//         <object class="AdwViewStack" id="stack"/>
//       </property>
//       <child type="bottom">
//         <object class="AdwViewSwitcherBar">
//           <property name="stack">stack</property>
//           <binding name="reveal">
//             <lookup name="title-visible">title</lookup>
//           </binding>
//         </object>
//       </child>
//     </object>
//   </property>
// </object>
// ```
//
// ## CSS nodes
//
// `AdwViewSwitcherTitle` has a single CSS node with name `viewswitchertitle`.
// parent: Gtk.Widget
ViewSwitcherTitle :: struct {
	using _: gtk.Widget,
}

// A freeform window.
//
// <picture>
//   <source srcset="window-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="window.png" alt="window">
// </picture>
//
// The `AdwWindow` widget is a subclass of [class@Gtk.Window] which has no
// titlebar area. Instead, [class@ToolbarView] can be used together with
// [class@HeaderBar] or [class@Gtk.HeaderBar] as follows:
//
// ```xml
// <object class="AdwWindow">
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar"/>
//       </child>
//       <property name="content">
//         <!-- put your content here -->
//       </property>
//     </object>
//   </property>
// </object>
// ```
//
// Using [property@Gtk.Window:titlebar] or [property@Gtk.Window:child]
// is not supported and will result in a crash. Use [property@Window:content]
// instead.
//
// ## Dialogs
//
// `AdwWindow` can contain [class@Dialog]. Use [method@Dialog.present] with the
// window or a widget within a window to show a dialog.
//
// ## Breakpoints
//
// `AdwWindow` can be used with [class@Breakpoint] the same way as
// [class@BreakpointBin]. Refer to that widget's documentation for details.
//
// Example:
//
// ```xml
// <object class="AdwWindow">
//   <property name="content">
//     <object class="AdwToolbarView">
//       <child type="top">
//         <object class="AdwHeaderBar"/>
//       </child>
//       <property name="content">
//         <!-- put your content here -->
//       </property>
//       <child type="bottom">
//         <object class="GtkActionBar" id="bottom_bar">
//           <property name="revealed">True</property>
//           <property name="visible">False</property>
//         </object>
//       </child>
//     </object>
//   </property>
//   <child>
//     <object class="AdwBreakpoint">
//       <condition>max-width: 500px</condition>
//       <setter object="bottom_bar" property="visible">True</setter>
//     </object>
//   </child>
// </object>
// ```
//
// When breakpoints are used, the minimum size must be larger than the smallest
// UI state. `AdwWindow` defaults to the minimum size of 360×200 px. If that's
// too small, set the [property@Gtk.Widget:width-request] and
// [property@Gtk.Widget:height-request] properties manually.
//
// ## Adaptive Preview
//
// `AdwWindow` has a debug tool called adaptive preview. It can be opened from
// GTK Inspector or by pressing <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>M</kbd>,
// and controlled via the [property@Window:adaptive-preview] property.
// parent: Gtk.Window
Window :: struct {
	using _: gtk.Window,
}

// A helper widget for setting a window's title and subtitle.
//
// <picture>
//   <source srcset="window-title-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="window-title.png" alt="window-title">
// </picture>
//
// `AdwWindowTitle` shows a title and subtitle. It's intended to be used as the
// title child of [class@Gtk.HeaderBar] or [class@HeaderBar].
//
// ## CSS nodes
//
// `AdwWindowTitle` has a single CSS node with name `windowtitle`.
// parent: Gtk.Widget
WindowTitle :: struct {
	using _: gtk.Widget,
}

// A box-like widget that can wrap into multiple lines.
//
// <picture>
//   <source srcset="wrap-box-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="wrap-box.png" alt="wrap-box">
// </picture>
//
// `AdwWrapBox` is similar to [class@Gtk.Box], but can wrap lines when the
// widgets cannot fit otherwise. Unlike [class@Gtk.FlowBox], the children aren't
// arranged into a grid and behave more like words in a wrapping label.
//
// Like `GtkBox`, `AdwWrapBox` is orientable and has spacing:
//
// - [property@WrapBox:child-spacing] between children in the same line;
// - [property@WrapBox:line-spacing] between lines.
//
// ::: note
//     Unlike `GtkBox`, `AdwWrapBox` cannot follow the CSS `border-spacing`
//     property.
//
// Use the [property@WrapBox:natural-line-length] property to determine the
// layout's natural size, e.g. when using it in a [class@Gtk.Popover].
//
// Normally, a horizontal `AdwWrapBox` wraps left to right and top to bottom
// for left-to-right languages. Both of these directions can be reversed, using
// the [property@WrapBox:pack-direction] and [property@WrapBox:wrap-reverse]
// properties. Additionally, the alignment of each line can be controlled with
// the [property@WrapBox:align] property.
//
// Lines can be justified using the [property@WrapBox:justify] property, filling
// the entire line by either increasing child size or spacing depending on the
// value. Set [property@WrapBox:justify-last-line] to justify the last line as
// well.
//
// By default, `AdwWrapBox` wraps as soon as the previous line cannot fit any
// more children without shrinking them past their natural size. Set
// [property@WrapBox:wrap-policy] to [enum@Adw.WrapPolicy.minimum] to only wrap
// once all the children in the previous line have been shrunk to their minimum
// size.
//
// To make each line take the same amount of space, set
// [property@WrapBox:line-homogeneous] to `TRUE`.
//
// Spacing and natural line length can scale with the text scale factor, use the
// [property@WrapBox:child-spacing-unit], [property@WrapBox:line-spacing-unit]
// and/or [property@WrapBox:natural-line-length-unit] properties to enable that
// behavior.
//
// See [class@WrapLayout].
//
// ## CSS nodes
//
// `AdwWrapBox` uses a single CSS node with name `wrap-box`.
//
// ## Accessibility
//
// `AdwWrapBox` uses the [enum@Gtk.AccessibleRole.group] role.
// parent: Gtk.Widget
WrapBox :: struct {
	using _: gtk.Widget,
}

// A box-like layout that can wrap into multiple lines.
//
// <picture>
//   <source srcset="wrap-box-dark.png" media="(prefers-color-scheme: dark)">
//   <img src="wrap-box.png" alt="wrap-box">
// </picture>
//
// `AdwWrapLayout` is similar to [class@Gtk.BoxLayout], but can wrap lines when
// the widgets cannot fit otherwise. Unlike [class@Gtk.FlowBox], the children
// aren't arranged into a grid and behave more like words in a wrapping label.
//
// Like `GtkBoxLayout`, `AdwWrapLayout` is orientable and has spacing:
//
// - [property@WrapLayout:child-spacing] between children in the same line;
// - [property@WrapLayout:line-spacing] between lines.
//
// ::: note
//     Unlike `GtkBoxLayout`, `AdwWrapLayout` cannot follow the CSS
//     `border-spacing` property.
//
// Use the [property@WrapLayout:natural-line-length] property to determine the
// layout's natural size, e.g. when using it in a [class@Gtk.Popover].
//
// Normally, a horizontal `AdwWrapLayout` wraps left to right and top to bottom
// for left-to-right languages. Both of these directions can be reversed, using
// the [property@WrapLayout:pack-direction] and
// [property@WrapLayout:wrap-reverse] properties. Additionally, the alignment
// of each line can be controlled with the [property@WrapLayout:align] property.
//
// Lines can be justified using the [property@WrapLayout:justify] property,
// filling the entire line by either increasing child size or spacing depending
// on the value. Set [property@WrapLayout:justify-last-line] to justify the last
// line as well.
//
// By default, `AdwWrapLayout` wraps as soon as the previous line cannot fit
// any more children without shrinking them past their natural size. Set
// [property@WrapLayout:wrap-policy] to [enum@Adw.WrapPolicy.minimum] to only
// wrap once all the children in the previous line have been shrunk to their
// minimum size.
//
// To make each line take the same amount of space, set
// [property@WrapLayout:line-homogeneous] to `TRUE`.
//
// Spacing and natural line length can scale with the text scale factor, use the
// [property@WrapLayout:child-spacing-unit],
// [property@WrapLayout:line-spacing-unit] and/or
// [property@WrapLayout:natural-line-length-unit] properties to enable that
// behavior.
//
// See [class@WrapBox].
// parent: Gtk.LayoutManager
WrapLayout :: struct {
	using _: gtk.LayoutManager,
}

// An interface for swipeable widgets.
//
// The `AdwSwipeable` interface is implemented by all swipeable widgets.
//
// See [class@SwipeTracker] for details about implementing it.
Swipeable :: struct {}

// Indicates an [class@Animation] with an infinite duration.
//
// This value is mostly used internally.
DURATION_INFINITE :: 4294967295
// Adwaita major version component (e.g. 1 if the version is 1.2.3).
MAJOR_VERSION :: 1
// Adwaita micro version component (e.g. 3 if the version is 1.2.3).
MICRO_VERSION :: 0
// Adwaita minor version component (e.g. 2 if the version is 1.2.3).
MINOR_VERSION :: 10
// Adwaita version, encoded as a string, useful for printing and
// concatenation.
VERSION_S :: "1.10.0"

foreign import lib "system:adwaita-1"

foreign lib {
	// Converts @self to a `GdkRGBA` representing its background color.
	//
	// The matching foreground color is white.
	@(link_name = "adw_accent_color_to_rgba")
	accent_color_to_rgba_c :: proc(self: AccentColor, rgba: ^gdk.RGBA) ---
	// Converts @self to a `GdkRGBA` representing its standalone color.
	//
	// It will typically be darker for light background, and lighter for dark
	// background, ensuring contrast.
	@(link_name = "adw_accent_color_to_standalone_rgba")
	accent_color_to_standalone_rgba_c :: proc(self: AccentColor, dark: b32, rgba: ^gdk.RGBA) ---
	// Creates a binding between a property on @source and a CSS class on @target.
	//
	// Whenever @source_property is changed the @target_css_class is toggled either
	// on or off on @target using the boolean value of @source_property.
	//
	// For instance:
	//
	// ```c
	// adw_bind_property_to_css_class (action, "active", widget, "active-widget", 0);
	// ```
	//
	// will result in the `active-widget` CSS class on the widget instance being
	// applied when `active` is `TRUE`, and `active-widget` being removed when
	// `active` is `FALSE`.
	//
	// The binding will automatically be removed when either the @source or @target
	// instances are finalized. To remove the binding without affecting the @source
	// or @target, call [method@GObject.Object.unref] on the returned binding. It is
	// recommended to only call [method@GObject.Object.unref] when it is clear that
	// both @source and @target will outlive the binding.
	//
	// This function is not thread safe. A source can have multiple bindings.
	//
	// See also: [func@Adw.bind_property_to_css_class_full].
	@(link_name = "adw_bind_property_to_css_class")
	bind_property_to_css_class :: proc(source: ^gobject.Object, source_property: cstring, target: ^gtk.Widget, target_css_class: cstring, flags: gobject.BindingFlags) -> ^CssClassBinding ---
	// Creates a binding between a property on @source and a CSS class on @target
	// with a custom mapping using closures.
	//
	// This function is the language bindings friendly version of
	// [func@Adw.bind_property_to_css_class_full].
	//
	// The binding will automatically be removed when either the @source or @target
	// instances are finalized. To remove the binding without affecting the @source
	// or @target, call [method@GObject.Object.unref] on the returned binding. It is
	// recommended to only call [method@GObject.Object.unref] when it is clear that
	// both @source and @target will outlive the binding.
	//
	// This function is not thread safe. A source can have multiple bindings.
	//
	// See also: [func@Adw.bind_property_to_css_class].
	@(link_name = "adw_bind_property_to_css_class_with_closures")
	bind_property_to_css_class_with_closures :: proc(source: ^gobject.Object, source_property: cstring, target: ^gtk.Widget, target_css_class: cstring, flags: gobject.BindingFlags, map_to_class: ^gobject.Closure, map_to_property: ^gobject.Closure) -> ^CssClassBinding ---
	// Parses a condition from a string.
	//
	// Length conditions are specified as `<type>: <value>[<unit>]`, where:
	//
	// - `<type>` can be `min-width`, `max-width`, `min-height` or `max-height`
	// - `<value>` is a fractional number
	// - `<unit>` can be `px`, `pt` or `sp`
	//
	// If the unit is omitted, `px` is assumed.
	//
	// See [ctor@BreakpointCondition.new_length].
	//
	// Examples:
	//
	// - `min-width: 500px`
	// - `min-height: 400pt`
	// - `max-width: 100sp`
	// - `max-height: 500`
	//
	// Ratio conditions are specified as `<type>: <width>[/<height>]`, where:
	//
	// - `<type>` can be `min-aspect-ratio` or `max-aspect-ratio`
	// - `<width>` and `<height>` are integer numbers
	//
	// See [ctor@BreakpointCondition.new_ratio].
	//
	// The ratio is represented as `<width>` divided by `<height>`.
	//
	// If `<height>` is omitted, it's assumed to be 1.
	//
	// Examples:
	//
	// - `min-aspect-ratio: 4/3`
	// - `max-aspect-ratio: 1`
	//
	// The logical operators `and`, `or` can be used to compose a complex condition
	// as follows:
	//
	// - `<condition> and <condition>`: the condition is true when both
	//   `<condition>`s are true, same as when using
	//   [ctor@BreakpointCondition.new_and]
	// - `<condition> or <condition>`: the condition is true when either of the
	//   `<condition>`s is true, same as when using
	//   [ctor@BreakpointCondition.new_or]
	//
	// Examples:
	//
	// - `min-width: 400px and max-aspect-ratio: 4/3`
	// - `max-width: 360sp or max-width: 360px`
	//
	// Conditions can be further nested using parentheses, for example:
	//
	// - `min-width: 400px and (max-aspect-ratio: 4/3 or max-height: 400px)`
	//
	// If parentheses are omitted, the first operator takes priority.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_parse")
	breakpoint_condition_parse :: proc(str: cstring) -> ^BreakpointCondition ---
	// Computes easing with @easing for @value.
	//
	// @value should generally be in the [0, 1] range.
	@(link_name = "adw_easing_ease")
	easing_ease :: proc(self: Easing, value: c.double) -> c.double ---
	// Checks whether animations are enabled for @widget.
	//
	// This should be used when implementing an animated widget to know whether to
	// animate it or not.
	@(link_name = "adw_get_enable_animations")
	get_enable_animations :: proc(widget: ^gtk.Widget) -> b32 ---
	// Returns the major version number of the Adwaita library.
	//
	// For example, in libadwaita version 1.2.3 this is 1.
	//
	// This function is in the library, so it represents the libadwaita library your
	// code is running against. Contrast with the [const@MAJOR_VERSION] constant,
	// which represents the major version of the libadwaita headers you have
	// included when compiling your code.
	@(link_name = "adw_get_major_version")
	get_major_version :: proc() -> c.uint ---
	// Returns the micro version number of the Adwaita library.
	//
	// For example, in libadwaita version 1.2.3 this is 3.
	//
	// This function is in the library, so it represents the libadwaita library your
	// code is running against. Contrast with the [const@MAJOR_VERSION] constant,
	// which represents the micro version of the libadwaita headers you have
	// included when compiling your code.
	@(link_name = "adw_get_micro_version")
	get_micro_version :: proc() -> c.uint ---
	// Returns the minor version number of the Adwaita library.
	//
	// For example, in libadwaita version 1.2.3 this is 2.
	//
	// This function is in the library, so it represents the libadwaita library your
	// code is running against. Contrast with the [const@MAJOR_VERSION] constant,
	// which represents the minor version of the libadwaita headers you have
	// included when compiling your code.
	@(link_name = "adw_get_minor_version")
	get_minor_version :: proc() -> c.uint ---
	// Initializes Libadwaita.
	//
	// This function can be used instead of [func@Gtk.init] as it initializes GTK
	// implicitly.
	//
	// There's no need to call this function if you're using [class@Application].
	//
	// If Libadwaita has already been initialized, the function will simply return.
	//
	// This makes sure translations, types, themes, and icons for the Adwaita
	// library are set up properly.
	@(link_name = "adw_init")
	init :: proc() ---
	// Use this function to check if libadwaita has been initialized with
	// [func@init].
	@(link_name = "adw_is_initialized")
	is_initialized :: proc() -> b32 ---
	// Converts @value from pixels to @unit.
	@(link_name = "adw_length_unit_from_px")
	length_unit_from_px :: proc(unit: LengthUnit, value: c.double, settings: ^gtk.Settings) -> c.double ---
	// Converts @value from @unit to pixels.
	@(link_name = "adw_length_unit_to_px")
	length_unit_to_px :: proc(unit: LengthUnit, value: c.double, settings: ^gtk.Settings) -> c.double ---
	// Computes the linear interpolation between @a and @b for @t.
	@(link_name = "adw_lerp")
	lerp :: proc(a: c.double, b: c.double, t: c.double) -> c.double ---
	// Adjusts @rgba to be suitable as a standalone color.
	//
	// It will typically be darker for light background, and lighter for dark
	// background, ensuring contrast.
	@(link_name = "adw_rgba_to_standalone")
	rgba_to_standalone_c :: proc(rgba: ^gdk.RGBA, dark: b32, standalone_rgba: ^gdk.RGBA) ---
	@(link_name = "adw_accent_color_get_type")
	accent_color_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_animation_state_get_type")
	animation_state_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_banner_button_style_get_type")
	banner_button_style_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_breakpoint_condition_length_type_get_type")
	breakpoint_condition_length_type_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_breakpoint_condition_ratio_type_get_type")
	breakpoint_condition_ratio_type_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_centering_policy_get_type")
	centering_policy_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_color_scheme_get_type")
	color_scheme_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_dialog_presentation_mode_get_type")
	dialog_presentation_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_easing_get_type")
	easing_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_flap_fold_policy_get_type")
	flap_fold_policy_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_flap_transition_type_get_type")
	flap_transition_type_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_fold_threshold_policy_get_type")
	fold_threshold_policy_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_inline_view_switcher_display_mode_get_type")
	inline_view_switcher_display_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_justify_mode_get_type")
	justify_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_leaflet_transition_type_get_type")
	leaflet_transition_type_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_length_unit_get_type")
	length_unit_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_navigation_direction_get_type")
	navigation_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_pack_direction_get_type")
	pack_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_response_appearance_get_type")
	response_appearance_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_sidebar_mode_get_type")
	sidebar_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_squeezer_transition_type_get_type")
	squeezer_transition_type_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_toast_priority_get_type")
	toast_priority_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_toolbar_style_get_type")
	toolbar_style_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_view_switcher_policy_get_type")
	view_switcher_policy_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_wrap_policy_get_type")
	wrap_policy_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_tab_view_shortcuts_get_type")
	tab_view_shortcuts_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_breakpoint_condition_get_type")
	breakpoint_condition_get_type :: proc() -> c.size_t ---
	// Creates a condition that triggers when @condition_1 and @condition_2 are both
	// true.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_new_and")
	breakpoint_condition_new_and :: proc(condition_1: ^BreakpointCondition, condition_2: ^BreakpointCondition) -> ^BreakpointCondition ---
	// Creates a condition that triggers on length changes.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_new_length")
	breakpoint_condition_new_length :: proc(type_: BreakpointConditionLengthType, value: c.double, unit: LengthUnit) -> ^BreakpointCondition ---
	// Creates a condition that triggers when either @condition_1 or @condition_2 is
	// true.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_new_or")
	breakpoint_condition_new_or :: proc(condition_1: ^BreakpointCondition, condition_2: ^BreakpointCondition) -> ^BreakpointCondition ---
	// Creates a condition that triggers on ratio changes.
	//
	// The ratio is represented as @width divided by @height.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_new_ratio")
	breakpoint_condition_new_ratio :: proc(type_: BreakpointConditionRatioType, width: c.int, height: c.int) -> ^BreakpointCondition ---
	// Copies @self.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_copy")
	breakpoint_condition_copy :: proc(self: ^BreakpointCondition) -> ^BreakpointCondition ---
	// Frees @self.
	@(link_name = "adw_breakpoint_condition_free")
	breakpoint_condition_free :: proc(self: ^BreakpointCondition) ---
	// Returns a textual representation of @self.
	//
	// The returned string can be parsed by [func@BreakpointCondition.parse].
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_condition_to_string")
	breakpoint_condition_to_string :: proc(self: ^BreakpointCondition) -> cstring ---
	@(link_name = "adw_spring_params_get_type")
	spring_params_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSpringParams` from @mass, @stiffness and @damping_ratio.
	//
	// The damping value is calculated from @damping_ratio and the other two
	// parameters.
	//
	// * If @damping_ratio is 0, the spring will not be damped and will oscillate
	//   endlessly.
	// * If @damping_ratio is between 0 and 1, the spring is underdamped and will
	//   always overshoot.
	// * If @damping_ratio is 1, the spring is critically damped and will reach its
	//   resting position the quickest way possible.
	// * If @damping_ratio is larger than 1, the spring is overdamped and will reach
	//   its resting position faster than it can complete an oscillation.
	//
	// [ctor@SpringParams.new_full] allows to pass a raw damping value instead.
	// return transfer: full, nullable: false
	@(link_name = "adw_spring_params_new")
	spring_params_new :: proc(damping_ratio: c.double, mass: c.double, stiffness: c.double) -> ^SpringParams ---
	// Creates a new `AdwSpringParams` from @mass, @stiffness and @damping.
	//
	// See [ctor@SpringParams.new] for a simplified constructor using damping ratio
	// instead of @damping.
	// return transfer: full, nullable: false
	@(link_name = "adw_spring_params_new_full")
	spring_params_new_full :: proc(damping: c.double, mass: c.double, stiffness: c.double) -> ^SpringParams ---
	// Gets the damping of @self.
	@(link_name = "adw_spring_params_get_damping")
	spring_params_get_damping :: proc(self: ^SpringParams) -> c.double ---
	// Gets the damping ratio of @self.
	@(link_name = "adw_spring_params_get_damping_ratio")
	spring_params_get_damping_ratio :: proc(self: ^SpringParams) -> c.double ---
	// Gets the mass of @self.
	@(link_name = "adw_spring_params_get_mass")
	spring_params_get_mass :: proc(self: ^SpringParams) -> c.double ---
	// Gets the stiffness of @self.
	@(link_name = "adw_spring_params_get_stiffness")
	spring_params_get_stiffness :: proc(self: ^SpringParams) -> c.double ---
	// Increases the reference count of @self.
	// return transfer: full, nullable: false
	@(link_name = "adw_spring_params_ref")
	spring_params_ref :: proc(self: ^SpringParams) -> ^SpringParams ---
	// Decreases the reference count of @self.
	//
	// If the last reference is dropped, the structure is freed.
	@(link_name = "adw_spring_params_unref")
	spring_params_unref :: proc(self: ^SpringParams) ---
	@(link_name = "adw_about_dialog_get_type")
	about_dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAboutDialog`.
	@(link_name = "adw_about_dialog_new")
	about_dialog_new :: proc() -> ^AboutDialog ---
	// Creates a new `AdwAboutDialog` using AppStream metadata.
	//
	// This automatically sets the following properties with the following AppStream
	// values:
	//
	// * [property@AboutDialog:application-icon] is set from the `<id>`
	// * [property@AboutDialog:application-name] is set from the `<name>`
	// * [property@AboutDialog:developer-name] is set from the `<name>` within
	//      `<developer>`
	// * [property@AboutDialog:version] is set from the version of the latest release
	// * [property@AboutDialog:website] is set from the `<url type="homepage">`
	// * [property@AboutDialog:support-url] is set from the `<url type="help">`
	// * [property@AboutDialog:issue-url] is set from the `<url type="bugtracker">`
	// * [property@AboutDialog:license-type] is set from the `<project_license>`.
	//     If the license type retrieved from AppStream is not listed in
	//     [enum@Gtk.License], it will be set to [enum@Gtk.License.custom].
	//
	// If @release_notes_version is not `NULL`,
	// [property@AboutDialog:release-notes-version] is set to match it, while
	// [property@AboutDialog:release-notes] is set from the AppStream release
	// description for that version.
	@(link_name = "adw_about_dialog_new_from_appdata")
	about_dialog_new_from_appdata :: proc(resource_path: cstring, release_notes_version: cstring) -> ^AboutDialog ---
	// Adds a section to the Acknowledgements page.
	//
	// This can be used to acknowledge additional people and organizations for their
	// non-development contributions - for example, backers in a crowdfunded
	// project.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:documenters]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_credit_section]
	@(link_name = "adw_about_dialog_add_acknowledgement_section")
	about_dialog_add_acknowledgement_section_c :: proc(self: ^AboutDialog, name: cstring, people: [^]cstring) ---
	// Adds an extra section to the Credits page.
	//
	// Extra sections are displayed below the standard categories.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:documenters]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_add_credit_section")
	about_dialog_add_credit_section_c :: proc(self: ^AboutDialog, name: cstring, people: [^]cstring) ---
	// Adds an extra section to the Legal page.
	//
	// Extra sections will be displayed below the application's own information.
	//
	// The parameters @copyright, @license_type and @license will be used to present
	// the it the same way as [property@AboutDialog:copyright],
	// [property@AboutDialog:license-type] and [property@AboutDialog:license] are
	// for the application's own information.
	//
	// See those properties for more details.
	//
	// This can be useful to attribute the application dependencies or data.
	//
	// Examples:
	//
	// ```c
	// adw_about_dialog_add_legal_section (ADW_ABOUT_DIALOG (about),
	//                                     _("Copyright and a known license"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_LGPL_2_1,
	//                                     NULL);
	//
	// adw_about_dialog_add_legal_section (ADW_ABOUT_DIALOG (about),
	//                                     _("Copyright and custom license"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_CUSTOM,
	//                                     "Custom license text");
	//
	// adw_about_dialog_add_legal_section (ADW_ABOUT_DIALOG (about),
	//                                     _("Copyright only"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_UNKNOWN,
	//                                     NULL);
	//
	// adw_about_dialog_add_legal_section (ADW_ABOUT_DIALOG (about),
	//                                     _("Custom license only"),
	//                                     NULL,
	//                                     GTK_LICENSE_CUSTOM,
	//                                     "Something completely custom here.");
	// ```
	@(link_name = "adw_about_dialog_add_legal_section")
	about_dialog_add_legal_section :: proc(self: ^AboutDialog, title: cstring, copyright: cstring, license_type: gtk.License, license: cstring) ---
	// Adds an extra link to the Details page.
	//
	// Extra links are displayed under the comment and website.
	//
	// Underlines in @title will be interpreted as indicating a mnemonic.
	//
	// See [property@AboutDialog:website].
	@(link_name = "adw_about_dialog_add_link")
	about_dialog_add_link :: proc(self: ^AboutDialog, title: cstring, url: cstring) ---
	// Adds another application to @self.
	//
	// The application will be displayed at the bottom of the main page, in a
	// separate section. Each added application will be presented as a row with
	// @title and @summary, as well as an icon with the name @appid. Clicking the
	// row will show @appid in the software center app.
	//
	// This can be used to link to your other applications if you have multiple.
	//
	// Example:
	//
	// ```c
	// adw_about_dialog_add_other_app (ADW_ABOUT_DIALOG (about),
	//                                 "org.gnome.Boxes",
	//                                 _("Boxes"),
	//                                 _("Virtualization made simple"));
	// ```
	@(link_name = "adw_about_dialog_add_other_app")
	about_dialog_add_other_app :: proc(self: ^AboutDialog, appid: cstring, name: cstring, summary: cstring) ---
	// Gets the AppStream metadata resource path for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_dialog_get_appdata_resource_path")
	about_dialog_get_appdata_resource_path :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the name of the application icon for @self.
	@(link_name = "adw_about_dialog_get_application_icon")
	about_dialog_get_application_icon :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the application name for @self.
	@(link_name = "adw_about_dialog_get_application_name")
	about_dialog_get_application_name :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the list of artists of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_dialog_get_artists")
	about_dialog_get_artists :: proc(self: ^AboutDialog) -> [^]cstring ---
	// Gets the comments about the application.
	@(link_name = "adw_about_dialog_get_comments")
	about_dialog_get_comments :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the copyright information for @self.
	@(link_name = "adw_about_dialog_get_copyright")
	about_dialog_get_copyright :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the debug information for @self.
	@(link_name = "adw_about_dialog_get_debug_info")
	about_dialog_get_debug_info :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the debug information filename for @self.
	@(link_name = "adw_about_dialog_get_debug_info_filename")
	about_dialog_get_debug_info_filename :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the list of designers of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_dialog_get_designers")
	about_dialog_get_designers :: proc(self: ^AboutDialog) -> [^]cstring ---
	// Gets the developer name for @self.
	@(link_name = "adw_about_dialog_get_developer_name")
	about_dialog_get_developer_name :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the list of developers of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_dialog_get_developers")
	about_dialog_get_developers :: proc(self: ^AboutDialog) -> [^]cstring ---
	// Gets the list of documenters of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_dialog_get_documenters")
	about_dialog_get_documenters :: proc(self: ^AboutDialog) -> [^]cstring ---
	// Gets the issue tracker URL for @self.
	@(link_name = "adw_about_dialog_get_issue_url")
	about_dialog_get_issue_url :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the license for @self.
	@(link_name = "adw_about_dialog_get_license")
	about_dialog_get_license :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the license type for @self.
	@(link_name = "adw_about_dialog_get_license_type")
	about_dialog_get_license_type :: proc(self: ^AboutDialog) -> gtk.License ---
	// Gets The other apps section title for @self.
	@(link_name = "adw_about_dialog_get_other_apps_title")
	about_dialog_get_other_apps_title :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the release notes for @self.
	@(link_name = "adw_about_dialog_get_release_notes")
	about_dialog_get_release_notes :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the version described by the application's release notes.
	@(link_name = "adw_about_dialog_get_release_notes_version")
	about_dialog_get_release_notes_version :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the URL of the support page for @self.
	@(link_name = "adw_about_dialog_get_support_url")
	about_dialog_get_support_url :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the translator credits string.
	@(link_name = "adw_about_dialog_get_translator_credits")
	about_dialog_get_translator_credits :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the version for @self.
	@(link_name = "adw_about_dialog_get_version")
	about_dialog_get_version :: proc(self: ^AboutDialog) -> cstring ---
	// Gets the application website URL for @self.
	@(link_name = "adw_about_dialog_get_website")
	about_dialog_get_website :: proc(self: ^AboutDialog) -> cstring ---
	// Sets the name of the application icon for @self.
	//
	// The icon is displayed at the top of the main page.
	@(link_name = "adw_about_dialog_set_application_icon")
	about_dialog_set_application_icon :: proc(self: ^AboutDialog, application_icon: cstring) ---
	// Sets the application name for @self.
	//
	// The name is displayed at the top of the main page.
	@(link_name = "adw_about_dialog_set_application_name")
	about_dialog_set_application_name :: proc(self: ^AboutDialog, application_name: cstring) ---
	// Sets the list of artists of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:documenters]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_credit_section]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_set_artists")
	about_dialog_set_artists_c :: proc(self: ^AboutDialog, artists: [^]cstring) ---
	// Sets the comments about the application.
	//
	// Comments will be shown on the Details page, above links.
	//
	// Unlike [property@Gtk.AboutDialog:comments], this string can be long and
	// detailed. It can also contain links and Pango markup.
	@(link_name = "adw_about_dialog_set_comments")
	about_dialog_set_comments :: proc(self: ^AboutDialog, comments: cstring) ---
	// Sets the copyright information for @self.
	//
	// This should be a short string of one or two lines, for example:
	// `© 2022 Example`.
	//
	// The copyright information will be displayed on the Legal page, before the
	// application license.
	//
	// [method@AboutDialog.add_legal_section] can be used to add copyright
	// information for the application dependencies or other components.
	@(link_name = "adw_about_dialog_set_copyright")
	about_dialog_set_copyright :: proc(self: ^AboutDialog, copyright: cstring) ---
	// Sets the debug information for @self.
	//
	// Debug information will be shown on the Troubleshooting page. It's intended
	// to be attached to issue reports when reporting issues against the
	// application.
	//
	// `AdwAboutDialog` provides a quick way to save debug information to a file.
	// When saving, [property@AboutDialog:debug-info-filename] would be used as
	// the suggested filename.
	//
	// Debug information cannot contain markup or links.
	@(link_name = "adw_about_dialog_set_debug_info")
	about_dialog_set_debug_info :: proc(self: ^AboutDialog, debug_info: cstring) ---
	// Sets the debug information filename for @self.
	//
	// It will be used as the suggested filename when saving debug information to a
	// file.
	//
	// See [property@AboutDialog:debug-info].
	@(link_name = "adw_about_dialog_set_debug_info_filename")
	about_dialog_set_debug_info_filename :: proc(self: ^AboutDialog, filename: cstring) ---
	// Sets the list of designers of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:documenters]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_credit_section]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_set_designers")
	about_dialog_set_designers_c :: proc(self: ^AboutDialog, designers: [^]cstring) ---
	// Sets the developer name for @self.
	//
	// The developer name is displayed on the main page, under the application name.
	//
	// If the application is developed by multiple people, the developer name can be
	// set to values like "AppName team", "AppName developers" or
	// "The AppName project", and the individual contributors can be listed on the
	// Credits page, with [property@AboutDialog:developers] and related properties.
	@(link_name = "adw_about_dialog_set_developer_name")
	about_dialog_set_developer_name :: proc(self: ^AboutDialog, developer_name: cstring) ---
	// Sets the list of developers of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:documenters]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_credit_section]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_set_developers")
	about_dialog_set_developers_c :: proc(self: ^AboutDialog, developers: [^]cstring) ---
	// Sets the list of documenters of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:translator-credits]
	// * [method@AboutDialog.add_credit_section]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_set_documenters")
	about_dialog_set_documenters_c :: proc(self: ^AboutDialog, documenters: [^]cstring) ---
	// Sets the issue tracker URL for @self.
	//
	// The issue tracker link is displayed on the main page.
	@(link_name = "adw_about_dialog_set_issue_url")
	about_dialog_set_issue_url :: proc(self: ^AboutDialog, issue_url: cstring) ---
	// Sets the license for @self.
	//
	// This can be used to set a custom text for the license if it can't be set via
	// [property@AboutDialog:license-type].
	//
	// When set, [property@AboutDialog:license-type] will be set to
	// [enum@Gtk.License.custom].
	//
	// The license text will be displayed on the Legal page, below the copyright
	// information.
	//
	// License text can contain Pango markup and links.
	//
	// [method@AboutDialog.add_legal_section] can be used to add license information
	// for the application dependencies or other components.
	@(link_name = "adw_about_dialog_set_license")
	about_dialog_set_license :: proc(self: ^AboutDialog, license: cstring) ---
	// Sets the license for @self from a list of known licenses.
	//
	// If the application's license is not in the list,
	// [property@AboutDialog:license] can be used instead. The license type will be
	// automatically set to [enum@Gtk.License.custom] in that case.
	//
	// If @license_type is [enum@Gtk.License.unknown], no information will be
	// displayed.
	//
	// If @license_type is different from [enum@Gtk.License.custom].
	// [property@AboutDialog:license] will be cleared out.
	//
	// The license description will be displayed on the Legal page, below the
	// copyright information.
	//
	// [method@AboutDialog.add_legal_section] can be used to add license information
	// for the application dependencies or other components.
	@(link_name = "adw_about_dialog_set_license_type")
	about_dialog_set_license_type :: proc(self: ^AboutDialog, license_type: gtk.License) ---
	// Sets the "Other apps" section title for @self.
	//
	// If not set, the section will say "Other Apps by (developer name)".
	//
	// See [method@AboutDialog.add_other_app].
	@(link_name = "adw_about_dialog_set_other_apps_title")
	about_dialog_set_other_apps_title :: proc(self: ^AboutDialog, title: cstring) ---
	// Sets the release notes for @self.
	//
	// Release notes are displayed on the the What's New page.
	//
	// Release notes are formatted the same way as
	// [AppStream descriptions](https://freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-description).
	//
	// The supported formatting options are:
	//
	// * Paragraph (`<p>`)
	// * Ordered list (`<ol>`), with list items (`<li>`)
	// * Unordered list (`<ul>`), with list items (`<li>`)
	//
	// Within paragraphs and list items, emphasis (`<em>`) and inline code
	// (`<code>`) text styles are supported. The emphasis is rendered in italic,
	// while inline code is shown in a monospaced font.
	//
	// Any text outside paragraphs or list items is ignored.
	//
	// Nested lists are not supported.
	//
	// `AdwAboutDialog` displays the version above the release notes. If set, the
	// [property@AboutDialog:release-notes-version] of the property will be used
	// as the version; otherwise, [property@AboutDialog:version] is used.
	@(link_name = "adw_about_dialog_set_release_notes")
	about_dialog_set_release_notes :: proc(self: ^AboutDialog, release_notes: cstring) ---
	// Sets the version described by the application's release notes.
	//
	// The release notes version is displayed on the What's New page, above the
	// release notes.
	//
	// If not set, [property@AboutDialog:version] will be used instead.
	//
	// For example, an application with the current version 2.0.2 might want to
	// keep the release notes from 2.0.0, and set the release notes version
	// accordingly.
	//
	// See [property@AboutDialog:release-notes].
	@(link_name = "adw_about_dialog_set_release_notes_version")
	about_dialog_set_release_notes_version :: proc(self: ^AboutDialog, version: cstring) ---
	// Sets the URL of the support page for @self.
	//
	// The support page link is displayed on the main page.
	@(link_name = "adw_about_dialog_set_support_url")
	about_dialog_set_support_url :: proc(self: ^AboutDialog, support_url: cstring) ---
	// Sets the translator credits string.
	//
	// It will be displayed on the Credits page.
	//
	// This string should be `"translator-credits"` or `"translator_credits"` and
	// should be marked as translatable.
	//
	// The string may contain email addresses and URLs, see the introduction for
	// more details. When there is more than one translator, they must be
	// separated by a newline in the same string.
	//
	// See also:
	//
	// * [property@AboutDialog:developers]
	// * [property@AboutDialog:designers]
	// * [property@AboutDialog:artists]
	// * [property@AboutDialog:documenters]
	// * [method@AboutDialog.add_credit_section]
	// * [method@AboutDialog.add_acknowledgement_section]
	@(link_name = "adw_about_dialog_set_translator_credits")
	about_dialog_set_translator_credits :: proc(self: ^AboutDialog, translator_credits: cstring) ---
	// Sets the version for @self.
	//
	// The version is displayed on the main page.
	//
	// If [property@AboutDialog:release-notes-version] is not set, the version will
	// also be displayed above the release notes on the What's New page.
	@(link_name = "adw_about_dialog_set_version")
	about_dialog_set_version :: proc(self: ^AboutDialog, version: cstring) ---
	// Sets the application website URL for @self.
	//
	// Website is displayed on the Details page, below comments, or on the main page
	// if the Details page doesn't have any other content.
	//
	// Applications can add other links below, see [method@AboutDialog.add_link].
	@(link_name = "adw_about_dialog_set_website")
	about_dialog_set_website :: proc(self: ^AboutDialog, website: cstring) ---
	@(link_name = "adw_about_window_get_type")
	about_window_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAboutWindow`.
	@(link_name = "adw_about_window_new")
	about_window_new :: proc() -> ^AboutWindow ---
	// Creates a new `AdwAboutWindow` using AppStream metadata.
	//
	// This automatically sets the following properties with the following AppStream
	// values:
	//
	// * [property@AboutWindow:application-icon] is set from the `<id>`
	// * [property@AboutWindow:application-name] is set from the `<name>`
	// * [property@AboutWindow:developer-name] is set from the `<name>` within
	//      `<developer>`
	// * [property@AboutWindow:version] is set from the version of the latest release
	// * [property@AboutWindow:website] is set from the `<url type="homepage">`
	// * [property@AboutWindow:support-url] is set from the `<url type="help">`
	// * [property@AboutWindow:issue-url] is set from the `<url type="bugtracker">`
	// * [property@AboutWindow:license-type] is set from the `<project_license>`.
	//     If the license type retrieved from AppStream is not listed in
	//     [enum@Gtk.License], it will be set to [enum@Gtk.License.custom].
	//
	// If @release_notes_version is not `NULL`,
	// [property@AboutWindow:release-notes-version] is set to match it, while
	// [property@AboutWindow:release-notes] is set from the AppStream release
	// description for that version.
	@(link_name = "adw_about_window_new_from_appdata")
	about_window_new_from_appdata :: proc(resource_path: cstring, release_notes_version: cstring) -> ^AboutWindow ---
	// Adds a section to the Acknowledgements page.
	//
	// This can be used to acknowledge additional people and organizations for their
	// non-development contributions - for example, backers in a crowdfunded
	// project.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:documenters]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_credit_section]
	@(link_name = "adw_about_window_add_acknowledgement_section")
	about_window_add_acknowledgement_section_c :: proc(self: ^AboutWindow, name: cstring, people: [^]cstring) ---
	// Adds an extra section to the Credits page.
	//
	// Extra sections are displayed below the standard categories.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:documenters]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_add_credit_section")
	about_window_add_credit_section_c :: proc(self: ^AboutWindow, name: cstring, people: [^]cstring) ---
	// Adds an extra section to the Legal page.
	//
	// Extra sections will be displayed below the application's own information.
	//
	// The parameters @copyright, @license_type and @license will be used to present
	// the it the same way as [property@AboutWindow:copyright],
	// [property@AboutWindow:license-type] and [property@AboutWindow:license] are
	// for the application's own information.
	//
	// See those properties for more details.
	//
	// This can be useful to attribute the application dependencies or data.
	//
	// Examples:
	//
	// ```c
	// adw_about_window_add_legal_section (ADW_ABOUT_WINDOW (about),
	//                                     _("Copyright and a known license"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_LGPL_2_1,
	//                                     NULL);
	//
	// adw_about_window_add_legal_section (ADW_ABOUT_WINDOW (about),
	//                                     _("Copyright and custom license"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_CUSTOM,
	//                                     "Custom license text");
	//
	// adw_about_window_add_legal_section (ADW_ABOUT_WINDOW (about),
	//                                     _("Copyright only"),
	//                                     "© 2022 Example",
	//                                     GTK_LICENSE_UNKNOWN,
	//                                     NULL);
	//
	// adw_about_window_add_legal_section (ADW_ABOUT_WINDOW (about),
	//                                     _("Custom license only"),
	//                                     NULL,
	//                                     GTK_LICENSE_CUSTOM,
	//                                     "Something completely custom here.");
	// ```
	@(link_name = "adw_about_window_add_legal_section")
	about_window_add_legal_section :: proc(self: ^AboutWindow, title: cstring, copyright: cstring, license_type: gtk.License, license: cstring) ---
	// Adds an extra link to the Details page.
	//
	// Extra links are displayed under the comment and website.
	//
	// Underlines in @title will be interpreted as indicating a mnemonic.
	//
	// See [property@AboutWindow:website].
	@(link_name = "adw_about_window_add_link")
	about_window_add_link :: proc(self: ^AboutWindow, title: cstring, url: cstring) ---
	// Gets the name of the application icon for @self.
	@(link_name = "adw_about_window_get_application_icon")
	about_window_get_application_icon :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the application name for @self.
	@(link_name = "adw_about_window_get_application_name")
	about_window_get_application_name :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the list of artists of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_window_get_artists")
	about_window_get_artists :: proc(self: ^AboutWindow) -> [^]cstring ---
	// Gets the comments about the application.
	@(link_name = "adw_about_window_get_comments")
	about_window_get_comments :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the copyright information for @self.
	@(link_name = "adw_about_window_get_copyright")
	about_window_get_copyright :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the debug information for @self.
	@(link_name = "adw_about_window_get_debug_info")
	about_window_get_debug_info :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the debug information filename for @self.
	@(link_name = "adw_about_window_get_debug_info_filename")
	about_window_get_debug_info_filename :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the list of designers of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_window_get_designers")
	about_window_get_designers :: proc(self: ^AboutWindow) -> [^]cstring ---
	// Gets the developer name for @self.
	@(link_name = "adw_about_window_get_developer_name")
	about_window_get_developer_name :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the list of developers of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_window_get_developers")
	about_window_get_developers :: proc(self: ^AboutWindow) -> [^]cstring ---
	// Gets the list of documenters of the application.
	// return transfer: none, nullable: true
	@(link_name = "adw_about_window_get_documenters")
	about_window_get_documenters :: proc(self: ^AboutWindow) -> [^]cstring ---
	// Gets the issue tracker URL for @self.
	@(link_name = "adw_about_window_get_issue_url")
	about_window_get_issue_url :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the license for @self.
	@(link_name = "adw_about_window_get_license")
	about_window_get_license :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the license type for @self.
	@(link_name = "adw_about_window_get_license_type")
	about_window_get_license_type :: proc(self: ^AboutWindow) -> gtk.License ---
	// Gets the release notes for @self.
	@(link_name = "adw_about_window_get_release_notes")
	about_window_get_release_notes :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the version described by the application's release notes.
	@(link_name = "adw_about_window_get_release_notes_version")
	about_window_get_release_notes_version :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the URL of the support page for @self.
	@(link_name = "adw_about_window_get_support_url")
	about_window_get_support_url :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the translator credits string.
	@(link_name = "adw_about_window_get_translator_credits")
	about_window_get_translator_credits :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the version for @self.
	@(link_name = "adw_about_window_get_version")
	about_window_get_version :: proc(self: ^AboutWindow) -> cstring ---
	// Gets the application website URL for @self.
	@(link_name = "adw_about_window_get_website")
	about_window_get_website :: proc(self: ^AboutWindow) -> cstring ---
	// Sets the name of the application icon for @self.
	//
	// The icon is displayed at the top of the main page.
	@(link_name = "adw_about_window_set_application_icon")
	about_window_set_application_icon :: proc(self: ^AboutWindow, application_icon: cstring) ---
	// Sets the application name for @self.
	//
	// The name is displayed at the top of the main page.
	@(link_name = "adw_about_window_set_application_name")
	about_window_set_application_name :: proc(self: ^AboutWindow, application_name: cstring) ---
	// Sets the list of artists of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:documenters]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_credit_section]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_set_artists")
	about_window_set_artists_c :: proc(self: ^AboutWindow, artists: [^]cstring) ---
	// Sets the comments about the application.
	//
	// Comments will be shown on the Details page, above links.
	//
	// Unlike [property@Gtk.AboutDialog:comments], this string can be long and
	// detailed. It can also contain links and Pango markup.
	@(link_name = "adw_about_window_set_comments")
	about_window_set_comments :: proc(self: ^AboutWindow, comments: cstring) ---
	// Sets the copyright information for @self.
	//
	// This should be a short string of one or two lines, for example:
	// `© 2022 Example`.
	//
	// The copyright information will be displayed on the Legal page, before the
	// application license.
	//
	// [method@AboutWindow.add_legal_section] can be used to add copyright
	// information for the application dependencies or other components.
	@(link_name = "adw_about_window_set_copyright")
	about_window_set_copyright :: proc(self: ^AboutWindow, copyright: cstring) ---
	// Sets the debug information for @self.
	//
	// Debug information will be shown on the Troubleshooting page. It's intended
	// to be attached to issue reports when reporting issues against the
	// application.
	//
	// `AdwAboutWindow` provides a quick way to save debug information to a file.
	// When saving, [property@AboutWindow:debug-info-filename] would be used as
	// the suggested filename.
	//
	// Debug information cannot contain markup or links.
	@(link_name = "adw_about_window_set_debug_info")
	about_window_set_debug_info :: proc(self: ^AboutWindow, debug_info: cstring) ---
	// Sets the debug information filename for @self.
	//
	// It will be used as the suggested filename when saving debug information to a
	// file.
	//
	// See [property@AboutWindow:debug-info].
	@(link_name = "adw_about_window_set_debug_info_filename")
	about_window_set_debug_info_filename :: proc(self: ^AboutWindow, filename: cstring) ---
	// Sets the list of designers of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:documenters]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_credit_section]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_set_designers")
	about_window_set_designers_c :: proc(self: ^AboutWindow, designers: [^]cstring) ---
	// Sets the developer name for @self.
	//
	// The developer name is displayed on the main page, under the application name.
	//
	// If the application is developed by multiple people, the developer name can be
	// set to values like "AppName team", "AppName developers" or
	// "The AppName project", and the individual contributors can be listed on the
	// Credits page, with [property@AboutWindow:developers] and related properties.
	@(link_name = "adw_about_window_set_developer_name")
	about_window_set_developer_name :: proc(self: ^AboutWindow, developer_name: cstring) ---
	// Sets the list of developers of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:documenters]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_credit_section]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_set_developers")
	about_window_set_developers_c :: proc(self: ^AboutWindow, developers: [^]cstring) ---
	// Sets the list of documenters of the application.
	//
	// It will be displayed on the Credits page.
	//
	// Each name may contain email addresses and URLs, see the introduction for more
	// details.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:translator-credits]
	// * [method@AboutWindow.add_credit_section]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_set_documenters")
	about_window_set_documenters_c :: proc(self: ^AboutWindow, documenters: [^]cstring) ---
	// Sets the issue tracker URL for @self.
	//
	// The issue tracker link is displayed on the main page.
	@(link_name = "adw_about_window_set_issue_url")
	about_window_set_issue_url :: proc(self: ^AboutWindow, issue_url: cstring) ---
	// Sets the license for @self.
	//
	// This can be used to set a custom text for the license if it can't be set via
	// [property@AboutWindow:license-type].
	//
	// When set, [property@AboutWindow:license-type] will be set to
	// [enum@Gtk.License.custom].
	//
	// The license text will be displayed on the Legal page, below the copyright
	// information.
	//
	// License text can contain Pango markup and links.
	//
	// [method@AboutWindow.add_legal_section] can be used to add license information
	// for the application dependencies or other components.
	@(link_name = "adw_about_window_set_license")
	about_window_set_license :: proc(self: ^AboutWindow, license: cstring) ---
	// Sets the license for @self from a list of known licenses.
	//
	// If the application's license is not in the list,
	// [property@AboutWindow:license] can be used instead. The license type will be
	// automatically set to [enum@Gtk.License.custom] in that case.
	//
	// If @license_type is [enum@Gtk.License.unknown], no information will be displayed.
	//
	// If @license_type is different from [enum@Gtk.License.custom].
	// [property@AboutWindow:license] will be cleared out.
	//
	// The license description will be displayed on the Legal page, below the
	// copyright information.
	//
	// [method@AboutWindow.add_legal_section] can be used to add license information
	// for the application dependencies or other components.
	@(link_name = "adw_about_window_set_license_type")
	about_window_set_license_type :: proc(self: ^AboutWindow, license_type: gtk.License) ---
	// Sets the release notes for @self.
	//
	// Release notes are displayed on the the What's New page.
	//
	// Release notes are formatted the same way as
	// [AppStream descriptions](https://freedesktop.org/software/appstream/docs/chap-Metadata.html#tag-description).
	//
	// The supported formatting options are:
	//
	// * Paragraph (`<p>`)
	// * Ordered list (`<ol>`), with list items (`<li>`)
	// * Unordered list (`<ul>`), with list items (`<li>`)
	//
	// Within paragraphs and list items, emphasis (`<em>`) and inline code
	// (`<code>`) text styles are supported. The emphasis is rendered in italic,
	// while inline code is shown in a monospaced font.
	//
	// Any text outside paragraphs or list items is ignored.
	//
	// Nested lists are not supported.
	//
	// `AdwAboutWindow` displays the version above the release notes. If set, the
	// [property@AboutWindow:release-notes-version] of the property will be used
	// as the version; otherwise, [property@AboutWindow:version] is used.
	@(link_name = "adw_about_window_set_release_notes")
	about_window_set_release_notes :: proc(self: ^AboutWindow, release_notes: cstring) ---
	// Sets the version described by the application's release notes.
	//
	// The release notes version is displayed on the What's New page, above the
	// release notes.
	//
	// If not set, [property@AboutWindow:version] will be used instead.
	//
	// For example, an application with the current version 2.0.2 might want to
	// keep the release notes from 2.0.0, and set the release notes version
	// accordingly.
	//
	// See [property@AboutWindow:release-notes].
	@(link_name = "adw_about_window_set_release_notes_version")
	about_window_set_release_notes_version :: proc(self: ^AboutWindow, version: cstring) ---
	// Sets the URL of the support page for @self.
	//
	// The support page link is displayed on the main page.
	@(link_name = "adw_about_window_set_support_url")
	about_window_set_support_url :: proc(self: ^AboutWindow, support_url: cstring) ---
	// Sets the translator credits string.
	//
	// It will be displayed on the Credits page.
	//
	// This string should be `"translator-credits"` or `"translator_credits"` and
	// should be marked as translatable.
	//
	// The string may contain email addresses and URLs, see the introduction for
	// more details. When there is more than one translator, they must be
	// separated by a newline in the same string.
	//
	// See also:
	//
	// * [property@AboutWindow:developers]
	// * [property@AboutWindow:designers]
	// * [property@AboutWindow:artists]
	// * [property@AboutWindow:documenters]
	// * [method@AboutWindow.add_credit_section]
	// * [method@AboutWindow.add_acknowledgement_section]
	@(link_name = "adw_about_window_set_translator_credits")
	about_window_set_translator_credits :: proc(self: ^AboutWindow, translator_credits: cstring) ---
	// Sets the version for @self.
	//
	// The version is displayed on the main page.
	//
	// If [property@AboutWindow:release-notes-version] is not set, the version will
	// also be displayed above the release notes on the What's New page.
	@(link_name = "adw_about_window_set_version")
	about_window_set_version :: proc(self: ^AboutWindow, version: cstring) ---
	// Sets the application website URL for @self.
	//
	// Website is displayed on the Details page, below comments, or on the main page
	// if the Details page doesn't have any other content.
	//
	// Applications can add other links below, see [method@AboutWindow.add_link].
	@(link_name = "adw_about_window_set_website")
	about_window_set_website :: proc(self: ^AboutWindow, website: cstring) ---
	@(link_name = "adw_action_row_get_type")
	action_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwActionRow`.
	@(link_name = "adw_action_row_new")
	action_row_new :: proc() -> ^ActionRow ---
	// Activates @self.
	@(link_name = "adw_action_row_activate")
	action_row_activate :: proc(self: ^ActionRow) ---
	// Adds a prefix widget to @self.
	@(link_name = "adw_action_row_add_prefix")
	action_row_add_prefix :: proc(self: ^ActionRow, widget: ^gtk.Widget) ---
	// Adds a suffix widget to @self.
	@(link_name = "adw_action_row_add_suffix")
	action_row_add_suffix :: proc(self: ^ActionRow, widget: ^gtk.Widget) ---
	// Gets the widget activated when @self is activated.
	// return transfer: none, nullable: true
	@(link_name = "adw_action_row_get_activatable_widget")
	action_row_get_activatable_widget :: proc(self: ^ActionRow) -> ^gtk.Widget ---
	// Gets the icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_action_row_get_icon_name")
	action_row_get_icon_name :: proc(self: ^ActionRow) -> cstring ---
	// Gets the subtitle for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_action_row_get_subtitle")
	action_row_get_subtitle :: proc(self: ^ActionRow) -> cstring ---
	// Gets the number of lines at the end of which the subtitle label will be
	// ellipsized.
	@(link_name = "adw_action_row_get_subtitle_lines")
	action_row_get_subtitle_lines :: proc(self: ^ActionRow) -> c.int ---
	// Gets whether the user can copy the subtitle from the label
	@(link_name = "adw_action_row_get_subtitle_selectable")
	action_row_get_subtitle_selectable :: proc(self: ^ActionRow) -> b32 ---
	// Gets the number of lines at the end of which the title label will be
	// ellipsized.
	@(link_name = "adw_action_row_get_title_lines")
	action_row_get_title_lines :: proc(self: ^ActionRow) -> c.int ---
	// Removes a child from @self.
	@(link_name = "adw_action_row_remove")
	action_row_remove :: proc(self: ^ActionRow, widget: ^gtk.Widget) ---
	// Sets the widget to activate when @self is activated.
	//
	// The row can be activated either by clicking on it, calling
	// [method@ActionRow.activate], or via mnemonics in the title.
	// See the [property@PreferencesRow:use-underline] property to enable mnemonics.
	//
	// The target widget will be activated by emitting the
	// [signal@Gtk.Widget::mnemonic-activate] signal on it.
	@(link_name = "adw_action_row_set_activatable_widget")
	action_row_set_activatable_widget :: proc(self: ^ActionRow, widget: ^gtk.Widget) ---
	// Sets the icon name for @self.
	@(link_name = "adw_action_row_set_icon_name")
	action_row_set_icon_name :: proc(self: ^ActionRow, icon_name: cstring) ---
	// Sets the subtitle for @self.
	//
	// The subtitle is interpreted as Pango markup unless
	// [property@PreferencesRow:use-markup] is set to `FALSE`.
	@(link_name = "adw_action_row_set_subtitle")
	action_row_set_subtitle :: proc(self: ^ActionRow, subtitle: cstring) ---
	// Sets the number of lines at the end of which the subtitle label will be
	// ellipsized.
	//
	// If the value is 0, the number of lines won't be limited.
	@(link_name = "adw_action_row_set_subtitle_lines")
	action_row_set_subtitle_lines :: proc(self: ^ActionRow, subtitle_lines: c.int) ---
	// Sets whether the user can copy the subtitle from the label
	//
	// See also [property@Gtk.Label:selectable].
	@(link_name = "adw_action_row_set_subtitle_selectable")
	action_row_set_subtitle_selectable :: proc(self: ^ActionRow, subtitle_selectable: b32) ---
	// Sets the number of lines at the end of which the title label will be
	// ellipsized.
	//
	// If the value is 0, the number of lines won't be limited.
	@(link_name = "adw_action_row_set_title_lines")
	action_row_set_title_lines :: proc(self: ^ActionRow, title_lines: c.int) ---
	@(link_name = "adw_alert_dialog_get_type")
	alert_dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAlertDialog`.
	//
	// @heading and @body can be set to `NULL`. This can be useful if they need to
	// be formatted or use markup. In that case, set them to `NULL` and call
	// [method@AlertDialog.format_body] or similar methods afterwards:
	//
	// ```c
	// AdwDialog *dialog;
	//
	// dialog = adw_alert_dialog_new (_("Replace File?"), NULL);
	// adw_alert_dialog_format_body (ADW_ALERT_DIALOG (dialog),
	//                               _("A file named “%s” already exists.  Do you want to replace it?"),
	//                               filename);
	// ```
	@(link_name = "adw_alert_dialog_new")
	alert_dialog_new :: proc(heading: cstring, body: cstring) -> ^AlertDialog ---
	// Adds a response with @id and @label to @self.
	//
	// Responses are represented as buttons in the dialog.
	//
	// Response ID must be unique. It will be used in [signal@AlertDialog::response]
	// to tell which response had been activated, as well as to inspect and modify
	// the response later.
	//
	// An embedded underline in @label indicates a mnemonic.
	//
	// [method@AlertDialog.set_response_label] can be used to change the response
	// label after it had been added.
	//
	// [method@AlertDialog.set_response_enabled] and
	// [method@AlertDialog.set_response_appearance] can be used to customize the
	// responses further.
	@(link_name = "adw_alert_dialog_add_response")
	alert_dialog_add_response :: proc(self: ^AlertDialog, id: cstring, label: cstring) ---
	// This function shows @self to the user.
	//
	// If the window is an [class@Window] or [class@ApplicationWindow], the dialog
	// will be shown within it. Otherwise, it will be a separate window.
	@(link_name = "adw_alert_dialog_choose")
	alert_dialog_choose :: proc(self: ^AlertDialog, parent: ^gtk.Widget, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes the [method@AlertDialog.choose] call and returns the response ID.
	@(link_name = "adw_alert_dialog_choose_finish")
	alert_dialog_choose_finish :: proc(self: ^AlertDialog, result: ^gio.AsyncResult) -> cstring ---
	// Gets the body text of @self.
	@(link_name = "adw_alert_dialog_get_body")
	alert_dialog_get_body :: proc(self: ^AlertDialog) -> cstring ---
	// Gets whether the body text of @self includes Pango markup.
	@(link_name = "adw_alert_dialog_get_body_use_markup")
	alert_dialog_get_body_use_markup :: proc(self: ^AlertDialog) -> b32 ---
	// Gets the ID of the close response of @self.
	@(link_name = "adw_alert_dialog_get_close_response")
	alert_dialog_get_close_response :: proc(self: ^AlertDialog) -> cstring ---
	// Gets the ID of the default response of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_alert_dialog_get_default_response")
	alert_dialog_get_default_response :: proc(self: ^AlertDialog) -> cstring ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_alert_dialog_get_extra_child")
	alert_dialog_get_extra_child :: proc(self: ^AlertDialog) -> ^gtk.Widget ---
	// Gets the heading of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_alert_dialog_get_heading")
	alert_dialog_get_heading :: proc(self: ^AlertDialog) -> cstring ---
	// Gets whether the heading of @self includes Pango markup.
	@(link_name = "adw_alert_dialog_get_heading_use_markup")
	alert_dialog_get_heading_use_markup :: proc(self: ^AlertDialog) -> b32 ---
	// Gets whether @self prefers horizontal button layout.
	@(link_name = "adw_alert_dialog_get_prefer_wide_layout")
	alert_dialog_get_prefer_wide_layout :: proc(self: ^AlertDialog) -> b32 ---
	// Gets the appearance of @response.
	//
	// See [method@AlertDialog.set_response_appearance].
	@(link_name = "adw_alert_dialog_get_response_appearance")
	alert_dialog_get_response_appearance :: proc(self: ^AlertDialog, response: cstring) -> ResponseAppearance ---
	// Gets whether @response is enabled.
	//
	// See [method@AlertDialog.set_response_enabled].
	@(link_name = "adw_alert_dialog_get_response_enabled")
	alert_dialog_get_response_enabled :: proc(self: ^AlertDialog, response: cstring) -> b32 ---
	// Gets the label of @response.
	//
	// See [method@AlertDialog.set_response_label].
	@(link_name = "adw_alert_dialog_get_response_label")
	alert_dialog_get_response_label :: proc(self: ^AlertDialog, response: cstring) -> cstring ---
	// Gets whether @self has a response with the ID @response.
	@(link_name = "adw_alert_dialog_has_response")
	alert_dialog_has_response :: proc(self: ^AlertDialog, response: cstring) -> b32 ---
	// Removes a response from @self.
	@(link_name = "adw_alert_dialog_remove_response")
	alert_dialog_remove_response :: proc(self: ^AlertDialog, id: cstring) ---
	// Sets the body text of @self.
	@(link_name = "adw_alert_dialog_set_body")
	alert_dialog_set_body :: proc(self: ^AlertDialog, body: cstring) ---
	// Sets whether the body text of @self includes Pango markup.
	//
	// See [func@Pango.parse_markup].
	@(link_name = "adw_alert_dialog_set_body_use_markup")
	alert_dialog_set_body_use_markup :: proc(self: ^AlertDialog, use_markup: b32) ---
	// Sets the ID of the close response of @self.
	//
	// It will be passed to [signal@AlertDialog::response] if the dialog is closed
	// by pressing <kbd>Escape</kbd> or with a system action.
	//
	// It doesn't have to correspond to any of the responses in the dialog.
	//
	// The default close response is `close`.
	@(link_name = "adw_alert_dialog_set_close_response")
	alert_dialog_set_close_response :: proc(self: ^AlertDialog, response: cstring) ---
	// Sets the ID of the default response of @self.
	//
	// The button corresponding to this response will be set as the default widget
	// of @self.
	//
	// If not set, the default widget will not be set, and the last added response
	// will be focused by default.
	//
	// See [property@Dialog:default-widget].
	@(link_name = "adw_alert_dialog_set_default_response")
	alert_dialog_set_default_response :: proc(self: ^AlertDialog, response: cstring) ---
	// Sets the child widget of @self.
	//
	// The child widget is displayed below the heading and body.
	@(link_name = "adw_alert_dialog_set_extra_child")
	alert_dialog_set_extra_child :: proc(self: ^AlertDialog, child: ^gtk.Widget) ---
	// Sets the heading of @self.
	@(link_name = "adw_alert_dialog_set_heading")
	alert_dialog_set_heading :: proc(self: ^AlertDialog, heading: cstring) ---
	// Sets whether the heading of @self includes Pango markup.
	//
	// See [func@Pango.parse_markup].
	@(link_name = "adw_alert_dialog_set_heading_use_markup")
	alert_dialog_set_heading_use_markup :: proc(self: ^AlertDialog, use_markup: b32) ---
	// Whether to prefer horizontal button layout.
	//
	// `AdwAlertDialog` can present buttons horizontally or vertically depending
	// on available space, how many buttons there are and how wide they are.
	//
	// By default it will prefer to stack buttons vertically at medium sizes.
	//
	// Set to `TRUE` to prefer horizontal layout in these cases instead. This will
	// make the dialog slightly wider as well.
	//
	// Vertical layout may still be used if the dialog would get too wide
	// otherwise.
	//
	// Does nothing with just one button, or when the buttons are already
	// horizontal.
	@(link_name = "adw_alert_dialog_set_prefer_wide_layout")
	alert_dialog_set_prefer_wide_layout :: proc(self: ^AlertDialog, prefer_wide_layout: b32) ---
	// Sets the appearance for @response.
	//
	// <picture>
	//   <source srcset="alert-dialog-appearance-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="alert-dialog-appearance.png" alt="alert-dialog-appearance">
	// </picture>
	//
	// Use [enum@Adw.ResponseAppearance.suggested] to mark important responses such
	// as the affirmative action, like the Save button in the example.
	//
	// Use [enum@Adw.ResponseAppearance.destructive] to draw attention to the
	// potentially damaging consequences of using @response. This appearance acts as
	// a warning to the user. The Discard button in the example is using this
	// appearance.
	//
	// The default appearance is [enum@Adw.ResponseAppearance.default].
	//
	// Negative responses like Cancel or Close should use the default appearance.
	@(link_name = "adw_alert_dialog_set_response_appearance")
	alert_dialog_set_response_appearance :: proc(self: ^AlertDialog, response: cstring, appearance: ResponseAppearance) ---
	// Sets whether @response is enabled.
	//
	// If @response is not enabled, the corresponding button will have
	// [property@Gtk.Widget:sensitive] set to `FALSE` and it can't be activated as
	// a default response.
	//
	// @response can still be used as [property@AlertDialog:close-response] while
	// it's not enabled.
	//
	// Responses are enabled by default.
	@(link_name = "adw_alert_dialog_set_response_enabled")
	alert_dialog_set_response_enabled :: proc(self: ^AlertDialog, response: cstring, enabled: b32) ---
	// Sets the label of @response to @label.
	//
	// Labels are displayed on the dialog buttons. An embedded underline in @label
	// indicates a mnemonic.
	@(link_name = "adw_alert_dialog_set_response_label")
	alert_dialog_set_response_label :: proc(self: ^AlertDialog, response: cstring, label: cstring) ---
	@(link_name = "adw_animation_get_type")
	animation_get_type :: proc() -> c.size_t ---
	// Gets whether @self should be skipped when animations are globally disabled.
	@(link_name = "adw_animation_get_follow_enable_animations_setting")
	animation_get_follow_enable_animations_setting :: proc(self: ^Animation) -> b32 ---
	// Gets the current value of @self.
	//
	// The state indicates whether @self is currently playing, paused, finished or
	// hasn't been started yet.
	@(link_name = "adw_animation_get_state")
	animation_get_state :: proc(self: ^Animation) -> AnimationState ---
	// Gets the target @self animates.
	@(link_name = "adw_animation_get_target")
	animation_get_target :: proc(self: ^Animation) -> ^AnimationTarget ---
	// Gets the current value of @self.
	@(link_name = "adw_animation_get_value")
	animation_get_value :: proc(self: ^Animation) -> c.double ---
	// Gets the widget @self was created for.
	//
	// It provides the frame clock for the animation. It's not strictly necessary
	// for this widget to be same as the one being animated.
	//
	// The widget must be mapped in order for the animation to work. If it's not
	// mapped, or if it gets unmapped during an ongoing animation, the animation
	// will be automatically skipped.
	@(link_name = "adw_animation_get_widget")
	animation_get_widget :: proc(self: ^Animation) -> ^gtk.Widget ---
	// Pauses a playing animation for @self.
	//
	// Does nothing if the current state of @self isn't
	// [enum@Adw.AnimationState.playing].
	//
	// Sets [property@Animation:state] to [enum@Adw.AnimationState.paused].
	@(link_name = "adw_animation_pause")
	animation_pause :: proc(self: ^Animation) ---
	// Starts the animation for @self.
	//
	// If the animation is playing, paused or has been completed, restarts it from
	// the beginning. This allows to easily play an animation regardless of whether
	// it's already playing or not.
	//
	// Sets [property@Animation:state] to [enum@Adw.AnimationState.playing].
	//
	// The animation will be automatically skipped if [property@Animation:widget] is
	// unmapped, or if [property@Gtk.Settings:gtk-enable-animations] is `FALSE`.
	//
	// As such, it's not guaranteed that the animation will actually run. For
	// example, when using [func@GLib.idle_add] and starting an animation
	// immediately afterwards, it's entirely possible that the idle callback will
	// run after the animation has already finished, and not while it's playing.
	@(link_name = "adw_animation_play")
	animation_play :: proc(self: ^Animation) ---
	// Resets the animation for @self.
	//
	// Sets [property@Animation:state] to [enum@Adw.AnimationState.idle].
	@(link_name = "adw_animation_reset")
	animation_reset :: proc(self: ^Animation) ---
	// Resumes a paused animation for @self.
	//
	// This function must only be used if the animation has been paused with
	// [method@Animation.pause].
	//
	// Sets [property@Animation:state] to [enum@Adw.AnimationState.playing].
	@(link_name = "adw_animation_resume")
	animation_resume :: proc(self: ^Animation) ---
	// Sets whether to skip @self when animations are globally disabled.
	//
	// The default behavior is to skip the animation. Set to `FALSE` to disable this
	// behavior.
	//
	// This can be useful for cases where animation is essential, like spinners, or
	// in demo applications. Most other animations should keep it enabled.
	//
	// See [property@Gtk.Settings:gtk-enable-animations].
	@(link_name = "adw_animation_set_follow_enable_animations_setting")
	animation_set_follow_enable_animations_setting :: proc(self: ^Animation, setting: b32) ---
	// Sets the target @self animates to @target.
	@(link_name = "adw_animation_set_target")
	animation_set_target :: proc(self: ^Animation, target: ^AnimationTarget) ---
	// Skips the animation for @self.
	//
	// If the animation hasn't been started yet, is playing, or is paused, instantly
	// skips the animation to the end and causes [signal@Animation::done] to be
	// emitted.
	//
	// Sets [property@Animation:state] to [enum@Adw.AnimationState.finished].
	@(link_name = "adw_animation_skip")
	animation_skip :: proc(self: ^Animation) ---
	@(link_name = "adw_animation_target_get_type")
	animation_target_get_type :: proc() -> c.size_t ---
	@(link_name = "adw_application_get_type")
	application_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwApplication`.
	//
	// If `application_id` is not `NULL`, then it must be valid. See
	// [func@Gio.Application.id_is_valid].
	//
	// If no application ID is given then some features (most notably application
	// uniqueness) will be disabled.
	// return transfer: full, nullable: false
	@(link_name = "adw_application_new")
	application_new :: proc(application_id: cstring, flags: gio.ApplicationFlags) -> ^Application ---
	// Gets the style manager for @self.
	//
	// This is a convenience property allowing to access `AdwStyleManager` through
	// property bindings or expressions.
	@(link_name = "adw_application_get_style_manager")
	application_get_style_manager :: proc(self: ^Application) -> ^StyleManager ---
	@(link_name = "adw_application_window_get_type")
	application_window_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwApplicationWindow` for @app.
	@(link_name = "adw_application_window_new")
	application_window_new :: proc(app: ^gtk.Application) -> ^ApplicationWindow ---
	// Adds @breakpoint to @self.
	@(link_name = "adw_application_window_add_breakpoint")
	application_window_add_breakpoint :: proc(self: ^ApplicationWindow, breakpoint: ^Breakpoint) ---
	// Gets whether adaptive preview for @self is currently open.
	@(link_name = "adw_application_window_get_adaptive_preview")
	application_window_get_adaptive_preview :: proc(self: ^ApplicationWindow) -> b32 ---
	// Gets the content widget of @self.
	//
	// This method should always be used instead of [method@Gtk.Window.get_child].
	// return transfer: none, nullable: true
	@(link_name = "adw_application_window_get_content")
	application_window_get_content :: proc(self: ^ApplicationWindow) -> ^gtk.Widget ---
	// Gets the current breakpoint.
	// return transfer: none, nullable: true
	@(link_name = "adw_application_window_get_current_breakpoint")
	application_window_get_current_breakpoint :: proc(self: ^ApplicationWindow) -> ^Breakpoint ---
	// Returns a [iface@Gio.ListModel] that contains the open dialogs of @self.
	//
	// This can be used to keep an up-to-date view.
	// return transfer: full, nullable: false
	@(link_name = "adw_application_window_get_dialogs")
	application_window_get_dialogs :: proc(self: ^ApplicationWindow) -> ^gio.ListModel ---
	// Returns the currently visible dialog in @self, if there's one.
	// return transfer: none, nullable: true
	@(link_name = "adw_application_window_get_visible_dialog")
	application_window_get_visible_dialog :: proc(self: ^ApplicationWindow) -> ^Dialog ---
	// Sets whether adaptive preview for @self is currently open.
	//
	// Adaptive preview is a debugging tool used for testing the window
	// contents at specific screen sizes, simulating mobile environment.
	//
	// Adaptive preview can always be accessed from inspector. This function
	// allows applications to open it manually.
	//
	// Most applications should not use this function.
	@(link_name = "adw_application_window_set_adaptive_preview")
	application_window_set_adaptive_preview :: proc(self: ^ApplicationWindow, adaptive_preview: b32) ---
	// Sets the content widget of @self.
	//
	// This method should always be used instead of [method@Gtk.Window.set_child].
	@(link_name = "adw_application_window_set_content")
	application_window_set_content :: proc(self: ^ApplicationWindow, content: ^gtk.Widget) ---
	@(link_name = "adw_avatar_get_type")
	avatar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAvatar`.
	@(link_name = "adw_avatar_new")
	avatar_new :: proc(size: c.int, text: cstring, show_initials: b32) -> ^Avatar ---
	// Renders @self into a [class@Gdk.Texture] at @scale_factor.
	//
	// This can be used to export the fallback avatar.
	// return transfer: full, nullable: false
	@(link_name = "adw_avatar_draw_to_texture")
	avatar_draw_to_texture :: proc(self: ^Avatar, scale_factor: c.int) -> ^gdk.Texture ---
	// Gets the custom image paintable.
	// return transfer: none, nullable: true
	@(link_name = "adw_avatar_get_custom_image")
	avatar_get_custom_image :: proc(self: ^Avatar) -> ^gdk.Paintable ---
	// Gets the name of an icon to use as a fallback.
	// return transfer: none, nullable: true
	@(link_name = "adw_avatar_get_icon_name")
	avatar_get_icon_name :: proc(self: ^Avatar) -> cstring ---
	// Gets whether initials are used instead of an icon on the fallback avatar.
	@(link_name = "adw_avatar_get_show_initials")
	avatar_get_show_initials :: proc(self: ^Avatar) -> b32 ---
	// Gets the size of the avatar.
	@(link_name = "adw_avatar_get_size")
	avatar_get_size :: proc(self: ^Avatar) -> c.int ---
	// Gets the text used to generate the fallback initials and color.
	// return transfer: none, nullable: true
	@(link_name = "adw_avatar_get_text")
	avatar_get_text :: proc(self: ^Avatar) -> cstring ---
	// Sets the custom image paintable.
	//
	// Custom image is displayed instead of initials or icon.
	@(link_name = "adw_avatar_set_custom_image")
	avatar_set_custom_image :: proc(self: ^Avatar, custom_image: ^gdk.Paintable) ---
	// Sets the name of an icon to use as a fallback.
	//
	// If no name is set, `adw-avatar-default-symbolic` will be used.
	@(link_name = "adw_avatar_set_icon_name")
	avatar_set_icon_name :: proc(self: ^Avatar, icon_name: cstring) ---
	// Sets whether to use initials instead of an icon on the fallback avatar.
	//
	// See [property@Avatar:icon-name] for how to change the fallback icon.
	@(link_name = "adw_avatar_set_show_initials")
	avatar_set_show_initials :: proc(self: ^Avatar, show_initials: b32) ---
	// Sets the size of the avatar.
	@(link_name = "adw_avatar_set_size")
	avatar_set_size :: proc(self: ^Avatar, size: c.int) ---
	// Sets the text used to generate the fallback initials and color.
	//
	// It's only used to generate the color if [property@Avatar:show-initials] is
	// `FALSE`.
	@(link_name = "adw_avatar_set_text")
	avatar_set_text :: proc(self: ^Avatar, text: cstring) ---
	@(link_name = "adw_banner_get_type")
	banner_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwBanner`.
	@(link_name = "adw_banner_new")
	banner_new :: proc(title: cstring) -> ^Banner ---
	// Gets the button label for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_banner_get_button_label")
	banner_get_button_label :: proc(self: ^Banner) -> cstring ---
	// Gets the style class in use for the banner button.
	@(link_name = "adw_banner_get_button_style")
	banner_get_button_style :: proc(self: ^Banner) -> BannerButtonStyle ---
	// Gets if a banner is revealed
	@(link_name = "adw_banner_get_revealed")
	banner_get_revealed :: proc(self: ^Banner) -> b32 ---
	// Gets the title for @self.
	@(link_name = "adw_banner_get_title")
	banner_get_title :: proc(self: ^Banner) -> cstring ---
	// Gets whether to use Pango markup for the banner title.
	@(link_name = "adw_banner_get_use_markup")
	banner_get_use_markup :: proc(self: ^Banner) -> b32 ---
	// Sets the button label for @self.
	//
	// If set to `""` or `NULL`, the button won't be shown.
	//
	// The button can be used with a `GAction`, or with the
	// [signal@Banner::button-clicked] signal.
	@(link_name = "adw_banner_set_button_label")
	banner_set_button_label :: proc(self: ^Banner, label: cstring) ---
	// Sets the style class to use for the banner button.
	//
	// When set to [enum@Adw.BannerButtonStyle.default], the button is grey.
	// When set to [enum@Adw.BannerButtonStyle.suggested], the button uses the
	// [`.suggested-action`](style-classes.html#suggested-action) appearance.
	//
	// <picture>
	//   <source srcset="banner-suggested-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="banner-suggested.png" alt="banner with suggested button style">
	// </picture>
	@(link_name = "adw_banner_set_button_style")
	banner_set_button_style :: proc(self: ^Banner, style: BannerButtonStyle) ---
	// Sets whether a banner should be revealed
	@(link_name = "adw_banner_set_revealed")
	banner_set_revealed :: proc(self: ^Banner, revealed: b32) ---
	// Sets the title for this banner.
	//
	// See also: [property@Banner:use-markup].
	@(link_name = "adw_banner_set_title")
	banner_set_title :: proc(self: ^Banner, title: cstring) ---
	// Sets whether to use Pango markup for the banner title.
	//
	// See also [func@Pango.parse_markup].
	@(link_name = "adw_banner_set_use_markup")
	banner_set_use_markup :: proc(self: ^Banner, use_markup: b32) ---
	@(link_name = "adw_bin_get_type")
	bin_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwBin`.
	@(link_name = "adw_bin_new")
	bin_new :: proc() -> ^Bin ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_bin_get_child")
	bin_get_child :: proc(self: ^Bin) -> ^gtk.Widget ---
	// Sets the child widget of @self.
	@(link_name = "adw_bin_set_child")
	bin_set_child :: proc(self: ^Bin, child: ^gtk.Widget) ---
	@(link_name = "adw_bottom_sheet_get_type")
	bottom_sheet_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwBottomSheet`.
	@(link_name = "adw_bottom_sheet_new")
	bottom_sheet_new :: proc() -> ^BottomSheet ---
	// Gets horizontal alignment of the bottom sheet.
	@(link_name = "adw_bottom_sheet_get_align")
	bottom_sheet_get_align :: proc(self: ^BottomSheet) -> c.float ---
	// Gets the bottom bar widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_bottom_sheet_get_bottom_bar")
	bottom_sheet_get_bottom_bar :: proc(self: ^BottomSheet) -> ^gtk.Widget ---
	// Gets the current bottom bar height.
	//
	// It can be used to shift the content upwards permanently to accommodate for
	// the bottom bar.
	@(link_name = "adw_bottom_sheet_get_bottom_bar_height")
	bottom_sheet_get_bottom_bar_height :: proc(self: ^BottomSheet) -> c.int ---
	// Gets whether the bottom sheet can be closed by user.
	@(link_name = "adw_bottom_sheet_get_can_close")
	bottom_sheet_get_can_close :: proc(self: ^BottomSheet) -> b32 ---
	// Gets whether the bottom sheet can be opened by user.
	@(link_name = "adw_bottom_sheet_get_can_open")
	bottom_sheet_get_can_open :: proc(self: ^BottomSheet) -> b32 ---
	// Gets the content widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_bottom_sheet_get_content")
	bottom_sheet_get_content :: proc(self: ^BottomSheet) -> ^gtk.Widget ---
	// Gets whether the bottom sheet takes the full width.
	@(link_name = "adw_bottom_sheet_get_full_width")
	bottom_sheet_get_full_width :: proc(self: ^BottomSheet) -> b32 ---
	// Gets whether the bottom sheet is modal.
	@(link_name = "adw_bottom_sheet_get_modal")
	bottom_sheet_get_modal :: proc(self: ^BottomSheet) -> b32 ---
	// Gets whether the bottom sheet is open.
	@(link_name = "adw_bottom_sheet_get_open")
	bottom_sheet_get_open :: proc(self: ^BottomSheet) -> b32 ---
	// Gets whether the bottom bar is revealed.
	@(link_name = "adw_bottom_sheet_get_reveal_bottom_bar")
	bottom_sheet_get_reveal_bottom_bar :: proc(self: ^BottomSheet) -> b32 ---
	// Gets the bottom sheet widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_bottom_sheet_get_sheet")
	bottom_sheet_get_sheet :: proc(self: ^BottomSheet) -> ^gtk.Widget ---
	// Gets the current bottom sheet height.
	//
	// It can be used to shift the content upwards when the bottom sheet is open.
	@(link_name = "adw_bottom_sheet_get_sheet_height")
	bottom_sheet_get_sheet_height :: proc(self: ^BottomSheet) -> c.int ---
	// Gets whether to show a drag handle in the bottom sheet.
	@(link_name = "adw_bottom_sheet_get_show_drag_handle")
	bottom_sheet_get_show_drag_handle :: proc(self: ^BottomSheet) -> b32 ---
	// Sets horizontal alignment of the bottom sheet.
	//
	// 0 means the bottom sheet is flush with the start edge, 1 means it's flush
	// with the end edge. 0.5 means it's centered.
	//
	// Only used when [property@BottomSheet:full-width] is set to `FALSE`.
	@(link_name = "adw_bottom_sheet_set_align")
	bottom_sheet_set_align :: proc(self: ^BottomSheet, align: c.float) ---
	// Sets the bottom bar widget for @self.
	//
	// Shown when [property@BottomSheet:open] is `FALSE`. When open, morphs into
	// the [property@BottomSheet:sheet].
	//
	// Bottom bar can be temporarily hidden using the
	// [property@BottomSheet:reveal-bottom-bar] property.
	@(link_name = "adw_bottom_sheet_set_bottom_bar")
	bottom_sheet_set_bottom_bar :: proc(self: ^BottomSheet, bottom_bar: ^gtk.Widget) ---
	// Sets whether the bottom sheet can be closed by user.
	//
	// It can be closed via the close button, swiping down, pressing
	// <kbd>Escape</kbd> or clicking the content dimming (when modal).
	//
	// Bottom sheet can still be closed using [property@BottomSheet:open].
	@(link_name = "adw_bottom_sheet_set_can_close")
	bottom_sheet_set_can_close :: proc(self: ^BottomSheet, can_close: b32) ---
	// Sets whether the bottom sheet can be opened by user.
	//
	// It can be opened via clicking or swiping up from the bottom bar.
	//
	// Does nothing if [property@BottomSheet:bottom-bar] is not set.
	//
	// Bottom sheet can still be opened using [property@BottomSheet:open].
	@(link_name = "adw_bottom_sheet_set_can_open")
	bottom_sheet_set_can_open :: proc(self: ^BottomSheet, can_open: b32) ---
	// Sets the content widget for @self.
	//
	// It's always shown, and the bottom sheet is overlaid over it.
	@(link_name = "adw_bottom_sheet_set_content")
	bottom_sheet_set_content :: proc(self: ^BottomSheet, content: ^gtk.Widget) ---
	// Sets whether the bottom sheet takes the full width.
	//
	// When full width, [property@BottomSheet:align] is ignored.
	@(link_name = "adw_bottom_sheet_set_full_width")
	bottom_sheet_set_full_width :: proc(self: ^BottomSheet, full_width: b32) ---
	// Sets whether the bottom sheet is modal.
	//
	// When modal, [property@BottomSheet:content] will be dimmed when the bottom
	// sheet is open, and clicking it will close the bottom sheet. It also cannot be
	// focused with keyboard.
	//
	// Otherwise, the content is accessible even when the bottom sheet is open.
	@(link_name = "adw_bottom_sheet_set_modal")
	bottom_sheet_set_modal :: proc(self: ^BottomSheet, modal: b32) ---
	// Sets whether the bottom sheet is open.
	@(link_name = "adw_bottom_sheet_set_open")
	bottom_sheet_set_open :: proc(self: ^BottomSheet, open: b32) ---
	// Sets whether to reveal the bottom bar.
	//
	// The transition will be animated.
	//
	// See [property@BottomSheet:bottom-bar] and
	// [property@BottomSheet:bottom-bar-height].
	@(link_name = "adw_bottom_sheet_set_reveal_bottom_bar")
	bottom_sheet_set_reveal_bottom_bar :: proc(self: ^BottomSheet, reveal: b32) ---
	// Sets the bottom sheet widget for @self.
	//
	// Only shown when [property@BottomSheet:open] is `TRUE`.
	@(link_name = "adw_bottom_sheet_set_sheet")
	bottom_sheet_set_sheet :: proc(self: ^BottomSheet, sheet: ^gtk.Widget) ---
	// Sets whether to show a drag handle in the bottom sheet.
	//
	// The handle will be overlaid over [property@BottomSheet:sheet].
	//
	// When the handle is shown, [class@HeaderBar] will hide its default title, and
	// [class@ToolbarView] will reserve space if there are no top bars.
	//
	// Showing drag handle also allows to swipe the bottom sheet down (and to swipe
	// the bottom bar up) with a pointer, instead of just touchscreen.
	@(link_name = "adw_bottom_sheet_set_show_drag_handle")
	bottom_sheet_set_show_drag_handle :: proc(self: ^BottomSheet, show_drag_handle: b32) ---
	@(link_name = "adw_breakpoint_get_type")
	breakpoint_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwBreakpoint` with @condition.
	// return transfer: full, nullable: false
	@(link_name = "adw_breakpoint_new")
	breakpoint_new :: proc(condition: ^BreakpointCondition) -> ^Breakpoint ---
	// Adds a setter to @self.
	//
	// The setter will automatically set @property on @object to @value when
	// applying the breakpoint, and set it back to its original value upon
	// unapplying it.
	//
	// ::: note
	//     Setting properties to their original values does not work for properties
	//     that have irreversible side effects. For example, changing
	//     [property@Gtk.Button:label] while [property@Gtk.Button:icon-name] is set
	//     will reset the icon. However, resetting the label will not set
	//     `icon-name` to its original value.
	//
	// Use the [signal@Breakpoint::apply] and [signal@Breakpoint::unapply] signals
	// for those properties instead, as follows:
	//
	// ```c
	// static void
	// breakpoint_apply_cb (MyWidget *self)
	// {
	//   gtk_button_set_icon_name (self->button, "go-previous-symbolic");
	// }
	//
	// static void
	// breakpoint_apply_cb (MyWidget *self)
	// {
	//   gtk_button_set_label (self->button, _("_Back"));
	// }
	//
	// // ...
	//
	// g_signal_connect_swapped (breakpoint, "apply",
	//                           G_CALLBACK (breakpoint_apply_cb), self);
	// g_signal_connect_swapped (breakpoint, "unapply",
	//                           G_CALLBACK (breakpoint_unapply_cb), self);
	// ```
	@(link_name = "adw_breakpoint_add_setter")
	breakpoint_add_setter :: proc(self: ^Breakpoint, object: ^gobject.Object, property: cstring, value: ^gobject.Value) ---
	// Adds @n_setters setters to @self.
	//
	// This is a convenience function for adding multiple setters at once.
	//
	// See [method@Breakpoint.add_setter].
	//
	// This function is meant to be used by language bindings.
	@(link_name = "adw_breakpoint_add_settersv")
	breakpoint_add_settersv_c :: proc(self: ^Breakpoint, n_setters: c.int, objects: [^]^gobject.Object, names: [^]cstring, values: [^]^gobject.Value) ---
	// Gets the condition for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_breakpoint_get_condition")
	breakpoint_get_condition :: proc(self: ^Breakpoint) -> ^BreakpointCondition ---
	// Sets the condition for @self.
	@(link_name = "adw_breakpoint_set_condition")
	breakpoint_set_condition :: proc(self: ^Breakpoint, condition: ^BreakpointCondition) ---
	@(link_name = "adw_breakpoint_bin_get_type")
	breakpoint_bin_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwBreakpointBin`.
	@(link_name = "adw_breakpoint_bin_new")
	breakpoint_bin_new :: proc() -> ^BreakpointBin ---
	// Adds @breakpoint to @self.
	@(link_name = "adw_breakpoint_bin_add_breakpoint")
	breakpoint_bin_add_breakpoint :: proc(self: ^BreakpointBin, breakpoint: ^Breakpoint) ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_breakpoint_bin_get_child")
	breakpoint_bin_get_child :: proc(self: ^BreakpointBin) -> ^gtk.Widget ---
	// Gets the current breakpoint.
	// return transfer: none, nullable: true
	@(link_name = "adw_breakpoint_bin_get_current_breakpoint")
	breakpoint_bin_get_current_breakpoint :: proc(self: ^BreakpointBin) -> ^Breakpoint ---
	// Removes @breakpoint from @self.
	@(link_name = "adw_breakpoint_bin_remove_breakpoint")
	breakpoint_bin_remove_breakpoint :: proc(self: ^BreakpointBin, breakpoint: ^Breakpoint) ---
	// Sets the child widget of @self.
	@(link_name = "adw_breakpoint_bin_set_child")
	breakpoint_bin_set_child :: proc(self: ^BreakpointBin, child: ^gtk.Widget) ---
	@(link_name = "adw_button_content_get_type")
	button_content_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwButtonContent`.
	@(link_name = "adw_button_content_new")
	button_content_new :: proc() -> ^ButtonContent ---
	// gets whether the button can be smaller than the natural size of its contents.
	@(link_name = "adw_button_content_get_can_shrink")
	button_content_get_can_shrink :: proc(self: ^ButtonContent) -> b32 ---
	// Gets the name of the displayed icon.
	@(link_name = "adw_button_content_get_icon_name")
	button_content_get_icon_name :: proc(self: ^ButtonContent) -> cstring ---
	// Gets the displayed label.
	@(link_name = "adw_button_content_get_label")
	button_content_get_label :: proc(self: ^ButtonContent) -> cstring ---
	// Gets whether an underline in the text indicates a mnemonic.
	@(link_name = "adw_button_content_get_use_underline")
	button_content_get_use_underline :: proc(self: ^ButtonContent) -> b32 ---
	// Sets whether the button can be smaller than the natural size of its contents.
	//
	// If set to `TRUE`, the label will ellipsize.
	//
	// See [method@Gtk.Button.set_can_shrink].
	@(link_name = "adw_button_content_set_can_shrink")
	button_content_set_can_shrink :: proc(self: ^ButtonContent, can_shrink: b32) ---
	// Sets the name of the displayed icon.
	//
	// If empty, the icon is not shown.
	@(link_name = "adw_button_content_set_icon_name")
	button_content_set_icon_name :: proc(self: ^ButtonContent, icon_name: cstring) ---
	// Sets the displayed label.
	@(link_name = "adw_button_content_set_label")
	button_content_set_label :: proc(self: ^ButtonContent, label: cstring) ---
	// Sets whether an underline in the text indicates a mnemonic.
	//
	// The mnemonic can be used to activate the parent button.
	//
	// See [property@ButtonContent:label].
	@(link_name = "adw_button_content_set_use_underline")
	button_content_set_use_underline :: proc(self: ^ButtonContent, use_underline: b32) ---
	@(link_name = "adw_button_row_get_type")
	button_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwButtonRow`.
	@(link_name = "adw_button_row_new")
	button_row_new :: proc() -> ^ButtonRow ---
	// Gets the end icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_button_row_get_end_icon_name")
	button_row_get_end_icon_name :: proc(self: ^ButtonRow) -> cstring ---
	// Gets the start icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_button_row_get_start_icon_name")
	button_row_get_start_icon_name :: proc(self: ^ButtonRow) -> cstring ---
	// Sets the end icon name for @self.
	@(link_name = "adw_button_row_set_end_icon_name")
	button_row_set_end_icon_name :: proc(self: ^ButtonRow, icon_name: cstring) ---
	// Sets the start icon name for @self.
	@(link_name = "adw_button_row_set_start_icon_name")
	button_row_set_start_icon_name :: proc(self: ^ButtonRow, icon_name: cstring) ---
	@(link_name = "adw_callback_animation_target_get_type")
	callback_animation_target_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAnimationTarget` that calls the given @callback during
	// the animation.
	// return transfer: full, nullable: false
	@(link_name = "adw_callback_animation_target_new")
	callback_animation_target_new :: proc(callback: AnimationTargetFunc, user_data: rawptr, destroy: glib.DestroyNotify) -> ^CallbackAnimationTarget ---
	@(link_name = "adw_carousel_get_type")
	carousel_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwCarousel`.
	@(link_name = "adw_carousel_new")
	carousel_new :: proc() -> ^Carousel ---
	// Appends @child to @self.
	@(link_name = "adw_carousel_append")
	carousel_append :: proc(self: ^Carousel, child: ^gtk.Widget) ---
	// Gets whether to allow swiping for more than one page at a time.
	@(link_name = "adw_carousel_get_allow_long_swipes")
	carousel_get_allow_long_swipes :: proc(self: ^Carousel) -> b32 ---
	// Sets whether @self can be dragged with mouse pointer.
	@(link_name = "adw_carousel_get_allow_mouse_drag")
	carousel_get_allow_mouse_drag :: proc(self: ^Carousel) -> b32 ---
	// Gets whether @self will respond to scroll wheel events.
	@(link_name = "adw_carousel_get_allow_scroll_wheel")
	carousel_get_allow_scroll_wheel :: proc(self: ^Carousel) -> b32 ---
	// Gets whether @self can be navigated.
	@(link_name = "adw_carousel_get_interactive")
	carousel_get_interactive :: proc(self: ^Carousel) -> b32 ---
	// Gets the number of pages in @self.
	@(link_name = "adw_carousel_get_n_pages")
	carousel_get_n_pages :: proc(self: ^Carousel) -> c.uint ---
	// Gets the page at position @n.
	@(link_name = "adw_carousel_get_nth_page")
	carousel_get_nth_page :: proc(self: ^Carousel, n: c.uint) -> ^gtk.Widget ---
	// Gets current scroll position in @self, unitless.
	//
	// 1 matches 1 page. Use [method@Carousel.scroll_to] for changing it.
	@(link_name = "adw_carousel_get_position")
	carousel_get_position :: proc(self: ^Carousel) -> c.double ---
	// Gets the page reveal duration, in milliseconds.
	@(link_name = "adw_carousel_get_reveal_duration")
	carousel_get_reveal_duration :: proc(self: ^Carousel) -> c.uint ---
	// Gets the scroll animation spring parameters for @self.
	// return transfer: full, nullable: false
	@(link_name = "adw_carousel_get_scroll_params")
	carousel_get_scroll_params :: proc(self: ^Carousel) -> ^SpringParams ---
	// Gets spacing between pages in pixels.
	@(link_name = "adw_carousel_get_spacing")
	carousel_get_spacing :: proc(self: ^Carousel) -> c.uint ---
	// Inserts @child into @self at position @position.
	//
	// If position is -1, or larger than the number of pages,
	// @child will be appended to the end.
	@(link_name = "adw_carousel_insert")
	carousel_insert :: proc(self: ^Carousel, child: ^gtk.Widget, position: c.int) ---
	// Prepends @child to @self.
	@(link_name = "adw_carousel_prepend")
	carousel_prepend :: proc(self: ^Carousel, child: ^gtk.Widget) ---
	// Removes @child from @self.
	@(link_name = "adw_carousel_remove")
	carousel_remove :: proc(self: ^Carousel, child: ^gtk.Widget) ---
	// Moves @child into position @position.
	//
	// If position is -1, or larger than the number of pages, @child will be moved
	// at the end.
	@(link_name = "adw_carousel_reorder")
	carousel_reorder :: proc(self: ^Carousel, child: ^gtk.Widget, position: c.int) ---
	// Scrolls to @widget.
	//
	// If @animate is `TRUE`, the transition will be animated.
	@(link_name = "adw_carousel_scroll_to")
	carousel_scroll_to :: proc(self: ^Carousel, widget: ^gtk.Widget, animate: b32) ---
	// Sets whether to allow swiping for more than one page at a time.
	//
	// If @allow_long_swipes is `FALSE`, each swipe can only move to the adjacent
	// pages.
	@(link_name = "adw_carousel_set_allow_long_swipes")
	carousel_set_allow_long_swipes :: proc(self: ^Carousel, allow_long_swipes: b32) ---
	// Sets whether @self can be dragged with mouse pointer.
	//
	// If @allow_mouse_drag is `FALSE`, dragging is only available on touch.
	@(link_name = "adw_carousel_set_allow_mouse_drag")
	carousel_set_allow_mouse_drag :: proc(self: ^Carousel, allow_mouse_drag: b32) ---
	// Sets whether @self will respond to scroll wheel events.
	//
	// If @allow_scroll_wheel is `FALSE`, wheel events will be ignored.
	@(link_name = "adw_carousel_set_allow_scroll_wheel")
	carousel_set_allow_scroll_wheel :: proc(self: ^Carousel, allow_scroll_wheel: b32) ---
	// Sets whether @self can be navigated.
	//
	// This can be used to temporarily disable the carousel to only allow navigating
	// it in a certain state.
	@(link_name = "adw_carousel_set_interactive")
	carousel_set_interactive :: proc(self: ^Carousel, interactive: b32) ---
	// Sets the page reveal duration, in milliseconds.
	//
	// Reveal duration is used when animating adding or removing pages.
	@(link_name = "adw_carousel_set_reveal_duration")
	carousel_set_reveal_duration :: proc(self: ^Carousel, reveal_duration: c.uint) ---
	// Sets the scroll animation spring parameters for @self.
	//
	// The default value is equivalent to:
	//
	// ```c
	// adw_spring_params_new (1, 0.5, 500)
	// ```
	@(link_name = "adw_carousel_set_scroll_params")
	carousel_set_scroll_params :: proc(self: ^Carousel, params: ^SpringParams) ---
	// Sets spacing between pages in pixels.
	@(link_name = "adw_carousel_set_spacing")
	carousel_set_spacing :: proc(self: ^Carousel, spacing: c.uint) ---
	@(link_name = "adw_carousel_indicator_dots_get_type")
	carousel_indicator_dots_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwCarouselIndicatorDots`.
	@(link_name = "adw_carousel_indicator_dots_new")
	carousel_indicator_dots_new :: proc() -> ^CarouselIndicatorDots ---
	// Gets the displayed carousel.
	// return transfer: none, nullable: true
	@(link_name = "adw_carousel_indicator_dots_get_carousel")
	carousel_indicator_dots_get_carousel :: proc(self: ^CarouselIndicatorDots) -> ^Carousel ---
	// Sets the displayed carousel.
	@(link_name = "adw_carousel_indicator_dots_set_carousel")
	carousel_indicator_dots_set_carousel :: proc(self: ^CarouselIndicatorDots, carousel: ^Carousel) ---
	@(link_name = "adw_carousel_indicator_lines_get_type")
	carousel_indicator_lines_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwCarouselIndicatorLines`.
	@(link_name = "adw_carousel_indicator_lines_new")
	carousel_indicator_lines_new :: proc() -> ^CarouselIndicatorLines ---
	// Gets the displayed carousel.
	// return transfer: none, nullable: true
	@(link_name = "adw_carousel_indicator_lines_get_carousel")
	carousel_indicator_lines_get_carousel :: proc(self: ^CarouselIndicatorLines) -> ^Carousel ---
	// Sets the displayed carousel.
	@(link_name = "adw_carousel_indicator_lines_set_carousel")
	carousel_indicator_lines_set_carousel :: proc(self: ^CarouselIndicatorLines, carousel: ^Carousel) ---
	@(link_name = "adw_clamp_get_type")
	clamp_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwClamp`.
	@(link_name = "adw_clamp_new")
	clamp_new :: proc() -> ^Clamp ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_clamp_get_child")
	clamp_get_child :: proc(self: ^Clamp) -> ^gtk.Widget ---
	// Gets the maximum size allocated to the child.
	@(link_name = "adw_clamp_get_maximum_size")
	clamp_get_maximum_size :: proc(self: ^Clamp) -> c.int ---
	// Gets the size above which the child is clamped.
	@(link_name = "adw_clamp_get_tightening_threshold")
	clamp_get_tightening_threshold :: proc(self: ^Clamp) -> c.int ---
	// Gets the length unit for maximum size and tightening threshold.
	@(link_name = "adw_clamp_get_unit")
	clamp_get_unit :: proc(self: ^Clamp) -> LengthUnit ---
	// Sets the child widget of @self.
	@(link_name = "adw_clamp_set_child")
	clamp_set_child :: proc(self: ^Clamp, child: ^gtk.Widget) ---
	// Sets the maximum size allocated to the child.
	//
	// It is the width if the clamp is horizontal, or the height if it is vertical.
	@(link_name = "adw_clamp_set_maximum_size")
	clamp_set_maximum_size :: proc(self: ^Clamp, maximum_size: c.int) ---
	// Sets the size above which the child is clamped.
	//
	// Starting from this size, the clamp will tighten its grip on the child, slowly
	// allocating less and less of the available size up to the maximum allocated
	// size. Below that threshold and below the maximum size, the child will be
	// allocated all the available size.
	//
	// If the threshold is greater than the maximum size to allocate to the child,
	// the child will be allocated all the size up to the maximum. If the threshold
	// is lower than the minimum size to allocate to the child, that size will be
	// used as the tightening threshold.
	//
	// Effectively, tightening the grip on the child before it reaches its maximum
	// size makes transitions to and from the maximum size smoother when resizing.
	@(link_name = "adw_clamp_set_tightening_threshold")
	clamp_set_tightening_threshold :: proc(self: ^Clamp, tightening_threshold: c.int) ---
	// Sets the length unit for maximum size and tightening threshold.
	//
	// Allows the sizes to vary depending on the text scale factor.
	@(link_name = "adw_clamp_set_unit")
	clamp_set_unit :: proc(self: ^Clamp, unit: LengthUnit) ---
	@(link_name = "adw_clamp_layout_get_type")
	clamp_layout_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwClampLayout`.
	// return transfer: full, nullable: false
	@(link_name = "adw_clamp_layout_new")
	clamp_layout_new :: proc() -> ^ClampLayout ---
	// Gets the maximum size allocated to the children.
	@(link_name = "adw_clamp_layout_get_maximum_size")
	clamp_layout_get_maximum_size :: proc(self: ^ClampLayout) -> c.int ---
	// Gets the size above which the children are clamped.
	@(link_name = "adw_clamp_layout_get_tightening_threshold")
	clamp_layout_get_tightening_threshold :: proc(self: ^ClampLayout) -> c.int ---
	// Gets the length unit for maximum size and tightening threshold.
	@(link_name = "adw_clamp_layout_get_unit")
	clamp_layout_get_unit :: proc(self: ^ClampLayout) -> LengthUnit ---
	// Sets the maximum size allocated to the children.
	//
	// It is the width if the layout is horizontal, or the height if it is vertical.
	@(link_name = "adw_clamp_layout_set_maximum_size")
	clamp_layout_set_maximum_size :: proc(self: ^ClampLayout, maximum_size: c.int) ---
	// Sets the size above which the children are clamped.
	//
	// Starting from this size, the layout will tighten its grip on the children,
	// slowly allocating less and less of the available size up to the maximum
	// allocated size. Below that threshold and below the maximum size, the children
	// will be allocated all the available size.
	//
	// If the threshold is greater than the maximum size to allocate to the
	// children, they will be allocated the whole size up to the maximum. If the
	// threshold is lower than the minimum size to allocate to the children, that
	// size will be used as the tightening threshold.
	//
	// Effectively, tightening the grip on a child before it reaches its maximum
	// size makes transitions to and from the maximum size smoother when resizing.
	@(link_name = "adw_clamp_layout_set_tightening_threshold")
	clamp_layout_set_tightening_threshold :: proc(self: ^ClampLayout, tightening_threshold: c.int) ---
	// Sets the length unit for maximum size and tightening threshold.
	//
	// Allows the sizes to vary depending on the text scale factor.
	@(link_name = "adw_clamp_layout_set_unit")
	clamp_layout_set_unit :: proc(self: ^ClampLayout, unit: LengthUnit) ---
	@(link_name = "adw_clamp_scrollable_get_type")
	clamp_scrollable_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwClampScrollable`.
	@(link_name = "adw_clamp_scrollable_new")
	clamp_scrollable_new :: proc() -> ^ClampScrollable ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_clamp_scrollable_get_child")
	clamp_scrollable_get_child :: proc(self: ^ClampScrollable) -> ^gtk.Widget ---
	// Gets the maximum size allocated to the child.
	@(link_name = "adw_clamp_scrollable_get_maximum_size")
	clamp_scrollable_get_maximum_size :: proc(self: ^ClampScrollable) -> c.int ---
	// Gets the size above which the child is clamped.
	@(link_name = "adw_clamp_scrollable_get_tightening_threshold")
	clamp_scrollable_get_tightening_threshold :: proc(self: ^ClampScrollable) -> c.int ---
	// Gets the length unit for maximum size and tightening threshold.
	@(link_name = "adw_clamp_scrollable_get_unit")
	clamp_scrollable_get_unit :: proc(self: ^ClampScrollable) -> LengthUnit ---
	// Sets the child widget of @self.
	@(link_name = "adw_clamp_scrollable_set_child")
	clamp_scrollable_set_child :: proc(self: ^ClampScrollable, child: ^gtk.Widget) ---
	// Sets the maximum size allocated to the child.
	//
	// It is the width if the clamp is horizontal, or the height if it is vertical.
	@(link_name = "adw_clamp_scrollable_set_maximum_size")
	clamp_scrollable_set_maximum_size :: proc(self: ^ClampScrollable, maximum_size: c.int) ---
	// Sets the size above which the child is clamped.
	//
	// Starting from this size, the clamp will tighten its grip on the child, slowly
	// allocating less and less of the available size up to the maximum allocated
	// size. Below that threshold and below the maximum width, the child will be
	// allocated all the available size.
	//
	// If the threshold is greater than the maximum size to allocate to the child,
	// the child will be allocated all the width up to the maximum. If the threshold
	// is lower than the minimum size to allocate to the child, that size will be
	// used as the tightening threshold.
	//
	// Effectively, tightening the grip on the child before it reaches its maximum
	// size makes transitions to and from the maximum size smoother when resizing.
	@(link_name = "adw_clamp_scrollable_set_tightening_threshold")
	clamp_scrollable_set_tightening_threshold :: proc(self: ^ClampScrollable, tightening_threshold: c.int) ---
	// Sets the length unit for maximum size and tightening threshold.
	//
	// Allows the sizes to vary depending on the text scale factor.
	@(link_name = "adw_clamp_scrollable_set_unit")
	clamp_scrollable_set_unit :: proc(self: ^ClampScrollable, unit: LengthUnit) ---
	@(link_name = "adw_combo_row_get_type")
	combo_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwComboRow`.
	@(link_name = "adw_combo_row_new")
	combo_row_new :: proc() -> ^ComboRow ---
	// Gets whether search is enabled.
	//
	// If set to `TRUE`, a search entry will be shown in the popup that
	// allows to search for items in the list.
	//
	// Search requires [property@ComboRow:expression] to be set.
	@(link_name = "adw_combo_row_get_enable_search")
	combo_row_get_enable_search :: proc(self: ^ComboRow) -> b32 ---
	// Gets the expression used to obtain strings from items.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_expression")
	combo_row_get_expression :: proc(self: ^ComboRow) -> ^gtk.Expression ---
	// Gets the factory for populating list items.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_factory")
	combo_row_get_factory :: proc(self: ^ComboRow) -> ^gtk.ListItemFactory ---
	// Gets the factory that's currently used to create header widgets for the popup.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_header_factory")
	combo_row_get_header_factory :: proc(self: ^ComboRow) -> ^gtk.ListItemFactory ---
	// Gets the factory for populating list items in the popup.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_list_factory")
	combo_row_get_list_factory :: proc(self: ^ComboRow) -> ^gtk.ListItemFactory ---
	// Gets the model that provides the displayed items.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_model")
	combo_row_get_model :: proc(self: ^ComboRow) -> ^gio.ListModel ---
	// Returns the match mode that the search filter is using.
	@(link_name = "adw_combo_row_get_search_match_mode")
	combo_row_get_search_match_mode :: proc(self: ^ComboRow) -> gtk.StringFilterMatchMode ---
	// Gets the position of the selected item.
	@(link_name = "adw_combo_row_get_selected")
	combo_row_get_selected :: proc(self: ^ComboRow) -> c.uint ---
	// Gets the selected item.
	// return transfer: none, nullable: true
	@(link_name = "adw_combo_row_get_selected_item")
	combo_row_get_selected_item :: proc(self: ^ComboRow) -> ^gobject.Object ---
	// Gets whether to use the current value as the subtitle.
	@(link_name = "adw_combo_row_get_use_subtitle")
	combo_row_get_use_subtitle :: proc(self: ^ComboRow) -> b32 ---
	// Sets whether to enable search.
	//
	// If set to `TRUE`, a search entry will be shown in the popup that
	// allows to search for items in the list.
	//
	// Search requires [property@ComboRow:expression] to be set.
	@(link_name = "adw_combo_row_set_enable_search")
	combo_row_set_enable_search :: proc(self: ^ComboRow, enable_search: b32) ---
	// Sets the expression used to obtain strings from items.
	//
	// The expression must have a value type of `G_TYPE_STRING`.
	//
	// It's used to bind strings to labels produced by the default factory if
	// [property@ComboRow:factory] is not set, or when
	// [property@ComboRow:use-subtitle] is set to `TRUE`.
	@(link_name = "adw_combo_row_set_expression")
	combo_row_set_expression :: proc(self: ^ComboRow, expression: ^gtk.Expression) ---
	// Sets the factory for populating list items.
	//
	// This factory is always used for the item in the row. It is also used for
	// items in the popup unless [property@ComboRow:list-factory] is set.
	@(link_name = "adw_combo_row_set_factory")
	combo_row_set_factory :: proc(self: ^ComboRow, factory: ^gtk.ListItemFactory) ---
	// Sets the factory to use for creating header widgets for the popup.
	@(link_name = "adw_combo_row_set_header_factory")
	combo_row_set_header_factory :: proc(self: ^ComboRow, factory: ^gtk.ListItemFactory) ---
	// Sets the factory for populating list items in the popup.
	//
	// If this is not set, [property@ComboRow:factory] is used.
	@(link_name = "adw_combo_row_set_list_factory")
	combo_row_set_list_factory :: proc(self: ^ComboRow, factory: ^gtk.ListItemFactory) ---
	// Sets the model that provides the displayed items.
	@(link_name = "adw_combo_row_set_model")
	combo_row_set_model :: proc(self: ^ComboRow, model: ^gio.ListModel) ---
	// Sets the match mode for the search filter.
	@(link_name = "adw_combo_row_set_search_match_mode")
	combo_row_set_search_match_mode :: proc(self: ^ComboRow, search_match_mode: gtk.StringFilterMatchMode) ---
	// Selects the item at the given position.
	@(link_name = "adw_combo_row_set_selected")
	combo_row_set_selected :: proc(self: ^ComboRow, position: c.uint) ---
	// Sets whether to use the current value as the subtitle.
	//
	// If you use a custom list item factory, you will need to give the row a
	// name conversion expression with [property@ComboRow:expression].
	//
	// If set to `TRUE`, you should not access [property@ActionRow:subtitle].
	//
	// The subtitle is interpreted as Pango markup if
	// [property@PreferencesRow:use-markup] is set to `TRUE`.
	@(link_name = "adw_combo_row_set_use_subtitle")
	combo_row_set_use_subtitle :: proc(self: ^ComboRow, use_subtitle: b32) ---
	@(link_name = "adw_css_class_binding_get_type")
	css_class_binding_get_type :: proc() -> c.size_t ---
	// Gets the flags passed when constructing the binding.
	@(link_name = "adw_css_class_binding_get_flags")
	css_class_binding_get_flags :: proc(self: ^CssClassBinding) -> gobject.BindingFlags ---
	// Gets the object instance passed as the source of the binding.
	//
	// While a binding can outlive the source as the binding doesn't hold a strong
	// reference to the source, the binding will try to finalize itself when it does
	// not have a valid source. If the source, however, is destroyed before the
	// binding is fully finalized then this function will return `NULL`.
	// return transfer: full, nullable: true
	@(link_name = "adw_css_class_binding_get_source")
	css_class_binding_get_source :: proc(self: ^CssClassBinding) -> ^gobject.Object ---
	// Gets the name of the property bound from [property@CssClassBinding:source].
	@(link_name = "adw_css_class_binding_get_source_property")
	css_class_binding_get_source_property :: proc(self: ^CssClassBinding) -> cstring ---
	// Gets the widget instance passed as the target of the binding.
	//
	// While a binding can outlive the target as the binding doesn't hold a strong
	// reference to the target, the binding will try to finalize itself when it does
	// not have a valid target. If the target, however, is destroyed before the
	// binding is fully finalized then this function will return `NULL`.
	// return transfer: full, nullable: true
	@(link_name = "adw_css_class_binding_get_target")
	css_class_binding_get_target :: proc(self: ^CssClassBinding) -> ^gtk.Widget ---
	// Gets the CSS class to toggle on [property@CssClassBinding:target].
	@(link_name = "adw_css_class_binding_get_target_css_class")
	css_class_binding_get_target_css_class :: proc(self: ^CssClassBinding) -> cstring ---
	// Explicitly releases the binding between the source and the target.
	//
	// This function will release the reference that is being held on @self if the
	// binding is still bound; if you want to hold on to the binding instance after
	// calling this method, you will need to manually hold a reference to it.
	//
	// Note that this function does not take ownership of @self, it only unrefs the
	// instance that was initially created by [func@Adw.bind_property_to_css_class]
	// and is owned by the binding.
	@(link_name = "adw_css_class_binding_unbind")
	css_class_binding_unbind :: proc(self: ^CssClassBinding) ---
	@(link_name = "adw_dialog_get_type")
	dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwDialog`.
	@(link_name = "adw_dialog_new")
	dialog_new :: proc() -> ^Dialog ---
	// Adds @breakpoint to @self.
	@(link_name = "adw_dialog_add_breakpoint")
	dialog_add_breakpoint :: proc(self: ^Dialog, breakpoint: ^Breakpoint) ---
	// Attempts to close @self.
	//
	// If the [property@Dialog:can-close] property is set to `FALSE`, the
	// [signal@Dialog::close-attempt] signal is emitted.
	//
	// See also: [method@Dialog.force_close].
	@(link_name = "adw_dialog_close")
	dialog_close :: proc(self: ^Dialog) -> b32 ---
	// Closes @self.
	//
	// Unlike [method@Dialog.close], it succeeds even if [property@Dialog:can-close]
	// is set to `FALSE`.
	@(link_name = "adw_dialog_force_close")
	dialog_force_close :: proc(self: ^Dialog) ---
	// Gets whether @self can be closed.
	@(link_name = "adw_dialog_get_can_close")
	dialog_get_can_close :: proc(self: ^Dialog) -> b32 ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_dialog_get_child")
	dialog_get_child :: proc(self: ^Dialog) -> ^gtk.Widget ---
	// Gets the height of the dialog's contents.
	@(link_name = "adw_dialog_get_content_height")
	dialog_get_content_height :: proc(self: ^Dialog) -> c.int ---
	// Gets the width of the dialog's contents.
	@(link_name = "adw_dialog_get_content_width")
	dialog_get_content_width :: proc(self: ^Dialog) -> c.int ---
	// Gets the current breakpoint.
	// return transfer: none, nullable: true
	@(link_name = "adw_dialog_get_current_breakpoint")
	dialog_get_current_breakpoint :: proc(self: ^Dialog) -> ^Breakpoint ---
	// Gets the default widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_dialog_get_default_widget")
	dialog_get_default_widget :: proc(self: ^Dialog) -> ^gtk.Widget ---
	// Gets the focus widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_dialog_get_focus")
	dialog_get_focus :: proc(self: ^Dialog) -> ^gtk.Widget ---
	// Gets whether to size content of @self automatically.
	@(link_name = "adw_dialog_get_follows_content_size")
	dialog_get_follows_content_size :: proc(self: ^Dialog) -> b32 ---
	// Gets presentation mode for @self.
	@(link_name = "adw_dialog_get_presentation_mode")
	dialog_get_presentation_mode :: proc(self: ^Dialog) -> DialogPresentationMode ---
	// Gets the title of @self.
	@(link_name = "adw_dialog_get_title")
	dialog_get_title :: proc(self: ^Dialog) -> cstring ---
	// Presents @self within @parent's window.
	//
	// If @self is already shown, raises it to the top instead.
	//
	// If the window is an [class@Window] or [class@ApplicationWindow], the dialog
	// will be shown within it. Otherwise, it will be a separate window.
	@(link_name = "adw_dialog_present")
	dialog_present :: proc(self: ^Dialog, parent: ^gtk.Widget) ---
	// Sets whether @self can be closed.
	//
	// If set to `FALSE`, the close button, shortcuts and
	// [method@Dialog.close] will result in [signal@Dialog::close-attempt] being
	// emitted instead, and bottom sheet close swipe will be disabled.
	// [method@Dialog.force_close] still works.
	@(link_name = "adw_dialog_set_can_close")
	dialog_set_can_close :: proc(self: ^Dialog, can_close: b32) ---
	// Sets the child widget of @self.
	@(link_name = "adw_dialog_set_child")
	dialog_set_child :: proc(self: ^Dialog, child: ^gtk.Widget) ---
	// Sets the height of the dialog's contents.
	//
	// Set it to -1 to reset it to the content's natural height.
	//
	// See also: [property@Gtk.Window:default-height]
	@(link_name = "adw_dialog_set_content_height")
	dialog_set_content_height :: proc(self: ^Dialog, content_height: c.int) ---
	// Sets the width of the dialog's contents.
	//
	// Set it to -1 to reset it to the content's natural width.
	//
	// See also: [property@Gtk.Window:default-width]
	@(link_name = "adw_dialog_set_content_width")
	dialog_set_content_width :: proc(self: ^Dialog, content_width: c.int) ---
	// Sets the default widget for @self.
	//
	// It's activated when the user presses Enter.
	@(link_name = "adw_dialog_set_default_widget")
	dialog_set_default_widget :: proc(self: ^Dialog, default_widget: ^gtk.Widget) ---
	// Sets the focus widget for @self.
	//
	// If @focus is not the current focus widget, and is focusable, sets it as the
	// focus widget for the dialog.
	//
	// If focus is `NULL`, unsets the focus widget for this dialog. To set the focus
	// to a particular widget in the dialog, it is usually more convenient to use
	// [method@Gtk.Widget.grab_focus] instead of this function.
	@(link_name = "adw_dialog_set_focus")
	dialog_set_focus :: proc(self: ^Dialog, focus: ^gtk.Widget) ---
	// Sets whether to size content of @self automatically.
	//
	// If set to `TRUE`, always use the content's natural size instead of
	// [property@Dialog:content-width] and [property@Dialog:content-height]. If
	// the content resizes, the dialog will immediately resize as well.
	//
	// See also: [property@Gtk.Window:resizable]
	@(link_name = "adw_dialog_set_follows_content_size")
	dialog_set_follows_content_size :: proc(self: ^Dialog, follows_content_size: b32) ---
	// Sets presentation mode for @self.
	//
	// When set to [enum@Adw.DialogPresentationMode.auto], the dialog appears as a
	// bottom sheet when the following condition is met:
	// `max-width: 450px or max-height: 360px`, and as a floating window otherwise.
	//
	// Set it to [enum@Adw.DialogPresentationMode.floating] or
	// [enum@Adw.DialogPresentationMode.bottom-sheet] to always present it a
	// floating window or a bottom sheet respectively, regardless of available size.
	//
	// Presentation mode does nothing for dialogs presented as a window.
	@(link_name = "adw_dialog_set_presentation_mode")
	dialog_set_presentation_mode :: proc(self: ^Dialog, presentation_mode: DialogPresentationMode) ---
	// Sets the title of @self.
	@(link_name = "adw_dialog_set_title")
	dialog_set_title :: proc(self: ^Dialog, title: cstring) ---
	@(link_name = "adw_entry_row_get_type")
	entry_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwEntryRow`.
	@(link_name = "adw_entry_row_new")
	entry_row_new :: proc() -> ^EntryRow ---
	// Adds a prefix widget to @self.
	@(link_name = "adw_entry_row_add_prefix")
	entry_row_add_prefix :: proc(self: ^EntryRow, widget: ^gtk.Widget) ---
	// Adds a suffix widget to @self.
	@(link_name = "adw_entry_row_add_suffix")
	entry_row_add_suffix :: proc(self: ^EntryRow, widget: ^gtk.Widget) ---
	// Gets whether activating the embedded entry can activate the default widget.
	@(link_name = "adw_entry_row_get_activates_default")
	entry_row_get_activates_default :: proc(self: ^EntryRow) -> b32 ---
	// Gets Pango attributes applied to the text of the embedded entry.
	// return transfer: full, nullable: true
	@(link_name = "adw_entry_row_get_attributes")
	entry_row_get_attributes :: proc(self: ^EntryRow) -> ^pango.AttrList ---
	// Gets whether to suggest emoji replacements on @self.
	@(link_name = "adw_entry_row_get_enable_emoji_completion")
	entry_row_get_enable_emoji_completion :: proc(self: ^EntryRow) -> b32 ---
	// Gets the additional input hints of @self.
	@(link_name = "adw_entry_row_get_input_hints")
	entry_row_get_input_hints :: proc(self: ^EntryRow) -> gtk.InputHints ---
	// Gets the input purpose of @self.
	@(link_name = "adw_entry_row_get_input_purpose")
	entry_row_get_input_purpose :: proc(self: ^EntryRow) -> gtk.InputPurpose ---
	// Retrieves the maximum length of the entry.
	@(link_name = "adw_entry_row_get_max_length")
	entry_row_get_max_length :: proc(self: ^EntryRow) -> c.int ---
	// Gets whether @self can show the apply button.
	@(link_name = "adw_entry_row_get_show_apply_button")
	entry_row_get_show_apply_button :: proc(self: ^EntryRow) -> b32 ---
	// Retrieves the current length of the text in @self.
	@(link_name = "adw_entry_row_get_text_length")
	entry_row_get_text_length :: proc(self: ^EntryRow) -> c.uint ---
	// Causes @self to have keyboard focus without selecting the text.
	//
	// See [method@Gtk.Text.grab_focus_without_selecting] for more information.
	@(link_name = "adw_entry_row_grab_focus_without_selecting")
	entry_row_grab_focus_without_selecting :: proc(self: ^EntryRow) -> b32 ---
	// Removes a child from @self.
	@(link_name = "adw_entry_row_remove")
	entry_row_remove :: proc(self: ^EntryRow, widget: ^gtk.Widget) ---
	// Sets whether activating the embedded entry can activate the default widget.
	@(link_name = "adw_entry_row_set_activates_default")
	entry_row_set_activates_default :: proc(self: ^EntryRow, activates: b32) ---
	// Sets Pango attributes to apply to the text of the embedded entry.
	//
	// The [struct@Pango.Attribute]'s `start_index` and `end_index` must refer to
	// the [class@Gtk.EntryBuffer] text, i.e. without the preedit string.
	@(link_name = "adw_entry_row_set_attributes")
	entry_row_set_attributes :: proc(self: ^EntryRow, attributes: ^pango.AttrList) ---
	// Sets whether to suggest emoji replacements on @self.
	//
	// Emoji replacement is done with :-delimited names, like `:heart:`.
	@(link_name = "adw_entry_row_set_enable_emoji_completion")
	entry_row_set_enable_emoji_completion :: proc(self: ^EntryRow, enable_emoji_completion: b32) ---
	// Set additional input hints for @self.
	//
	// Input hints allow input methods to fine-tune their behavior.
	//
	// See also: [property@AdwEntryRow:input-purpose]
	@(link_name = "adw_entry_row_set_input_hints")
	entry_row_set_input_hints :: proc(self: ^EntryRow, hints: gtk.InputHints) ---
	// Sets the input purpose of @self.
	//
	// The input purpose can be used by input methods to adjust their behavior.
	@(link_name = "adw_entry_row_set_input_purpose")
	entry_row_set_input_purpose :: proc(self: ^EntryRow, purpose: gtk.InputPurpose) ---
	// Sets the maximum length of the entry.
	@(link_name = "adw_entry_row_set_max_length")
	entry_row_set_max_length :: proc(self: ^EntryRow, max_length: c.int) ---
	// Sets whether @self can show the apply button.
	//
	// When set to `TRUE`, typing text in the entry will reveal an apply button.
	// Clicking it or pressing the <kbd>Enter</kbd> key will hide the button and
	// emit the [signal@EntryRow::apply] signal.
	//
	// This is useful if changing the entry contents can trigger an expensive
	// operation, e.g. network activity, to avoid triggering it after typing every
	// character.
	@(link_name = "adw_entry_row_set_show_apply_button")
	entry_row_set_show_apply_button :: proc(self: ^EntryRow, show_apply_button: b32) ---
	@(link_name = "adw_enum_list_item_get_type")
	enum_list_item_get_type :: proc() -> c.size_t ---
	// Gets the enum value name.
	@(link_name = "adw_enum_list_item_get_name")
	enum_list_item_get_name :: proc(self: ^EnumListItem) -> cstring ---
	// Gets the enum value nick.
	@(link_name = "adw_enum_list_item_get_nick")
	enum_list_item_get_nick :: proc(self: ^EnumListItem) -> cstring ---
	// Gets the enum value.
	@(link_name = "adw_enum_list_item_get_value")
	enum_list_item_get_value :: proc(self: ^EnumListItem) -> c.int ---
	@(link_name = "adw_enum_list_model_get_type")
	enum_list_model_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwEnumListModel` for @enum_type.
	// return transfer: full, nullable: false
	@(link_name = "adw_enum_list_model_new")
	enum_list_model_new :: proc(enum_type: c.size_t) -> ^EnumListModel ---
	// Finds the position of a given enum value in @self.
	//
	// If the value is not found, [const@Gtk.INVALID_LIST_POSITION] is returned.
	@(link_name = "adw_enum_list_model_find_position")
	enum_list_model_find_position :: proc(self: ^EnumListModel, value: c.int) -> c.uint ---
	// Gets the type of the enum represented by @self.
	@(link_name = "adw_enum_list_model_get_enum_type")
	enum_list_model_get_enum_type :: proc(self: ^EnumListModel) -> c.size_t ---
	@(link_name = "adw_expander_row_get_type")
	expander_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwExpanderRow`.
	@(link_name = "adw_expander_row_new")
	expander_row_new :: proc() -> ^ExpanderRow ---
	// Adds an action widget to @self.
	@(link_name = "adw_expander_row_add_action")
	expander_row_add_action :: proc(self: ^ExpanderRow, widget: ^gtk.Widget) ---
	// Adds a prefix widget to @self.
	@(link_name = "adw_expander_row_add_prefix")
	expander_row_add_prefix :: proc(self: ^ExpanderRow, widget: ^gtk.Widget) ---
	// Adds a widget to @self.
	//
	// The widget will appear in the expanding list below @self.
	@(link_name = "adw_expander_row_add_row")
	expander_row_add_row :: proc(self: ^ExpanderRow, child: ^gtk.Widget) ---
	// Adds an suffix widget to @self.
	@(link_name = "adw_expander_row_add_suffix")
	expander_row_add_suffix :: proc(self: ^ExpanderRow, widget: ^gtk.Widget) ---
	// Gets whether the expansion of @self is enabled.
	@(link_name = "adw_expander_row_get_enable_expansion")
	expander_row_get_enable_expansion :: proc(self: ^ExpanderRow) -> b32 ---
	// Gets whether @self is expanded.
	@(link_name = "adw_expander_row_get_expanded")
	expander_row_get_expanded :: proc(self: ^ExpanderRow) -> b32 ---
	// Gets the icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_expander_row_get_icon_name")
	expander_row_get_icon_name :: proc(self: ^ExpanderRow) -> cstring ---
	// Gets whether the switch enabling the expansion of @self is visible.
	@(link_name = "adw_expander_row_get_show_enable_switch")
	expander_row_get_show_enable_switch :: proc(self: ^ExpanderRow) -> b32 ---
	// Gets the subtitle for @self.
	@(link_name = "adw_expander_row_get_subtitle")
	expander_row_get_subtitle :: proc(self: ^ExpanderRow) -> cstring ---
	// Gets the number of lines at the end of which the subtitle label will be
	// ellipsized.
	@(link_name = "adw_expander_row_get_subtitle_lines")
	expander_row_get_subtitle_lines :: proc(self: ^ExpanderRow) -> c.int ---
	// Gets the number of lines at the end of which the title label will be
	// ellipsized.
	@(link_name = "adw_expander_row_get_title_lines")
	expander_row_get_title_lines :: proc(self: ^ExpanderRow) -> c.int ---
	// Removes a child from @self.
	@(link_name = "adw_expander_row_remove")
	expander_row_remove :: proc(self: ^ExpanderRow, child: ^gtk.Widget) ---
	// Sets whether the expansion of @self is enabled.
	@(link_name = "adw_expander_row_set_enable_expansion")
	expander_row_set_enable_expansion :: proc(self: ^ExpanderRow, enable_expansion: b32) ---
	// Sets whether @self is expanded.
	@(link_name = "adw_expander_row_set_expanded")
	expander_row_set_expanded :: proc(self: ^ExpanderRow, expanded: b32) ---
	// Sets the icon name for @self.
	@(link_name = "adw_expander_row_set_icon_name")
	expander_row_set_icon_name :: proc(self: ^ExpanderRow, icon_name: cstring) ---
	// Sets whether the switch enabling the expansion of @self is visible.
	@(link_name = "adw_expander_row_set_show_enable_switch")
	expander_row_set_show_enable_switch :: proc(self: ^ExpanderRow, show_enable_switch: b32) ---
	// Sets the subtitle for @self.
	//
	// The subtitle is interpreted as Pango markup unless
	// [property@PreferencesRow:use-markup] is set to `FALSE`.
	@(link_name = "adw_expander_row_set_subtitle")
	expander_row_set_subtitle :: proc(self: ^ExpanderRow, subtitle: cstring) ---
	// Sets the number of lines at the end of which the subtitle label will be
	// ellipsized.
	//
	// If the value is 0, the number of lines won't be limited.
	@(link_name = "adw_expander_row_set_subtitle_lines")
	expander_row_set_subtitle_lines :: proc(self: ^ExpanderRow, subtitle_lines: c.int) ---
	// Sets the number of lines at the end of which the title label will be
	// ellipsized.
	//
	// If the value is 0, the number of lines won't be limited.
	@(link_name = "adw_expander_row_set_title_lines")
	expander_row_set_title_lines :: proc(self: ^ExpanderRow, title_lines: c.int) ---
	@(link_name = "adw_flap_get_type")
	flap_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwFlap`.
	@(link_name = "adw_flap_new")
	flap_new :: proc() -> ^Flap ---
	// Gets the content widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_flap_get_content")
	flap_get_content :: proc(self: ^Flap) -> ^gtk.Widget ---
	// Gets the flap widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_flap_get_flap")
	flap_get_flap :: proc(self: ^Flap) -> ^gtk.Widget ---
	// Gets the flap position for @self.
	@(link_name = "adw_flap_get_flap_position")
	flap_get_flap_position :: proc(self: ^Flap) -> gtk.PackType ---
	// Gets the fold transition animation duration for @self, in milliseconds.
	@(link_name = "adw_flap_get_fold_duration")
	flap_get_fold_duration :: proc(self: ^Flap) -> c.uint ---
	// Gets the fold policy for @self.
	@(link_name = "adw_flap_get_fold_policy")
	flap_get_fold_policy :: proc(self: ^Flap) -> FlapFoldPolicy ---
	// Gets the fold threshold policy for @self.
	@(link_name = "adw_flap_get_fold_threshold_policy")
	flap_get_fold_threshold_policy :: proc(self: ^Flap) -> FoldThresholdPolicy ---
	// Gets whether @self is currently folded.
	//
	// See [property@Flap:fold-policy].
	@(link_name = "adw_flap_get_folded")
	flap_get_folded :: proc(self: ^Flap) -> b32 ---
	// Gets whether @self is locked.
	@(link_name = "adw_flap_get_locked")
	flap_get_locked :: proc(self: ^Flap) -> b32 ---
	// Gets whether @self is modal.
	@(link_name = "adw_flap_get_modal")
	flap_get_modal :: proc(self: ^Flap) -> b32 ---
	// Gets whether the flap widget is revealed for @self.
	@(link_name = "adw_flap_get_reveal_flap")
	flap_get_reveal_flap :: proc(self: ^Flap) -> b32 ---
	// Gets the reveal animation spring parameters for @self.
	// return transfer: full, nullable: false
	@(link_name = "adw_flap_get_reveal_params")
	flap_get_reveal_params :: proc(self: ^Flap) -> ^SpringParams ---
	// Gets the current reveal progress for @self.
	//
	// 0 means fully hidden, 1 means fully revealed.
	//
	// See [property@Flap:reveal-flap].
	@(link_name = "adw_flap_get_reveal_progress")
	flap_get_reveal_progress :: proc(self: ^Flap) -> c.double ---
	// Gets the separator widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_flap_get_separator")
	flap_get_separator :: proc(self: ^Flap) -> ^gtk.Widget ---
	// Gets whether @self can be closed with a swipe gesture.
	@(link_name = "adw_flap_get_swipe_to_close")
	flap_get_swipe_to_close :: proc(self: ^Flap) -> b32 ---
	// Gets whether @self can be opened with a swipe gesture.
	@(link_name = "adw_flap_get_swipe_to_open")
	flap_get_swipe_to_open :: proc(self: ^Flap) -> b32 ---
	// Gets the type of animation used for reveal and fold transitions in @self.
	@(link_name = "adw_flap_get_transition_type")
	flap_get_transition_type :: proc(self: ^Flap) -> FlapTransitionType ---
	// Sets the content widget for @self.
	//
	// It's always displayed when unfolded, and partially visible when folded.
	@(link_name = "adw_flap_set_content")
	flap_set_content :: proc(self: ^Flap, content: ^gtk.Widget) ---
	// Sets the flap widget for @self.
	//
	// It's only visible when [property@Flap:reveal-progress] is greater than 0.
	@(link_name = "adw_flap_set_flap")
	flap_set_flap :: proc(self: ^Flap, flap: ^gtk.Widget) ---
	// Sets the flap position for @self.
	//
	// If it's set to [enum@Gtk.PackType.start], the flap is displayed before the
	// content, if [enum@Gtk.PackType.end], it's displayed after the content.
	@(link_name = "adw_flap_set_flap_position")
	flap_set_flap_position :: proc(self: ^Flap, position: gtk.PackType) ---
	// Sets the fold transition animation duration for @self, in milliseconds.
	@(link_name = "adw_flap_set_fold_duration")
	flap_set_fold_duration :: proc(self: ^Flap, duration: c.uint) ---
	// Sets the fold policy for @self.
	@(link_name = "adw_flap_set_fold_policy")
	flap_set_fold_policy :: proc(self: ^Flap, policy: FlapFoldPolicy) ---
	// Sets the fold threshold policy for @self.
	//
	// If set to [enum@Adw.FoldThresholdPolicy.minimum], flap will only fold when
	// the children cannot fit anymore. With [enum@Adw.FoldThresholdPolicy.natural],
	// it will fold as soon as children don't get their natural size.
	//
	// This can be useful if you have a long ellipsizing label and want to let it
	// ellipsize instead of immediately folding.
	@(link_name = "adw_flap_set_fold_threshold_policy")
	flap_set_fold_threshold_policy :: proc(self: ^Flap, policy: FoldThresholdPolicy) ---
	// Sets whether @self is locked.
	//
	// If `FALSE`, folding when the flap is revealed automatically closes it, and
	// unfolding it when the flap is not revealed opens it. If `TRUE`,
	// [property@Flap:reveal-flap] value never changes on its own.
	@(link_name = "adw_flap_set_locked")
	flap_set_locked :: proc(self: ^Flap, locked: b32) ---
	// Sets whether @self is modal.
	//
	// If `TRUE`, clicking the content widget while flap is revealed, as well as
	// pressing the <kbd>Esc</kbd> key, will close the flap. If `FALSE`, clicks are
	// passed through to the content widget.
	@(link_name = "adw_flap_set_modal")
	flap_set_modal :: proc(self: ^Flap, modal: b32) ---
	// Sets whether the flap widget is revealed for @self.
	@(link_name = "adw_flap_set_reveal_flap")
	flap_set_reveal_flap :: proc(self: ^Flap, reveal_flap: b32) ---
	// Sets the reveal animation spring parameters for @self.
	//
	// The default value is equivalent to:
	//
	// ```c
	// adw_spring_params_new (1, 0.5, 500)
	// ```
	@(link_name = "adw_flap_set_reveal_params")
	flap_set_reveal_params :: proc(self: ^Flap, params: ^SpringParams) ---
	// Sets the separator widget for @self.
	//
	// It's displayed between content and flap when there's no shadow to display.
	// When exactly it's visible depends on the [property@Flap:transition-type]
	// value.
	@(link_name = "adw_flap_set_separator")
	flap_set_separator :: proc(self: ^Flap, separator: ^gtk.Widget) ---
	// Sets whether @self can be closed with a swipe gesture.
	//
	// The area that can be swiped depends on the [property@Flap:transition-type]
	// value.
	@(link_name = "adw_flap_set_swipe_to_close")
	flap_set_swipe_to_close :: proc(self: ^Flap, swipe_to_close: b32) ---
	// Sets whether @self can be opened with a swipe gesture.
	//
	// The area that can be swiped depends on the [property@Flap:transition-type]
	// value.
	@(link_name = "adw_flap_set_swipe_to_open")
	flap_set_swipe_to_open :: proc(self: ^Flap, swipe_to_open: b32) ---
	// Sets the type of animation used for reveal and fold transitions in @self.
	//
	// [property@Flap:flap] is transparent by default, which means the content will
	// be seen through it with [enum@Adw.FlapTransitionType.over] transitions; add
	// the [`.background`](style-classes.html#background) style class to it if this
	// is unwanted.
	@(link_name = "adw_flap_set_transition_type")
	flap_set_transition_type :: proc(self: ^Flap, transition_type: FlapTransitionType) ---
	@(link_name = "adw_header_bar_get_type")
	header_bar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwHeaderBar`.
	@(link_name = "adw_header_bar_new")
	header_bar_new :: proc() -> ^HeaderBar ---
	// Gets the policy for aligning the center widget.
	@(link_name = "adw_header_bar_get_centering_policy")
	header_bar_get_centering_policy :: proc(self: ^HeaderBar) -> CenteringPolicy ---
	// Gets the decoration layout for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_header_bar_get_decoration_layout")
	header_bar_get_decoration_layout :: proc(self: ^HeaderBar) -> cstring ---
	// Gets whether @self can show the back button.
	@(link_name = "adw_header_bar_get_show_back_button")
	header_bar_get_show_back_button :: proc(self: ^HeaderBar) -> b32 ---
	// Gets whether to show title buttons at the end of @self.
	@(link_name = "adw_header_bar_get_show_end_title_buttons")
	header_bar_get_show_end_title_buttons :: proc(self: ^HeaderBar) -> b32 ---
	// Gets whether to show title buttons at the start of @self.
	@(link_name = "adw_header_bar_get_show_start_title_buttons")
	header_bar_get_show_start_title_buttons :: proc(self: ^HeaderBar) -> b32 ---
	// Gets whether the title widget should be shown.
	@(link_name = "adw_header_bar_get_show_title")
	header_bar_get_show_title :: proc(self: ^HeaderBar) -> b32 ---
	// Gets the title widget widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_header_bar_get_title_widget")
	header_bar_get_title_widget :: proc(self: ^HeaderBar) -> ^gtk.Widget ---
	// Adds @child to @self, packed with reference to the end of @self.
	@(link_name = "adw_header_bar_pack_end")
	header_bar_pack_end :: proc(self: ^HeaderBar, child: ^gtk.Widget) ---
	// Adds @child to @self, packed with reference to the start of the @self.
	@(link_name = "adw_header_bar_pack_start")
	header_bar_pack_start :: proc(self: ^HeaderBar, child: ^gtk.Widget) ---
	// Removes a child from @self.
	//
	// The child must have been added with [method@HeaderBar.pack_start],
	// [method@HeaderBar.pack_end] or [property@HeaderBar:title-widget].
	@(link_name = "adw_header_bar_remove")
	header_bar_remove :: proc(self: ^HeaderBar, child: ^gtk.Widget) ---
	// Sets the policy for aligning the center widget.
	@(link_name = "adw_header_bar_set_centering_policy")
	header_bar_set_centering_policy :: proc(self: ^HeaderBar, centering_policy: CenteringPolicy) ---
	// Sets the decoration layout for @self.
	//
	// If this property is not set, the
	// [property@Gtk.Settings:gtk-decoration-layout] setting is used.
	//
	// The format of the string is button names, separated by commas. A colon
	// separates the buttons that should appear at the start from those at the end.
	// Recognized button names are minimize, maximize, close and icon (the window
	// icon).
	//
	// For example, “icon:minimize,maximize,close” specifies an icon at the start,
	// and minimize, maximize and close buttons at the end.
	@(link_name = "adw_header_bar_set_decoration_layout")
	header_bar_set_decoration_layout :: proc(self: ^HeaderBar, layout: cstring) ---
	// Sets whether @self can show the back button.
	//
	// The back button will never be shown unless the header bar is placed inside an
	// [class@NavigationView]. Usually, there is no reason to set it to `FALSE`.
	@(link_name = "adw_header_bar_set_show_back_button")
	header_bar_set_show_back_button :: proc(self: ^HeaderBar, show_back_button: b32) ---
	// Sets whether to show title buttons at the end of @self.
	//
	// See [property@HeaderBar:show-start-title-buttons] for the other side.
	//
	// Which buttons are actually shown and where is determined by the
	// [property@HeaderBar:decoration-layout] property, and by the state of the
	// window (e.g. a close button will not be shown if the window can't be closed).
	@(link_name = "adw_header_bar_set_show_end_title_buttons")
	header_bar_set_show_end_title_buttons :: proc(self: ^HeaderBar, setting: b32) ---
	// Sets whether to show title buttons at the start of @self.
	//
	// See [property@HeaderBar:show-end-title-buttons] for the other side.
	//
	// Which buttons are actually shown and where is determined by the
	// [property@HeaderBar:decoration-layout] property, and by the state of the
	// window (e.g. a close button will not be shown if the window can't be closed).
	@(link_name = "adw_header_bar_set_show_start_title_buttons")
	header_bar_set_show_start_title_buttons :: proc(self: ^HeaderBar, setting: b32) ---
	// Sets whether the title widget should be shown.
	@(link_name = "adw_header_bar_set_show_title")
	header_bar_set_show_title :: proc(self: ^HeaderBar, show_title: b32) ---
	// Sets the title widget for @self.
	//
	// When set to `NULL`, the header bar will display the title of the window it
	// is contained in.
	//
	// To use a different title, use [class@WindowTitle]:
	//
	// ```xml
	// <object class="AdwHeaderBar">
	//   <property name="title-widget">
	//     <object class="AdwWindowTitle">
	//       <property name="title" translatable="yes">Title</property>
	//     </object>
	//   </property>
	// </object>
	// ```
	@(link_name = "adw_header_bar_set_title_widget")
	header_bar_set_title_widget :: proc(self: ^HeaderBar, title_widget: ^gtk.Widget) ---
	@(link_name = "adw_inline_view_switcher_get_type")
	inline_view_switcher_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwInlineViewSwitcher`.
	@(link_name = "adw_inline_view_switcher_new")
	inline_view_switcher_new :: proc() -> ^InlineViewSwitcher ---
	// Gets whether the toggles can be smaller than the natural size of their
	// contents.
	@(link_name = "adw_inline_view_switcher_get_can_shrink")
	inline_view_switcher_get_can_shrink :: proc(self: ^InlineViewSwitcher) -> b32 ---
	// Gets the display mode of @self.
	@(link_name = "adw_inline_view_switcher_get_display_mode")
	inline_view_switcher_get_display_mode :: proc(self: ^InlineViewSwitcher) -> InlineViewSwitcherDisplayMode ---
	// Gets whether all toggles within @self take the same size.
	@(link_name = "adw_inline_view_switcher_get_homogeneous")
	inline_view_switcher_get_homogeneous :: proc(self: ^InlineViewSwitcher) -> b32 ---
	// Gets the stack @self controls.
	// return transfer: none, nullable: true
	@(link_name = "adw_inline_view_switcher_get_stack")
	inline_view_switcher_get_stack :: proc(self: ^InlineViewSwitcher) -> ^ViewStack ---
	// Sets whether the toggles can be smaller than the natural size of their
	// contents.
	//
	// If @can_shrink is `TRUE`, the toggle labels will ellipsize.
	//
	// See [property@ToggleGroup:can-shrink].
	@(link_name = "adw_inline_view_switcher_set_can_shrink")
	inline_view_switcher_set_can_shrink :: proc(self: ^InlineViewSwitcher, can_shrink: b32) ---
	// Sets the display mode of @self.
	//
	// Determines what the toggles display: a label, an icon or both.
	//
	// <picture>
	//   <source srcset="inline-view-switcher-display-modes-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="inline-view-switcher-display-modes.png" alt="inline-view-switcher-display-modes">
	// </picture>
	@(link_name = "adw_inline_view_switcher_set_display_mode")
	inline_view_switcher_set_display_mode :: proc(self: ^InlineViewSwitcher, mode: InlineViewSwitcherDisplayMode) ---
	// Sets whether all toggles within @self take the same size.
	@(link_name = "adw_inline_view_switcher_set_homogeneous")
	inline_view_switcher_set_homogeneous :: proc(self: ^InlineViewSwitcher, homogeneous: b32) ---
	// Sets the stack to control.
	@(link_name = "adw_inline_view_switcher_set_stack")
	inline_view_switcher_set_stack :: proc(self: ^InlineViewSwitcher, stack: ^ViewStack) ---
	@(link_name = "adw_layout_get_type")
	layout_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwLayout` that contains @content.
	// return transfer: full, nullable: false
	@(link_name = "adw_layout_new")
	layout_new :: proc(content: ^gtk.Widget) -> ^Layout ---
	// Gets the content widget.
	@(link_name = "adw_layout_get_content")
	layout_get_content :: proc(self: ^Layout) -> ^gtk.Widget ---
	// Gets the name of the layout.
	// return transfer: none, nullable: true
	@(link_name = "adw_layout_get_name")
	layout_get_name :: proc(self: ^Layout) -> cstring ---
	// Sets the name of the layout.
	@(link_name = "adw_layout_set_name")
	layout_set_name :: proc(self: ^Layout, name: cstring) ---
	@(link_name = "adw_layout_slot_get_type")
	layout_slot_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwLayoutSlot` with its ID set to @id.
	@(link_name = "adw_layout_slot_new")
	layout_slot_new :: proc(id: cstring) -> ^LayoutSlot ---
	// Gets the slot id of @self.
	@(link_name = "adw_layout_slot_get_slot_id")
	layout_slot_get_slot_id :: proc(self: ^LayoutSlot) -> cstring ---
	@(link_name = "adw_leaflet_get_type")
	leaflet_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwLeaflet`.
	@(link_name = "adw_leaflet_new")
	leaflet_new :: proc() -> ^Leaflet ---
	// Adds a child to @self.
	@(link_name = "adw_leaflet_append")
	leaflet_append :: proc(self: ^Leaflet, child: ^gtk.Widget) -> ^LeafletPage ---
	// Finds the previous or next navigatable child.
	//
	// This will be the same child [method@Leaflet.navigate] or swipe gestures will
	// navigate to.
	//
	// If there's no child to navigate to, `NULL` will be returned instead.
	//
	// See [property@LeafletPage:navigatable].
	// return transfer: none, nullable: true
	@(link_name = "adw_leaflet_get_adjacent_child")
	leaflet_get_adjacent_child :: proc(self: ^Leaflet, direction: NavigationDirection) -> ^gtk.Widget ---
	// Gets whether gestures and shortcuts for navigating backward are enabled.
	@(link_name = "adw_leaflet_get_can_navigate_back")
	leaflet_get_can_navigate_back :: proc(self: ^Leaflet) -> b32 ---
	// Gets whether gestures and shortcuts for navigating forward are enabled.
	@(link_name = "adw_leaflet_get_can_navigate_forward")
	leaflet_get_can_navigate_forward :: proc(self: ^Leaflet) -> b32 ---
	// Gets whether @self can unfold.
	@(link_name = "adw_leaflet_get_can_unfold")
	leaflet_get_can_unfold :: proc(self: ^Leaflet) -> b32 ---
	// Finds the child of @self with @name.
	//
	// Returns `NULL` if there is no child with this name.
	//
	// See [property@LeafletPage:name].
	// return transfer: none, nullable: true
	@(link_name = "adw_leaflet_get_child_by_name")
	leaflet_get_child_by_name :: proc(self: ^Leaflet, name: cstring) -> ^gtk.Widget ---
	// Gets the child transition spring parameters for @self.
	// return transfer: full, nullable: false
	@(link_name = "adw_leaflet_get_child_transition_params")
	leaflet_get_child_transition_params :: proc(self: ^Leaflet) -> ^SpringParams ---
	// Gets whether a child transition is currently running for @self.
	@(link_name = "adw_leaflet_get_child_transition_running")
	leaflet_get_child_transition_running :: proc(self: ^Leaflet) -> b32 ---
	// Gets the fold threshold policy for @self.
	@(link_name = "adw_leaflet_get_fold_threshold_policy")
	leaflet_get_fold_threshold_policy :: proc(self: ^Leaflet) -> FoldThresholdPolicy ---
	// Gets whether @self is folded.
	//
	// The leaflet will be folded if the size allocated to it is smaller than the
	// sum of the minimum or natural sizes of the children (see
	// [property@Leaflet:fold-threshold-policy]), it will be unfolded otherwise.
	@(link_name = "adw_leaflet_get_folded")
	leaflet_get_folded :: proc(self: ^Leaflet) -> b32 ---
	// Gets whether @self is homogeneous.
	@(link_name = "adw_leaflet_get_homogeneous")
	leaflet_get_homogeneous :: proc(self: ^Leaflet) -> b32 ---
	// Gets the mode transition animation duration for @self.
	@(link_name = "adw_leaflet_get_mode_transition_duration")
	leaflet_get_mode_transition_duration :: proc(self: ^Leaflet) -> c.uint ---
	// Returns the [class@LeafletPage] object for @child.
	@(link_name = "adw_leaflet_get_page")
	leaflet_get_page :: proc(self: ^Leaflet, child: ^gtk.Widget) -> ^LeafletPage ---
	// Returns a [iface@Gio.ListModel] that contains the pages of the leaflet.
	//
	// This can be used to keep an up-to-date view. The model also implements
	// [iface@Gtk.SelectionModel] and can be used to track and change the visible
	// page.
	// return transfer: full, nullable: false
	@(link_name = "adw_leaflet_get_pages")
	leaflet_get_pages :: proc(self: ^Leaflet) -> ^gtk.SelectionModel ---
	// Gets the type of animation used for transitions between modes and children.
	@(link_name = "adw_leaflet_get_transition_type")
	leaflet_get_transition_type :: proc(self: ^Leaflet) -> LeafletTransitionType ---
	// Gets the widget currently visible when the leaflet is folded.
	// return transfer: none, nullable: true
	@(link_name = "adw_leaflet_get_visible_child")
	leaflet_get_visible_child :: proc(self: ^Leaflet) -> ^gtk.Widget ---
	// Gets the name of the currently visible child widget.
	// return transfer: none, nullable: true
	@(link_name = "adw_leaflet_get_visible_child_name")
	leaflet_get_visible_child_name :: proc(self: ^Leaflet) -> cstring ---
	// Inserts @child in the position after @sibling in the list of children.
	//
	// If @sibling is `NULL`, inserts @child at the first position.
	@(link_name = "adw_leaflet_insert_child_after")
	leaflet_insert_child_after :: proc(self: ^Leaflet, child: ^gtk.Widget, sibling: ^gtk.Widget) -> ^LeafletPage ---
	// Navigates to the previous or next child.
	//
	// The child must have the [property@LeafletPage:navigatable] property set to
	// `TRUE`, otherwise it will be skipped.
	//
	// This will be the same child as returned by
	// [method@Leaflet.get_adjacent_child] or navigated to via swipe gestures.
	@(link_name = "adw_leaflet_navigate")
	leaflet_navigate :: proc(self: ^Leaflet, direction: NavigationDirection) -> b32 ---
	// Inserts @child at the first position in @self.
	@(link_name = "adw_leaflet_prepend")
	leaflet_prepend :: proc(self: ^Leaflet, child: ^gtk.Widget) -> ^LeafletPage ---
	// Removes a child widget from @self.
	@(link_name = "adw_leaflet_remove")
	leaflet_remove :: proc(self: ^Leaflet, child: ^gtk.Widget) ---
	// Moves @child to the position after @sibling in the list of children.
	//
	// If @sibling is `NULL`, moves @child to the first position.
	@(link_name = "adw_leaflet_reorder_child_after")
	leaflet_reorder_child_after :: proc(self: ^Leaflet, child: ^gtk.Widget, sibling: ^gtk.Widget) ---
	// Sets whether gestures and shortcuts for navigating backward are enabled.
	//
	// The supported gestures are:
	//
	// - One-finger swipe on touchscreens
	// - Horizontal scrolling on touchpads (usually two-finger swipe)
	// - Back/forward mouse buttons
	//
	// The keyboard back/forward keys are also supported, as well as the
	// <kbd>Alt</kbd>+<kbd>←</kbd> shortcut for horizontal orientation, or
	// <kbd>Alt</kbd>+<kbd>↑</kbd> for vertical orientation.
	//
	// If the orientation is horizontal, for right-to-left locales, gestures and
	// shortcuts are reversed.
	//
	// Only children that have [property@LeafletPage:navigatable] set to `TRUE` can
	// be navigated to.
	@(link_name = "adw_leaflet_set_can_navigate_back")
	leaflet_set_can_navigate_back :: proc(self: ^Leaflet, can_navigate_back: b32) ---
	// Sets whether gestures and shortcuts for navigating forward are enabled.
	//
	// The supported gestures are:
	//
	// - One-finger swipe on touchscreens
	// - Horizontal scrolling on touchpads (usually two-finger swipe)
	// - Back/forward mouse buttons
	//
	// The keyboard back/forward keys are also supported, as well as the
	// <kbd>Alt</kbd>+<kbd>→</kbd> shortcut for horizontal orientation, or
	// <kbd>Alt</kbd>+<kbd>↓</kbd> for vertical orientation.
	//
	// If the orientation is horizontal, for right-to-left locales, gestures and
	// shortcuts are reversed.
	//
	// Only children that have [property@LeafletPage:navigatable] set to `TRUE` can
	// be navigated to.
	@(link_name = "adw_leaflet_set_can_navigate_forward")
	leaflet_set_can_navigate_forward :: proc(self: ^Leaflet, can_navigate_forward: b32) ---
	// Sets whether @self can unfold.
	@(link_name = "adw_leaflet_set_can_unfold")
	leaflet_set_can_unfold :: proc(self: ^Leaflet, can_unfold: b32) ---
	// Sets the child transition spring parameters for @self.
	//
	// The default value is equivalent to:
	//
	// ```c
	// adw_spring_params_new (1, 0.5, 500)
	// ```
	@(link_name = "adw_leaflet_set_child_transition_params")
	leaflet_set_child_transition_params :: proc(self: ^Leaflet, params: ^SpringParams) ---
	// Sets the fold threshold policy for @self.
	//
	// If set to [enum@Adw.FoldThresholdPolicy.minimum], it will only fold when the
	// children cannot fit anymore. With [enum@Adw.FoldThresholdPolicy.natural], it
	// will fold as soon as children don't get their natural size.
	//
	// This can be useful if you have a long ellipsizing label and want to let it
	// ellipsize instead of immediately folding.
	@(link_name = "adw_leaflet_set_fold_threshold_policy")
	leaflet_set_fold_threshold_policy :: proc(self: ^Leaflet, policy: FoldThresholdPolicy) ---
	// Sets @self to be homogeneous or not.
	//
	// If set to `FALSE`, different children can have different size along the
	// opposite orientation.
	@(link_name = "adw_leaflet_set_homogeneous")
	leaflet_set_homogeneous :: proc(self: ^Leaflet, homogeneous: b32) ---
	// Sets the mode transition animation duration for @self.
	@(link_name = "adw_leaflet_set_mode_transition_duration")
	leaflet_set_mode_transition_duration :: proc(self: ^Leaflet, duration: c.uint) ---
	// Sets the type of animation used for transitions between modes and children.
	//
	// The transition type can be changed without problems at runtime, so it is
	// possible to change the animation based on the mode or child that is about to
	// become current.
	@(link_name = "adw_leaflet_set_transition_type")
	leaflet_set_transition_type :: proc(self: ^Leaflet, transition: LeafletTransitionType) ---
	// Sets the widget currently visible when the leaflet is folded.
	//
	// The transition is determined by [property@Leaflet:transition-type] and
	// [property@Leaflet:child-transition-params]. The transition can be cancelled
	// by the user, in which case visible child will change back to the previously
	// visible child.
	@(link_name = "adw_leaflet_set_visible_child")
	leaflet_set_visible_child :: proc(self: ^Leaflet, visible_child: ^gtk.Widget) ---
	// Makes the child with the name @name visible.
	//
	// See [property@Leaflet:visible-child].
	@(link_name = "adw_leaflet_set_visible_child_name")
	leaflet_set_visible_child_name :: proc(self: ^Leaflet, name: cstring) ---
	@(link_name = "adw_leaflet_page_get_type")
	leaflet_page_get_type :: proc() -> c.size_t ---
	// Gets the leaflet child to which @self belongs.
	@(link_name = "adw_leaflet_page_get_child")
	leaflet_page_get_child :: proc(self: ^LeafletPage) -> ^gtk.Widget ---
	// Gets the name of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_leaflet_page_get_name")
	leaflet_page_get_name :: proc(self: ^LeafletPage) -> cstring ---
	// Gets whether the child can be navigated to when folded.
	@(link_name = "adw_leaflet_page_get_navigatable")
	leaflet_page_get_navigatable :: proc(self: ^LeafletPage) -> b32 ---
	// Sets the name of the @self.
	@(link_name = "adw_leaflet_page_set_name")
	leaflet_page_set_name :: proc(self: ^LeafletPage, name: cstring) ---
	// Sets whether @self can be navigated to when folded.
	//
	// If `FALSE`, the child will be ignored by [method@Leaflet.get_adjacent_child],
	// [method@Leaflet.navigate], and swipe gestures.
	//
	// This can be used used to prevent switching to widgets like separators.
	@(link_name = "adw_leaflet_page_set_navigatable")
	leaflet_page_set_navigatable :: proc(self: ^LeafletPage, navigatable: b32) ---
	@(link_name = "adw_message_dialog_get_type")
	message_dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwMessageDialog`.
	//
	// @heading and @body can be set to `NULL`. This can be useful if they need to
	// be formatted or use markup. In that case, set them to `NULL` and call
	// [method@MessageDialog.format_body] or similar methods afterwards:
	//
	// ```c
	// GtkWidget *dialog;
	//
	// dialog = adw_message_dialog_new (parent, _("Replace File?"), NULL);
	// adw_message_dialog_format_body (ADW_MESSAGE_DIALOG (dialog),
	//                                 _("A file named “%s” already exists.  Do you want to replace it?"),
	//                                 filename);
	// ```
	@(link_name = "adw_message_dialog_new")
	message_dialog_new :: proc(parent: ^gtk.Window, heading: cstring, body: cstring) -> ^MessageDialog ---
	// Adds a response with @id and @label to @self.
	//
	// Responses are represented as buttons in the dialog.
	//
	// Response ID must be unique. It will be used in
	// [signal@MessageDialog::response] to tell which response had been activated,
	// as well as to inspect and modify the response later.
	//
	// An embedded underline in @label indicates a mnemonic.
	//
	// [method@MessageDialog.set_response_label] can be used to change the response
	// label after it had been added.
	//
	// [method@MessageDialog.set_response_enabled] and
	// [method@MessageDialog.set_response_appearance] can be used to customize the
	// responses further.
	@(link_name = "adw_message_dialog_add_response")
	message_dialog_add_response :: proc(self: ^MessageDialog, id: cstring, label: cstring) ---
	// This function shows @self to the user.
	@(link_name = "adw_message_dialog_choose")
	message_dialog_choose :: proc(self: ^MessageDialog, cancellable: ^gio.Cancellable, callback: gio.AsyncReadyCallback, user_data: rawptr) ---
	// Finishes the [method@MessageDialog.choose] call and returns the response ID.
	@(link_name = "adw_message_dialog_choose_finish")
	message_dialog_choose_finish :: proc(self: ^MessageDialog, result: ^gio.AsyncResult) -> cstring ---
	// Gets the body text of @self.
	@(link_name = "adw_message_dialog_get_body")
	message_dialog_get_body :: proc(self: ^MessageDialog) -> cstring ---
	// Gets whether the body text of @self includes Pango markup.
	@(link_name = "adw_message_dialog_get_body_use_markup")
	message_dialog_get_body_use_markup :: proc(self: ^MessageDialog) -> b32 ---
	// Gets the ID of the close response of @self.
	@(link_name = "adw_message_dialog_get_close_response")
	message_dialog_get_close_response :: proc(self: ^MessageDialog) -> cstring ---
	// Gets the ID of the default response of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_message_dialog_get_default_response")
	message_dialog_get_default_response :: proc(self: ^MessageDialog) -> cstring ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_message_dialog_get_extra_child")
	message_dialog_get_extra_child :: proc(self: ^MessageDialog) -> ^gtk.Widget ---
	// Gets the heading of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_message_dialog_get_heading")
	message_dialog_get_heading :: proc(self: ^MessageDialog) -> cstring ---
	// Gets whether the heading of @self includes Pango markup.
	@(link_name = "adw_message_dialog_get_heading_use_markup")
	message_dialog_get_heading_use_markup :: proc(self: ^MessageDialog) -> b32 ---
	// Gets the appearance of @response.
	//
	// See [method@MessageDialog.set_response_appearance].
	@(link_name = "adw_message_dialog_get_response_appearance")
	message_dialog_get_response_appearance :: proc(self: ^MessageDialog, response: cstring) -> ResponseAppearance ---
	// Gets whether @response is enabled.
	//
	// See [method@MessageDialog.set_response_enabled].
	@(link_name = "adw_message_dialog_get_response_enabled")
	message_dialog_get_response_enabled :: proc(self: ^MessageDialog, response: cstring) -> b32 ---
	// Gets the label of @response.
	//
	// See [method@MessageDialog.set_response_label].
	@(link_name = "adw_message_dialog_get_response_label")
	message_dialog_get_response_label :: proc(self: ^MessageDialog, response: cstring) -> cstring ---
	// Gets whether @self has a response with the ID @response.
	@(link_name = "adw_message_dialog_has_response")
	message_dialog_has_response :: proc(self: ^MessageDialog, response: cstring) -> b32 ---
	// Removes a response from @self.
	@(link_name = "adw_message_dialog_remove_response")
	message_dialog_remove_response :: proc(self: ^MessageDialog, id: cstring) ---
	// Emits the [signal@MessageDialog::response] signal with the given response ID.
	//
	// Used to indicate that the user has responded to the dialog in some way.
	@(link_name = "adw_message_dialog_response")
	message_dialog_response :: proc(self: ^MessageDialog, response: cstring) ---
	// Sets the body text of @self.
	@(link_name = "adw_message_dialog_set_body")
	message_dialog_set_body :: proc(self: ^MessageDialog, body: cstring) ---
	// Sets whether the body text of @self includes Pango markup.
	//
	// See [func@Pango.parse_markup].
	@(link_name = "adw_message_dialog_set_body_use_markup")
	message_dialog_set_body_use_markup :: proc(self: ^MessageDialog, use_markup: b32) ---
	// Sets the ID of the close response of @self.
	//
	// It will be passed to [signal@MessageDialog::response] if the window is
	// closed by pressing <kbd>Escape</kbd> or with a system action.
	//
	// It doesn't have to correspond to any of the responses in the dialog.
	//
	// The default close response is `close`.
	@(link_name = "adw_message_dialog_set_close_response")
	message_dialog_set_close_response :: proc(self: ^MessageDialog, response: cstring) ---
	// Sets the ID of the default response of @self.
	//
	// The button corresponding to this response will be set as the default widget
	// of @self.
	//
	// If not set, the default widget will not be set, and the last added response
	// will be focused by default.
	//
	// See [property@Gtk.Window:default-widget].
	@(link_name = "adw_message_dialog_set_default_response")
	message_dialog_set_default_response :: proc(self: ^MessageDialog, response: cstring) ---
	// Sets the child widget of @self.
	//
	// The child widget is displayed below the heading and body.
	@(link_name = "adw_message_dialog_set_extra_child")
	message_dialog_set_extra_child :: proc(self: ^MessageDialog, child: ^gtk.Widget) ---
	// Sets the heading of @self.
	@(link_name = "adw_message_dialog_set_heading")
	message_dialog_set_heading :: proc(self: ^MessageDialog, heading: cstring) ---
	// Sets whether the heading of @self includes Pango markup.
	//
	// See [func@Pango.parse_markup].
	@(link_name = "adw_message_dialog_set_heading_use_markup")
	message_dialog_set_heading_use_markup :: proc(self: ^MessageDialog, use_markup: b32) ---
	// Sets the appearance for @response.
	//
	// <picture>
	//   <source srcset="message-dialog-appearance-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="message-dialog-appearance.png" alt="message-dialog-appearance">
	// </picture>
	//
	// Use [enum@Adw.ResponseAppearance.suggested] to mark important responses such
	// as the affirmative action, like the Save button in the example.
	//
	// Use [enum@Adw.ResponseAppearance.destructive] to draw attention to the
	// potentially damaging consequences of using @response. This appearance acts as
	// a warning to the user. The Discard button in the example is using this
	// appearance.
	//
	// The default appearance is [enum@Adw.ResponseAppearance.default].
	//
	// Negative responses like Cancel or Close should use the default appearance.
	@(link_name = "adw_message_dialog_set_response_appearance")
	message_dialog_set_response_appearance :: proc(self: ^MessageDialog, response: cstring, appearance: ResponseAppearance) ---
	// Sets whether @response is enabled.
	//
	// If @response is not enabled, the corresponding button will have
	// [property@Gtk.Widget:sensitive] set to `FALSE` and it can't be activated as
	// a default response.
	//
	// @response can still be used as [property@MessageDialog:close-response] while
	// it's not enabled.
	//
	// Responses are enabled by default.
	@(link_name = "adw_message_dialog_set_response_enabled")
	message_dialog_set_response_enabled :: proc(self: ^MessageDialog, response: cstring, enabled: b32) ---
	// Sets the label of @response to @label.
	//
	// Labels are displayed on the dialog buttons. An embedded underline in @label
	// indicates a mnemonic.
	@(link_name = "adw_message_dialog_set_response_label")
	message_dialog_set_response_label :: proc(self: ^MessageDialog, response: cstring, label: cstring) ---
	@(link_name = "adw_multi_layout_view_get_type")
	multi_layout_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwMultiLayoutView`.
	@(link_name = "adw_multi_layout_view_new")
	multi_layout_view_new :: proc() -> ^MultiLayoutView ---
	// Adds @layout to @self.
	@(link_name = "adw_multi_layout_view_add_layout")
	multi_layout_view_add_layout :: proc(self: ^MultiLayoutView, layout: ^Layout) ---
	// Gets the child for @id to @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_multi_layout_view_get_child")
	multi_layout_view_get_child :: proc(self: ^MultiLayoutView, id: cstring) -> ^gtk.Widget ---
	// Gets the currently used layout of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_multi_layout_view_get_layout")
	multi_layout_view_get_layout :: proc(self: ^MultiLayoutView) -> ^Layout ---
	// Gets layout with the name @name from @self, or `NULL` if it doesn't exist.
	//
	// See [property@Layout:name].
	// return transfer: none, nullable: true
	@(link_name = "adw_multi_layout_view_get_layout_by_name")
	multi_layout_view_get_layout_by_name :: proc(self: ^MultiLayoutView, name: cstring) -> ^Layout ---
	// Returns the name of the currently used layout of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_multi_layout_view_get_layout_name")
	multi_layout_view_get_layout_name :: proc(self: ^MultiLayoutView) -> cstring ---
	// Removes @layout from @self.
	@(link_name = "adw_multi_layout_view_remove_layout")
	multi_layout_view_remove_layout :: proc(self: ^MultiLayoutView, layout: ^Layout) ---
	// Sets @child as the child for @id in @self.
	//
	// When changing layouts, it will be inserted into the slot with @id.
	@(link_name = "adw_multi_layout_view_set_child")
	multi_layout_view_set_child :: proc(self: ^MultiLayoutView, id: cstring, child: ^gtk.Widget) ---
	// Makes @layout the current layout of @self.
	@(link_name = "adw_multi_layout_view_set_layout")
	multi_layout_view_set_layout :: proc(self: ^MultiLayoutView, layout: ^Layout) ---
	// Makes the layout with @name the current layout of @self.
	//
	// See [property@Layout:name].
	@(link_name = "adw_multi_layout_view_set_layout_name")
	multi_layout_view_set_layout_name :: proc(self: ^MultiLayoutView, name: cstring) ---
	@(link_name = "adw_navigation_page_get_type")
	navigation_page_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwNavigationPage`.
	@(link_name = "adw_navigation_page_new")
	navigation_page_new :: proc(child: ^gtk.Widget, title: cstring) -> ^NavigationPage ---
	// Creates a new `AdwNavigationPage` with provided tag.
	@(link_name = "adw_navigation_page_new_with_tag")
	navigation_page_new_with_tag :: proc(child: ^gtk.Widget, title: cstring, tag: cstring) -> ^NavigationPage ---
	// Gets whether @self can be popped from navigation stack.
	@(link_name = "adw_navigation_page_get_can_pop")
	navigation_page_get_can_pop :: proc(self: ^NavigationPage) -> b32 ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_page_get_child")
	navigation_page_get_child :: proc(self: ^NavigationPage) -> ^gtk.Widget ---
	// Gets the tag of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_page_get_tag")
	navigation_page_get_tag :: proc(self: ^NavigationPage) -> cstring ---
	// Gets the title of @self.
	@(link_name = "adw_navigation_page_get_title")
	navigation_page_get_title :: proc(self: ^NavigationPage) -> cstring ---
	// Sets whether @self can be popped from navigation stack.
	//
	// Set it to `FALSE` to disable shortcuts and gestures, as well as remove the
	// back button from [class@HeaderBar].
	//
	// Manually calling [method@NavigationView.pop] or using the `navigation.pop`
	// action will still work.
	//
	// See [property@HeaderBar:show-back-button] for removing only the back button,
	// but not shortcuts.
	@(link_name = "adw_navigation_page_set_can_pop")
	navigation_page_set_can_pop :: proc(self: ^NavigationPage, can_pop: b32) ---
	// Sets the child widget of @self.
	@(link_name = "adw_navigation_page_set_child")
	navigation_page_set_child :: proc(self: ^NavigationPage, child: ^gtk.Widget) ---
	// Sets the tag for @self.
	//
	// The tag can be used to retrieve the page with
	// [method@NavigationView.find_page], as well as with
	// [method@NavigationView.push_by_tag], [method@NavigationView.pop_to_tag] or
	// [method@NavigationView.replace_with_tags].
	//
	// Tags must be unique within each [class@NavigationView].
	//
	// The tag also must be set to use the `navigation.push` action.
	@(link_name = "adw_navigation_page_set_tag")
	navigation_page_set_tag :: proc(self: ^NavigationPage, tag: cstring) ---
	// Sets the title of @self.
	//
	// It's displayed in [class@HeaderBar] instead of the window title, and used as
	// the tooltip on the next page's back button, as well as by screen reader.
	@(link_name = "adw_navigation_page_set_title")
	navigation_page_set_title :: proc(self: ^NavigationPage, title: cstring) ---
	@(link_name = "adw_navigation_split_view_get_type")
	navigation_split_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwNavigationSplitView`.
	@(link_name = "adw_navigation_split_view_new")
	navigation_split_view_new :: proc() -> ^NavigationSplitView ---
	// Gets whether @self is collapsed.
	@(link_name = "adw_navigation_split_view_get_collapsed")
	navigation_split_view_get_collapsed :: proc(self: ^NavigationSplitView) -> b32 ---
	// Sets the content widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_split_view_get_content")
	navigation_split_view_get_content :: proc(self: ^NavigationSplitView) -> ^NavigationPage ---
	// Gets the maximum sidebar width for @self.
	@(link_name = "adw_navigation_split_view_get_max_sidebar_width")
	navigation_split_view_get_max_sidebar_width :: proc(self: ^NavigationSplitView) -> c.double ---
	// Gets the minimum sidebar width for @self.
	@(link_name = "adw_navigation_split_view_get_min_sidebar_width")
	navigation_split_view_get_min_sidebar_width :: proc(self: ^NavigationSplitView) -> c.double ---
	// Gets which page is visible when @self is collapsed.
	@(link_name = "adw_navigation_split_view_get_show_content")
	navigation_split_view_get_show_content :: proc(self: ^NavigationSplitView) -> b32 ---
	// Gets the sidebar widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_split_view_get_sidebar")
	navigation_split_view_get_sidebar :: proc(self: ^NavigationSplitView) -> ^NavigationPage ---
	// Gets the sidebar position for @self.
	@(link_name = "adw_navigation_split_view_get_sidebar_position")
	navigation_split_view_get_sidebar_position :: proc(self: ^NavigationSplitView) -> gtk.PackType ---
	// Gets the preferred sidebar width fraction for @self.
	@(link_name = "adw_navigation_split_view_get_sidebar_width_fraction")
	navigation_split_view_get_sidebar_width_fraction :: proc(self: ^NavigationSplitView) -> c.double ---
	// Gets the length unit for minimum and maximum sidebar widths.
	@(link_name = "adw_navigation_split_view_get_sidebar_width_unit")
	navigation_split_view_get_sidebar_width_unit :: proc(self: ^NavigationSplitView) -> LengthUnit ---
	// Sets whether @self is collapsed.
	//
	// When collapsed, the children are put inside an [class@NavigationView],
	// otherwise they are displayed side by side.
	//
	// The [property@NavigationSplitView:show-content] controls which child is
	// visible while collapsed.
	@(link_name = "adw_navigation_split_view_set_collapsed")
	navigation_split_view_set_collapsed :: proc(self: ^NavigationSplitView, collapsed: b32) ---
	// Sets the content widget for @self.
	@(link_name = "adw_navigation_split_view_set_content")
	navigation_split_view_set_content :: proc(self: ^NavigationSplitView, content: ^NavigationPage) ---
	// Sets the maximum sidebar width for @self.
	//
	// Maximum width is affected by
	// [property@NavigationSplitView:sidebar-width-unit].
	//
	// The sidebar widget can still be allocated with larger width if its own
	// minimum width exceeds it.
	@(link_name = "adw_navigation_split_view_set_max_sidebar_width")
	navigation_split_view_set_max_sidebar_width :: proc(self: ^NavigationSplitView, width: c.double) ---
	// Sets the minimum sidebar width for @self.
	//
	// Minimum width is affected by
	// [property@NavigationSplitView:sidebar-width-unit].
	//
	// The sidebar widget can still be allocated with larger width if its own
	// minimum width exceeds it.
	@(link_name = "adw_navigation_split_view_set_min_sidebar_width")
	navigation_split_view_set_min_sidebar_width :: proc(self: ^NavigationSplitView, width: c.double) ---
	// Sets which page is visible when @self is collapsed.
	//
	// If set to `TRUE`, the content widget will be the visible page when
	// [property@NavigationSplitView:collapsed] is `TRUE`; otherwise the sidebar
	// widget will be visible.
	//
	// If the split view is already collapsed, the visible page changes immediately.
	@(link_name = "adw_navigation_split_view_set_show_content")
	navigation_split_view_set_show_content :: proc(self: ^NavigationSplitView, show_content: b32) ---
	// Sets the sidebar widget for @self.
	@(link_name = "adw_navigation_split_view_set_sidebar")
	navigation_split_view_set_sidebar :: proc(self: ^NavigationSplitView, sidebar: ^NavigationPage) ---
	// Sets the sidebar position for @self.
	//
	// If set to [enum@Gtk.PackType.start], the sidebar is displayed before the
	// content, and the sidebar will be the root page when collapsed.
	//
	// If set to [enum@Gtk.PackType.end], the sidebar is displayed after the
	// content, and the content will be the root page.
	@(link_name = "adw_navigation_split_view_set_sidebar_position")
	navigation_split_view_set_sidebar_position :: proc(self: ^NavigationSplitView, position: gtk.PackType) ---
	// Sets the preferred sidebar width as a fraction of the total width of @self.
	//
	// The preferred width is additionally limited by
	// [property@NavigationSplitView:min-sidebar-width] and
	// [property@NavigationSplitView:max-sidebar-width].
	//
	// The sidebar widget can be allocated with larger width if its own minimum
	// width exceeds the preferred width.
	@(link_name = "adw_navigation_split_view_set_sidebar_width_fraction")
	navigation_split_view_set_sidebar_width_fraction :: proc(self: ^NavigationSplitView, fraction: c.double) ---
	// Sets the length unit for minimum and maximum sidebar widths.
	//
	// See [property@NavigationSplitView:min-sidebar-width] and
	// [property@NavigationSplitView:max-sidebar-width].
	@(link_name = "adw_navigation_split_view_set_sidebar_width_unit")
	navigation_split_view_set_sidebar_width_unit :: proc(self: ^NavigationSplitView, unit: LengthUnit) ---
	@(link_name = "adw_navigation_view_get_type")
	navigation_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwNavigationView`.
	@(link_name = "adw_navigation_view_new")
	navigation_view_new :: proc() -> ^NavigationView ---
	// Permanently adds @page to @self.
	//
	// Any page that has been added will stay in @self even after being popped from
	// the navigation stack.
	//
	// Adding a page while no page is visible will automatically push it to the
	// navigation stack.
	//
	// See [method@NavigationView.remove].
	@(link_name = "adw_navigation_view_add")
	navigation_view_add :: proc(self: ^NavigationView, page: ^NavigationPage) ---
	// Finds a page in @self by its tag.
	//
	// See [property@NavigationPage:tag].
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_view_find_page")
	navigation_view_find_page :: proc(self: ^NavigationView, tag: cstring) -> ^NavigationPage ---
	// Gets whether @self animates page transitions.
	@(link_name = "adw_navigation_view_get_animate_transitions")
	navigation_view_get_animate_transitions :: proc(self: ^NavigationView) -> b32 ---
	// Gets whether @self is horizontally homogeneous.
	@(link_name = "adw_navigation_view_get_hhomogeneous")
	navigation_view_get_hhomogeneous :: proc(self: ^NavigationView) -> b32 ---
	// Returns a [iface@Gio.ListModel] that contains the pages in navigation stack.
	//
	// The pages are sorted from root page to visible page.
	//
	// This can be used to keep an up-to-date view.
	// return transfer: full, nullable: false
	@(link_name = "adw_navigation_view_get_navigation_stack")
	navigation_view_get_navigation_stack :: proc(self: ^NavigationView) -> ^gio.ListModel ---
	// Gets whether pressing Escape pops the current page on @self.
	@(link_name = "adw_navigation_view_get_pop_on_escape")
	navigation_view_get_pop_on_escape :: proc(self: ^NavigationView) -> b32 ---
	// Gets the previous page for @page.
	//
	// If @page is in the navigation stack, returns the page popping @page will
	// reveal.
	//
	// If @page is the root page or is not in the navigation stack, returns `NULL`.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_view_get_previous_page")
	navigation_view_get_previous_page :: proc(self: ^NavigationView, page: ^NavigationPage) -> ^NavigationPage ---
	// Gets whether @self is vertically homogeneous.
	@(link_name = "adw_navigation_view_get_vhomogeneous")
	navigation_view_get_vhomogeneous :: proc(self: ^NavigationView) -> b32 ---
	// Gets the currently visible page in @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_view_get_visible_page")
	navigation_view_get_visible_page :: proc(self: ^NavigationView) -> ^NavigationPage ---
	// Gets the tag of the currently visible page in @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_navigation_view_get_visible_page_tag")
	navigation_view_get_visible_page_tag :: proc(self: ^NavigationView) -> cstring ---
	// Pops the visible page from the navigation stack.
	//
	// Does nothing if the navigation stack contains less than two pages.
	//
	// If [method@NavigationView.add] hasn't been called, the page is automatically
	// removed.
	//
	// [signal@NavigationView::popped] will be emitted for the current visible page.
	//
	// See [method@NavigationView.pop_to_page] and
	// [method@NavigationView.pop_to_tag].
	@(link_name = "adw_navigation_view_pop")
	navigation_view_pop :: proc(self: ^NavigationView) -> b32 ---
	// Pops pages from the navigation stack until @page is visible.
	//
	// @page must be in the navigation stack.
	//
	// If [method@NavigationView.add] hasn't been called for any of the popped pages,
	// they are automatically removed.
	//
	// [signal@NavigationView::popped] will be be emitted for each of the popped
	// pages.
	//
	// See [method@NavigationView.pop] and [method@NavigationView.pop_to_tag].
	@(link_name = "adw_navigation_view_pop_to_page")
	navigation_view_pop_to_page :: proc(self: ^NavigationView, page: ^NavigationPage) -> b32 ---
	// Pops pages from the navigation stack until page with the tag @tag is visible.
	//
	// The page must be in the navigation stack.
	//
	// If [method@NavigationView.add] hasn't been called for any of the popped pages,
	// they are automatically removed.
	//
	// [signal@NavigationView::popped] will be emitted for each of the popped pages.
	//
	// See [method@NavigationView.pop_to_page] and [property@NavigationPage:tag].
	@(link_name = "adw_navigation_view_pop_to_tag")
	navigation_view_pop_to_tag :: proc(self: ^NavigationView, tag: cstring) -> b32 ---
	// Pushes @page onto the navigation stack.
	//
	// If [method@NavigationView.add] hasn't been called, the page is automatically
	// removed once it's popped.
	//
	// [signal@NavigationView::pushed] will be emitted for @page.
	//
	// See [method@NavigationView.push_by_tag].
	@(link_name = "adw_navigation_view_push")
	navigation_view_push :: proc(self: ^NavigationView, page: ^NavigationPage) ---
	// Pushes the page with the tag @tag onto the navigation stack.
	//
	// If [method@NavigationView.add] hasn't been called, the page is automatically
	// removed once it's popped.
	//
	// [signal@NavigationView::pushed] will be emitted for the page.
	//
	// See [method@NavigationView.push] and [property@NavigationPage:tag].
	@(link_name = "adw_navigation_view_push_by_tag")
	navigation_view_push_by_tag :: proc(self: ^NavigationView, tag: cstring) ---
	// Removes @page from @self.
	//
	// If @page is currently in the navigation stack, it will be removed once it's
	// popped. Otherwise, it's removed immediately.
	//
	// See [method@NavigationView.add].
	@(link_name = "adw_navigation_view_remove")
	navigation_view_remove :: proc(self: ^NavigationView, page: ^NavigationPage) ---
	// Replaces the current navigation stack with @pages.
	//
	// The last page becomes the visible page.
	//
	// Replacing the navigation stack has no animation.
	//
	// If [method@NavigationView.add] hasn't been called for any pages that are no
	// longer in the navigation stack, they are automatically removed.
	//
	// @n_pages can be 0, in that case no page will be visible after calling this
	// method. This can be useful for removing all pages from @self.
	//
	// The [signal@NavigationView::replaced] signal will be emitted.
	//
	// See [method@NavigationView.replace_with_tags].
	@(link_name = "adw_navigation_view_replace")
	navigation_view_replace_c :: proc(self: ^NavigationView, pages: [^]^NavigationPage, n_pages: c.int) ---
	// Replaces the current navigation stack with pages with the tags @tags.
	//
	// The last page becomes the visible page.
	//
	// Replacing the navigation stack has no animation.
	//
	// If [method@NavigationView.add] hasn't been called for any pages that are no
	// longer in the navigation stack, they are automatically removed.
	//
	// @n_tags can be 0, in that case no page will be visible after calling this
	// method. This can be useful for removing all pages from @self.
	//
	// The [signal@NavigationView::replaced] signal will be emitted.
	//
	// See [method@NavigationView.replace] and [property@NavigationPage:tag].
	@(link_name = "adw_navigation_view_replace_with_tags")
	navigation_view_replace_with_tags_c :: proc(self: ^NavigationView, tags: [^]cstring, n_tags: c.int) ---
	// Sets whether @self should animate page transitions.
	//
	// Gesture-based transitions are always animated.
	@(link_name = "adw_navigation_view_set_animate_transitions")
	navigation_view_set_animate_transitions :: proc(self: ^NavigationView, animate_transitions: b32) ---
	// Sets @self to be horizontally homogeneous or not.
	//
	// If the view is horizontally homogeneous, it allocates the same width for
	// all pages.
	//
	// If it's not, the view may change width when a different page becomes visible.
	@(link_name = "adw_navigation_view_set_hhomogeneous")
	navigation_view_set_hhomogeneous :: proc(self: ^NavigationView, hhomogeneous: b32) ---
	// Sets whether pressing Escape pops the current page on @self.
	//
	// Applications using `AdwNavigationView` to implement a browser may want to
	// disable it.
	@(link_name = "adw_navigation_view_set_pop_on_escape")
	navigation_view_set_pop_on_escape :: proc(self: ^NavigationView, pop_on_escape: b32) ---
	// Sets @self to be vertically homogeneous or not.
	//
	// If the view is vertically homogeneous, it allocates the same height for
	// all pages.
	//
	// If it's not, the view may change height when a different page becomes
	// visible.
	@(link_name = "adw_navigation_view_set_vhomogeneous")
	navigation_view_set_vhomogeneous :: proc(self: ^NavigationView, vhomogeneous: b32) ---
	@(link_name = "adw_none_animation_target_get_type")
	none_animation_target_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwAnimationTarget` that doesn't do anything.
	// return transfer: full, nullable: false
	@(link_name = "adw_none_animation_target_new")
	none_animation_target_new :: proc() -> ^NoneAnimationTarget ---
	@(link_name = "adw_overlay_split_view_get_type")
	overlay_split_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwOverlaySplitView`.
	@(link_name = "adw_overlay_split_view_new")
	overlay_split_view_new :: proc() -> ^OverlaySplitView ---
	// Gets whether @self is collapsed.
	@(link_name = "adw_overlay_split_view_get_collapsed")
	overlay_split_view_get_collapsed :: proc(self: ^OverlaySplitView) -> b32 ---
	// Gets the content widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_overlay_split_view_get_content")
	overlay_split_view_get_content :: proc(self: ^OverlaySplitView) -> ^gtk.Widget ---
	// Gets whether @self can be closed with a swipe gesture.
	@(link_name = "adw_overlay_split_view_get_enable_hide_gesture")
	overlay_split_view_get_enable_hide_gesture :: proc(self: ^OverlaySplitView) -> b32 ---
	// Gets whether @self can be opened with an edge swipe gesture.
	@(link_name = "adw_overlay_split_view_get_enable_show_gesture")
	overlay_split_view_get_enable_show_gesture :: proc(self: ^OverlaySplitView) -> b32 ---
	// Gets the maximum sidebar width for @self.
	@(link_name = "adw_overlay_split_view_get_max_sidebar_width")
	overlay_split_view_get_max_sidebar_width :: proc(self: ^OverlaySplitView) -> c.double ---
	// Gets the minimum sidebar width for @self.
	@(link_name = "adw_overlay_split_view_get_min_sidebar_width")
	overlay_split_view_get_min_sidebar_width :: proc(self: ^OverlaySplitView) -> c.double ---
	// Gets whether the sidebar widget is pinned for @self.
	@(link_name = "adw_overlay_split_view_get_pin_sidebar")
	overlay_split_view_get_pin_sidebar :: proc(self: ^OverlaySplitView) -> b32 ---
	// Gets whether the sidebar widget is shown for @self.
	@(link_name = "adw_overlay_split_view_get_show_sidebar")
	overlay_split_view_get_show_sidebar :: proc(self: ^OverlaySplitView) -> b32 ---
	// Gets the sidebar widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_overlay_split_view_get_sidebar")
	overlay_split_view_get_sidebar :: proc(self: ^OverlaySplitView) -> ^gtk.Widget ---
	// Gets the sidebar position for @self.
	@(link_name = "adw_overlay_split_view_get_sidebar_position")
	overlay_split_view_get_sidebar_position :: proc(self: ^OverlaySplitView) -> gtk.PackType ---
	// Gets the preferred sidebar width fraction for @self.
	@(link_name = "adw_overlay_split_view_get_sidebar_width_fraction")
	overlay_split_view_get_sidebar_width_fraction :: proc(self: ^OverlaySplitView) -> c.double ---
	// Gets the length unit for minimum and maximum sidebar widths.
	@(link_name = "adw_overlay_split_view_get_sidebar_width_unit")
	overlay_split_view_get_sidebar_width_unit :: proc(self: ^OverlaySplitView) -> LengthUnit ---
	// Sets whether @self view is collapsed.
	//
	// When collapsed, the sidebar widget is presented as an overlay above the
	// content widget, otherwise they are displayed side by side.
	@(link_name = "adw_overlay_split_view_set_collapsed")
	overlay_split_view_set_collapsed :: proc(self: ^OverlaySplitView, collapsed: b32) ---
	// Sets the content widget for @self.
	@(link_name = "adw_overlay_split_view_set_content")
	overlay_split_view_set_content :: proc(self: ^OverlaySplitView, content: ^gtk.Widget) ---
	// Sets whether @self can be closed with a swipe gesture.
	//
	// Only touchscreen swipes are supported.
	@(link_name = "adw_overlay_split_view_set_enable_hide_gesture")
	overlay_split_view_set_enable_hide_gesture :: proc(self: ^OverlaySplitView, enable_hide_gesture: b32) ---
	// Sets whether @self can be opened with an edge swipe gesture.
	//
	// Only touchscreen swipes are supported.
	@(link_name = "adw_overlay_split_view_set_enable_show_gesture")
	overlay_split_view_set_enable_show_gesture :: proc(self: ^OverlaySplitView, enable_show_gesture: b32) ---
	// Sets the maximum sidebar width for @self.
	//
	// Maximum width is affected by [property@OverlaySplitView:sidebar-width-unit].
	//
	// The sidebar widget can still be allocated with larger width if its own
	// minimum width exceeds it.
	@(link_name = "adw_overlay_split_view_set_max_sidebar_width")
	overlay_split_view_set_max_sidebar_width :: proc(self: ^OverlaySplitView, width: c.double) ---
	// Sets the minimum sidebar width for @self.
	//
	// Minimum width is affected by [property@OverlaySplitView:sidebar-width-unit].
	//
	// The sidebar widget can still be allocated with larger width if its own
	// minimum width exceeds it.
	@(link_name = "adw_overlay_split_view_set_min_sidebar_width")
	overlay_split_view_set_min_sidebar_width :: proc(self: ^OverlaySplitView, width: c.double) ---
	// Sets whether the sidebar widget is pinned for @self.
	//
	// By default, collapsing @self automatically hides the sidebar widget, and
	// uncollapsing it shows the sidebar. If set to `TRUE`, sidebar visibility never
	// changes on its own.
	@(link_name = "adw_overlay_split_view_set_pin_sidebar")
	overlay_split_view_set_pin_sidebar :: proc(self: ^OverlaySplitView, pin_sidebar: b32) ---
	// Sets whether the sidebar widget is shown for @self.
	@(link_name = "adw_overlay_split_view_set_show_sidebar")
	overlay_split_view_set_show_sidebar :: proc(self: ^OverlaySplitView, show_sidebar: b32) ---
	// Sets the sidebar widget for @self.
	@(link_name = "adw_overlay_split_view_set_sidebar")
	overlay_split_view_set_sidebar :: proc(self: ^OverlaySplitView, sidebar: ^gtk.Widget) ---
	// Sets the sidebar position for @self.
	//
	// If it's set to [enum@Gtk.PackType.start], the sidebar is displayed before the
	// content; if [enum@Gtk.PackType.end], it's displayed after the content.
	@(link_name = "adw_overlay_split_view_set_sidebar_position")
	overlay_split_view_set_sidebar_position :: proc(self: ^OverlaySplitView, position: gtk.PackType) ---
	// Sets the preferred sidebar width as a fraction of the total width of @self.
	//
	// The preferred width is additionally limited by
	// [property@OverlaySplitView:min-sidebar-width] and
	// [property@OverlaySplitView:max-sidebar-width].
	//
	// The sidebar widget can be allocated with larger width if its own minimum
	// width exceeds the preferred width.
	@(link_name = "adw_overlay_split_view_set_sidebar_width_fraction")
	overlay_split_view_set_sidebar_width_fraction :: proc(self: ^OverlaySplitView, fraction: c.double) ---
	// Sets the length unit for minimum and maximum sidebar widths.
	//
	// See [property@OverlaySplitView:min-sidebar-width] and
	// [property@OverlaySplitView:max-sidebar-width].
	@(link_name = "adw_overlay_split_view_set_sidebar_width_unit")
	overlay_split_view_set_sidebar_width_unit :: proc(self: ^OverlaySplitView, unit: LengthUnit) ---
	@(link_name = "adw_password_entry_row_get_type")
	password_entry_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPasswordEntryRow`.
	@(link_name = "adw_password_entry_row_new")
	password_entry_row_new :: proc() -> ^PasswordEntryRow ---
	@(link_name = "adw_preferences_dialog_get_type")
	preferences_dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPreferencesDialog`.
	@(link_name = "adw_preferences_dialog_new")
	preferences_dialog_new :: proc() -> ^PreferencesDialog ---
	// Adds a preferences page to @self.
	@(link_name = "adw_preferences_dialog_add")
	preferences_dialog_add :: proc(self: ^PreferencesDialog, page: ^PreferencesPage) ---
	// Displays @toast.
	//
	// See [method@ToastOverlay.add_toast].
	@(link_name = "adw_preferences_dialog_add_toast")
	preferences_dialog_add_toast :: proc(self: ^PreferencesDialog, toast: ^Toast) ---
	// Gets whether search is enabled for @self.
	@(link_name = "adw_preferences_dialog_get_search_enabled")
	preferences_dialog_get_search_enabled :: proc(self: ^PreferencesDialog) -> b32 ---
	// Gets the currently visible page of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_dialog_get_visible_page")
	preferences_dialog_get_visible_page :: proc(self: ^PreferencesDialog) -> ^PreferencesPage ---
	// Gets the name of currently visible page of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_dialog_get_visible_page_name")
	preferences_dialog_get_visible_page_name :: proc(self: ^PreferencesDialog) -> cstring ---
	// Pop the visible page from the subpage stack of @self.
	@(link_name = "adw_preferences_dialog_pop_subpage")
	preferences_dialog_pop_subpage :: proc(self: ^PreferencesDialog) -> b32 ---
	// Pushes @page onto the subpage stack of @self.
	//
	// The page will be automatically removed when popped.
	@(link_name = "adw_preferences_dialog_push_subpage")
	preferences_dialog_push_subpage :: proc(self: ^PreferencesDialog, page: ^NavigationPage) ---
	// Removes a page from @self.
	@(link_name = "adw_preferences_dialog_remove")
	preferences_dialog_remove :: proc(self: ^PreferencesDialog, page: ^PreferencesPage) ---
	// Sets whether search is enabled for @self.
	@(link_name = "adw_preferences_dialog_set_search_enabled")
	preferences_dialog_set_search_enabled :: proc(self: ^PreferencesDialog, search_enabled: b32) ---
	// Makes @page the visible page of @self.
	@(link_name = "adw_preferences_dialog_set_visible_page")
	preferences_dialog_set_visible_page :: proc(self: ^PreferencesDialog, page: ^PreferencesPage) ---
	// Makes the page with the given name visible.
	//
	// See [property@PreferencesDialog:visible-page].
	@(link_name = "adw_preferences_dialog_set_visible_page_name")
	preferences_dialog_set_visible_page_name :: proc(self: ^PreferencesDialog, name: cstring) ---
	@(link_name = "adw_preferences_group_get_type")
	preferences_group_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPreferencesGroup`.
	@(link_name = "adw_preferences_group_new")
	preferences_group_new :: proc() -> ^PreferencesGroup ---
	// Adds a child to @self.
	@(link_name = "adw_preferences_group_add")
	preferences_group_add :: proc(self: ^PreferencesGroup, child: ^gtk.Widget) ---
	// Binds @model to @self.
	//
	// See [method@Gtk.ListBox.bind_model].
	@(link_name = "adw_preferences_group_bind_model")
	preferences_group_bind_model :: proc(self: ^PreferencesGroup, model: ^gio.ListModel, create_row_func: gtk.ListBoxCreateWidgetFunc, user_data: rawptr, user_data_free_func: glib.DestroyNotify) ---
	// Gets the description of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_group_get_description")
	preferences_group_get_description :: proc(self: ^PreferencesGroup) -> cstring ---
	// Gets the suffix for @self's header.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_group_get_header_suffix")
	preferences_group_get_header_suffix :: proc(self: ^PreferencesGroup) -> ^gtk.Widget ---
	// Gets the row at @index.
	//
	// Can return `NULL` if @index is larger than the number of rows in the group.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_group_get_row")
	preferences_group_get_row :: proc(self: ^PreferencesGroup, index: c.uint) -> ^gtk.Widget ---
	// Gets whether @self's rows are separated.
	@(link_name = "adw_preferences_group_get_separate_rows")
	preferences_group_get_separate_rows :: proc(self: ^PreferencesGroup) -> b32 ---
	// Gets the title of @self.
	@(link_name = "adw_preferences_group_get_title")
	preferences_group_get_title :: proc(self: ^PreferencesGroup) -> cstring ---
	// Removes a child from @self.
	@(link_name = "adw_preferences_group_remove")
	preferences_group_remove :: proc(self: ^PreferencesGroup, child: ^gtk.Widget) ---
	// Sets the description for @self.
	@(link_name = "adw_preferences_group_set_description")
	preferences_group_set_description :: proc(self: ^PreferencesGroup, description: cstring) ---
	// Sets the suffix for @self's header.
	//
	// Displayed above the list, next to the title and description.
	//
	// Suffixes are commonly used to show a button or a spinner for the whole group.
	@(link_name = "adw_preferences_group_set_header_suffix")
	preferences_group_set_header_suffix :: proc(self: ^PreferencesGroup, suffix: ^gtk.Widget) ---
	// Sets whether @self's rows are separated.
	//
	// Equivalent to using the
	// [`.boxed-list-separate`](style-classes.html#boxed-lists-cards) style class
	// on a [class@Gtk.ListBox] instead of `.boxed-list`.
	@(link_name = "adw_preferences_group_set_separate_rows")
	preferences_group_set_separate_rows :: proc(self: ^PreferencesGroup, separate_rows: b32) ---
	// Sets the title for @self.
	@(link_name = "adw_preferences_group_set_title")
	preferences_group_set_title :: proc(self: ^PreferencesGroup, title: cstring) ---
	@(link_name = "adw_preferences_page_get_type")
	preferences_page_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPreferencesPage`.
	@(link_name = "adw_preferences_page_new")
	preferences_page_new :: proc() -> ^PreferencesPage ---
	// Adds a preferences group to @self.
	@(link_name = "adw_preferences_page_add")
	preferences_page_add :: proc(self: ^PreferencesPage, group: ^PreferencesGroup) ---
	// Gets the banner displayed at the top of the page.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_page_get_banner")
	preferences_page_get_banner :: proc(self: ^PreferencesPage) -> ^Banner ---
	// Gets the description of @self.
	@(link_name = "adw_preferences_page_get_description")
	preferences_page_get_description :: proc(self: ^PreferencesPage) -> cstring ---
	// Gets whether the description is centered.
	@(link_name = "adw_preferences_page_get_description_centered")
	preferences_page_get_description_centered :: proc(self: ^PreferencesPage) -> b32 ---
	// Gets the group at @index.
	//
	// Can return `NULL` if @index is larger than the number of groups in the page.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_page_get_group")
	preferences_page_get_group :: proc(self: ^PreferencesPage, index: c.uint) -> ^PreferencesGroup ---
	// Gets the icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_page_get_icon_name")
	preferences_page_get_icon_name :: proc(self: ^PreferencesPage) -> cstring ---
	// Gets the name of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_page_get_name")
	preferences_page_get_name :: proc(self: ^PreferencesPage) -> cstring ---
	// Gets the title of @self.
	@(link_name = "adw_preferences_page_get_title")
	preferences_page_get_title :: proc(self: ^PreferencesPage) -> cstring ---
	// Gets whether an embedded underline in the title indicates a mnemonic.
	@(link_name = "adw_preferences_page_get_use_underline")
	preferences_page_get_use_underline :: proc(self: ^PreferencesPage) -> b32 ---
	// Inserts a preferences group to @self at @index.
	//
	// If @index is negative or larger than the number of groups, appends the group,
	// same as [method@PreferencesPage.add].
	@(link_name = "adw_preferences_page_insert")
	preferences_page_insert :: proc(self: ^PreferencesPage, group: ^PreferencesGroup, index: c.int) ---
	// Removes a group from @self.
	@(link_name = "adw_preferences_page_remove")
	preferences_page_remove :: proc(self: ^PreferencesPage, group: ^PreferencesGroup) ---
	// Scrolls the scrolled window of @self to the top.
	@(link_name = "adw_preferences_page_scroll_to_top")
	preferences_page_scroll_to_top :: proc(self: ^PreferencesPage) ---
	// Sets the banner displayed at the top of the page.
	@(link_name = "adw_preferences_page_set_banner")
	preferences_page_set_banner :: proc(self: ^PreferencesPage, banner: ^Banner) ---
	// Sets the description of @self.
	//
	// The description is displayed at the top of the page.
	@(link_name = "adw_preferences_page_set_description")
	preferences_page_set_description :: proc(self: ^PreferencesPage, description: cstring) ---
	// Sets whether the description should be centered.
	@(link_name = "adw_preferences_page_set_description_centered")
	preferences_page_set_description_centered :: proc(self: ^PreferencesPage, centered: b32) ---
	// Sets the icon name for @self.
	@(link_name = "adw_preferences_page_set_icon_name")
	preferences_page_set_icon_name :: proc(self: ^PreferencesPage, icon_name: cstring) ---
	// Sets the name of @self.
	@(link_name = "adw_preferences_page_set_name")
	preferences_page_set_name :: proc(self: ^PreferencesPage, name: cstring) ---
	// Sets the title of @self.
	@(link_name = "adw_preferences_page_set_title")
	preferences_page_set_title :: proc(self: ^PreferencesPage, title: cstring) ---
	// Sets whether an embedded underline in the title indicates a mnemonic.
	@(link_name = "adw_preferences_page_set_use_underline")
	preferences_page_set_use_underline :: proc(self: ^PreferencesPage, use_underline: b32) ---
	@(link_name = "adw_preferences_row_get_type")
	preferences_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPreferencesRow`.
	@(link_name = "adw_preferences_row_new")
	preferences_row_new :: proc() -> ^PreferencesRow ---
	// Gets the title of the preference represented by @self.
	@(link_name = "adw_preferences_row_get_title")
	preferences_row_get_title :: proc(self: ^PreferencesRow) -> cstring ---
	// Gets whether the user can copy the title from the label
	@(link_name = "adw_preferences_row_get_title_selectable")
	preferences_row_get_title_selectable :: proc(self: ^PreferencesRow) -> b32 ---
	// Gets whether to use Pango markup for the title label.
	@(link_name = "adw_preferences_row_get_use_markup")
	preferences_row_get_use_markup :: proc(self: ^PreferencesRow) -> b32 ---
	// Gets whether an embedded underline in the title indicates a mnemonic.
	@(link_name = "adw_preferences_row_get_use_underline")
	preferences_row_get_use_underline :: proc(self: ^PreferencesRow) -> b32 ---
	// Sets the title of the preference represented by @self.
	//
	// The title is interpreted as Pango markup unless
	// [property@PreferencesRow:use-markup] is set to `FALSE`.
	@(link_name = "adw_preferences_row_set_title")
	preferences_row_set_title :: proc(self: ^PreferencesRow, title: cstring) ---
	// Sets whether the user can copy the title from the label
	//
	// See also [property@Gtk.Label:selectable].
	@(link_name = "adw_preferences_row_set_title_selectable")
	preferences_row_set_title_selectable :: proc(self: ^PreferencesRow, title_selectable: b32) ---
	// Sets whether to use Pango markup for the title label.
	//
	// Subclasses may also use it for other labels, such as subtitle.
	//
	// See also [func@Pango.parse_markup].
	@(link_name = "adw_preferences_row_set_use_markup")
	preferences_row_set_use_markup :: proc(self: ^PreferencesRow, use_markup: b32) ---
	// Sets whether an embedded underline in the title indicates a mnemonic.
	@(link_name = "adw_preferences_row_set_use_underline")
	preferences_row_set_use_underline :: proc(self: ^PreferencesRow, use_underline: b32) ---
	@(link_name = "adw_preferences_window_get_type")
	preferences_window_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPreferencesWindow`.
	@(link_name = "adw_preferences_window_new")
	preferences_window_new :: proc() -> ^PreferencesWindow ---
	// Adds a preferences page to @self.
	@(link_name = "adw_preferences_window_add")
	preferences_window_add :: proc(self: ^PreferencesWindow, page: ^PreferencesPage) ---
	// Displays @toast.
	//
	// See [method@ToastOverlay.add_toast].
	@(link_name = "adw_preferences_window_add_toast")
	preferences_window_add_toast :: proc(self: ^PreferencesWindow, toast: ^Toast) ---
	// Closes the current subpage.
	//
	// If there is no presented subpage, this does nothing.
	@(link_name = "adw_preferences_window_close_subpage")
	preferences_window_close_subpage :: proc(self: ^PreferencesWindow) ---
	// Gets whether gestures and shortcuts for closing subpages are enabled.
	@(link_name = "adw_preferences_window_get_can_navigate_back")
	preferences_window_get_can_navigate_back :: proc(self: ^PreferencesWindow) -> b32 ---
	// Gets whether search is enabled for @self.
	@(link_name = "adw_preferences_window_get_search_enabled")
	preferences_window_get_search_enabled :: proc(self: ^PreferencesWindow) -> b32 ---
	// Gets the currently visible page of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_window_get_visible_page")
	preferences_window_get_visible_page :: proc(self: ^PreferencesWindow) -> ^PreferencesPage ---
	// Gets the name of currently visible page of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_preferences_window_get_visible_page_name")
	preferences_window_get_visible_page_name :: proc(self: ^PreferencesWindow) -> cstring ---
	// Pop the visible page from the subpage stack of @self.
	@(link_name = "adw_preferences_window_pop_subpage")
	preferences_window_pop_subpage :: proc(self: ^PreferencesWindow) -> b32 ---
	// Sets @subpage as the window's subpage and opens it.
	//
	// The transition can be cancelled by the user, in which case visible child will
	// change back to the previously visible child.
	@(link_name = "adw_preferences_window_present_subpage")
	preferences_window_present_subpage :: proc(self: ^PreferencesWindow, subpage: ^gtk.Widget) ---
	// Pushes @page onto the subpage stack of @self.
	//
	// The page will be automatically removed when popped.
	@(link_name = "adw_preferences_window_push_subpage")
	preferences_window_push_subpage :: proc(self: ^PreferencesWindow, page: ^NavigationPage) ---
	// Removes a page from @self.
	@(link_name = "adw_preferences_window_remove")
	preferences_window_remove :: proc(self: ^PreferencesWindow, page: ^PreferencesPage) ---
	// Sets whether gestures and shortcuts for closing subpages are enabled.
	//
	// The supported gestures are:
	//
	// - One-finger swipe on touchscreens
	// - Horizontal scrolling on touchpads (usually two-finger swipe)
	// - Back mouse button
	//
	// The keyboard back key is also supported, as well as the
	// <kbd>Alt</kbd>+<kbd>←</kbd> shortcut.
	//
	// For right-to-left locales, gestures and shortcuts are reversed.
	//
	// Has no effect for subpages added with [method@PreferencesWindow.push_subpage].
	@(link_name = "adw_preferences_window_set_can_navigate_back")
	preferences_window_set_can_navigate_back :: proc(self: ^PreferencesWindow, can_navigate_back: b32) ---
	// Sets whether search is enabled for @self.
	@(link_name = "adw_preferences_window_set_search_enabled")
	preferences_window_set_search_enabled :: proc(self: ^PreferencesWindow, search_enabled: b32) ---
	// Makes @page the visible page of @self.
	@(link_name = "adw_preferences_window_set_visible_page")
	preferences_window_set_visible_page :: proc(self: ^PreferencesWindow, page: ^PreferencesPage) ---
	// Makes the page with the given name visible.
	//
	// See [property@PreferencesWindow:visible-page].
	@(link_name = "adw_preferences_window_set_visible_page_name")
	preferences_window_set_visible_page_name :: proc(self: ^PreferencesWindow, name: cstring) ---
	@(link_name = "adw_property_animation_target_get_type")
	property_animation_target_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwPropertyAnimationTarget` for the @property_name property on
	// @object.
	// return transfer: full, nullable: false
	@(link_name = "adw_property_animation_target_new")
	property_animation_target_new :: proc(object: ^gobject.Object, property_name: cstring) -> ^PropertyAnimationTarget ---
	// Creates a new `AdwPropertyAnimationTarget` for the @pspec property on
	// @object.
	// return transfer: full, nullable: false
	@(link_name = "adw_property_animation_target_new_for_pspec")
	property_animation_target_new_for_pspec :: proc(object: ^gobject.Object, pspec: ^gobject.ParamSpec) -> ^PropertyAnimationTarget ---
	// Gets the object animated by @self.
	//
	// The `AdwPropertyAnimationTarget` instance does not hold a strong reference on
	// the object; make sure the object is kept alive throughout the target's
	// lifetime.
	@(link_name = "adw_property_animation_target_get_object")
	property_animation_target_get_object :: proc(self: ^PropertyAnimationTarget) -> ^gobject.Object ---
	// Gets the `GParamSpec` of the property animated by @self.
	@(link_name = "adw_property_animation_target_get_pspec")
	property_animation_target_get_pspec :: proc(self: ^PropertyAnimationTarget) -> ^gobject.ParamSpec ---
	@(link_name = "adw_shortcut_label_get_type")
	shortcut_label_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwShortcutLabel` showing @accelerator.
	@(link_name = "adw_shortcut_label_new")
	shortcut_label_new :: proc(accelerator: cstring) -> ^ShortcutLabel ---
	// Gets the accelerator displayed by @self.
	@(link_name = "adw_shortcut_label_get_accelerator")
	shortcut_label_get_accelerator :: proc(self: ^ShortcutLabel) -> cstring ---
	// Gets the text displayed by @self when no accelerator is set.
	@(link_name = "adw_shortcut_label_get_disabled_text")
	shortcut_label_get_disabled_text :: proc(self: ^ShortcutLabel) -> cstring ---
	// Sets the accelerator to be displayed by @self.
	@(link_name = "adw_shortcut_label_set_accelerator")
	shortcut_label_set_accelerator :: proc(self: ^ShortcutLabel, accelerator: cstring) ---
	// Sets the text to be displayed by @self when no accelerator is set.
	@(link_name = "adw_shortcut_label_set_disabled_text")
	shortcut_label_set_disabled_text :: proc(self: ^ShortcutLabel, disabled_text: cstring) ---
	@(link_name = "adw_shortcuts_dialog_get_type")
	shortcuts_dialog_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwShortcutsDialog`.
	@(link_name = "adw_shortcuts_dialog_new")
	shortcuts_dialog_new :: proc() -> ^ShortcutsDialog ---
	// Adds @section to @self.
	@(link_name = "adw_shortcuts_dialog_add")
	shortcuts_dialog_add :: proc(self: ^ShortcutsDialog, section: ^ShortcutsSection) ---
	@(link_name = "adw_shortcuts_item_get_type")
	shortcuts_item_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwShortcutsItem` with @title and @accelerator.
	// return transfer: full, nullable: false
	@(link_name = "adw_shortcuts_item_new")
	shortcuts_item_new :: proc(title: cstring, accelerator: cstring) -> ^ShortcutsItem ---
	// Creates a new `AdwShortcutsItem` with @title and @action_name.
	// return transfer: full, nullable: false
	@(link_name = "adw_shortcuts_item_new_from_action")
	shortcuts_item_new_from_action :: proc(title: cstring, action_name: cstring) -> ^ShortcutsItem ---
	// Gets the accelerator of @self.
	@(link_name = "adw_shortcuts_item_get_accelerator")
	shortcuts_item_get_accelerator :: proc(self: ^ShortcutsItem) -> cstring ---
	// Gets the action name to get the accelerator from.
	@(link_name = "adw_shortcuts_item_get_action_name")
	shortcuts_item_get_action_name :: proc(self: ^ShortcutsItem) -> cstring ---
	// Gets the direction of @self.
	@(link_name = "adw_shortcuts_item_get_direction")
	shortcuts_item_get_direction :: proc(self: ^ShortcutsItem) -> gtk.TextDirection ---
	// Gets the subtitle of @self.
	@(link_name = "adw_shortcuts_item_get_subtitle")
	shortcuts_item_get_subtitle :: proc(self: ^ShortcutsItem) -> cstring ---
	// Gets the title of @self.
	@(link_name = "adw_shortcuts_item_get_title")
	shortcuts_item_get_title :: proc(self: ^ShortcutsItem) -> cstring ---
	// Sets the accelerator of @self.
	//
	// @accelerator must be in the format [class@ShortcutLabel] accepts.
	@(link_name = "adw_shortcuts_item_set_accelerator")
	shortcuts_item_set_accelerator :: proc(self: ^ShortcutsItem, accelerator: cstring) ---
	// Sets the action name to get the accelerator from.
	@(link_name = "adw_shortcuts_item_set_action_name")
	shortcuts_item_set_action_name :: proc(self: ^ShortcutsItem, action_name: cstring) ---
	// Sets the direction of @self.
	//
	// If set to [enum@Gtk.TextDirection.ltr] or [enum@Gtk.TextDirection.rtl], the
	// shortcut will only be displayed for this direction.
	@(link_name = "adw_shortcuts_item_set_direction")
	shortcuts_item_set_direction :: proc(self: ^ShortcutsItem, direction: gtk.TextDirection) ---
	// Sets the subtitle of @self.
	@(link_name = "adw_shortcuts_item_set_subtitle")
	shortcuts_item_set_subtitle :: proc(self: ^ShortcutsItem, subtitle: cstring) ---
	// Sets the title of @self.
	@(link_name = "adw_shortcuts_item_set_title")
	shortcuts_item_set_title :: proc(self: ^ShortcutsItem, title: cstring) ---
	@(link_name = "adw_shortcuts_section_get_type")
	shortcuts_section_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwShortcutsSection` with @title as its title if provided.
	// return transfer: full, nullable: false
	@(link_name = "adw_shortcuts_section_new")
	shortcuts_section_new :: proc(title: cstring) -> ^ShortcutsSection ---
	// Adds @item to @self.
	@(link_name = "adw_shortcuts_section_add")
	shortcuts_section_add :: proc(self: ^ShortcutsSection, item: ^ShortcutsItem) ---
	// Gets the title of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_shortcuts_section_get_title")
	shortcuts_section_get_title :: proc(self: ^ShortcutsSection) -> cstring ---
	// Sets the title of @self.
	@(link_name = "adw_shortcuts_section_set_title")
	shortcuts_section_set_title :: proc(self: ^ShortcutsSection, title: cstring) ---
	@(link_name = "adw_sidebar_get_type")
	sidebar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSidebar`.
	@(link_name = "adw_sidebar_new")
	sidebar_new :: proc() -> ^Sidebar ---
	// Appends @section to @self.
	@(link_name = "adw_sidebar_append")
	sidebar_append :: proc(self: ^Sidebar, section: ^SidebarSection) ---
	// Gets whether drop data should be preloaded on hover.
	@(link_name = "adw_sidebar_get_drop_preload")
	sidebar_get_drop_preload :: proc(self: ^Sidebar) -> b32 ---
	// Gets the item filter for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_filter")
	sidebar_get_filter :: proc(self: ^Sidebar) -> ^gtk.Filter ---
	// Gets the item at @index within @self.
	//
	// The index starts from 0 at the top of the sidebar, and is same as the one
	// returned by [method@SidebarItem.get_index].
	//
	// Can return `NULL` if @index is larger or equal to the number of items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_item")
	sidebar_get_item :: proc(self: ^Sidebar, index: c.uint) -> ^SidebarItem ---
	// Gets a list model with @self's items.
	//
	// This can be used to keep an up-to-date view.
	//
	// The model implements [iface@Gtk.SectionModel] and creates sections
	// corresponding to the sidebar's sections.
	//
	// The model also implements [iface@Gtk.SelectionModel] and can be used to
	// track and change the selection.
	//
	// To only track sections, use [property@Sidebar:sections] instead.
	// return transfer: full, nullable: false
	@(link_name = "adw_sidebar_get_items")
	sidebar_get_items :: proc(self: ^Sidebar) -> ^gtk.SelectionModel ---
	// Gets the context menu model for @self's items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_menu_model")
	sidebar_get_menu_model :: proc(self: ^Sidebar) -> ^gio.MenuModel ---
	// Gets @self's look and behavior.
	@(link_name = "adw_sidebar_get_mode")
	sidebar_get_mode :: proc(self: ^Sidebar) -> SidebarMode ---
	// Gets the placeholder widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_placeholder")
	sidebar_get_placeholder :: proc(self: ^Sidebar) -> ^gtk.Widget ---
	// Gets the widget displayed before the sidebar items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_prefix")
	sidebar_get_prefix :: proc(self: ^Sidebar) -> ^gtk.Widget ---
	// Gets the section at @index within @self.
	//
	// Can return `NULL` if @index is larger or equal to the number of sections.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_section")
	sidebar_get_section :: proc(self: ^Sidebar, index: c.uint) -> ^SidebarSection ---
	// Gets a list model with @self's sections.
	//
	// This can be used to keep an up-to-date view.
	//
	// To track items, use [property@Sidebar:items] instead.
	// return transfer: full, nullable: false
	@(link_name = "adw_sidebar_get_sections")
	sidebar_get_sections :: proc(self: ^Sidebar) -> ^gio.ListModel ---
	// Gets the index of the currently selected item.
	//
	// See also: [method@Sidebar.get_selected_item].
	@(link_name = "adw_sidebar_get_selected")
	sidebar_get_selected :: proc(self: ^Sidebar) -> c.uint ---
	// Gets the currently selected item.
	//
	// This is a convenience method, equivalent to calling [method@Sidebar.get_item]
	// with [property@Sidebar:selected] provided as the index.
	//
	// To change selection, use [method@Sidebar.set_selected].
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_selected_item")
	sidebar_get_selected_item :: proc(self: ^Sidebar) -> ^SidebarItem ---
	// Gets the widget displayed after sidebar items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_get_suffix")
	sidebar_get_suffix :: proc(self: ^Sidebar) -> ^gtk.Widget ---
	// Inserts @section at @position to @self.
	//
	// If @position is -1, or larger than the total number of sections in @self,
	// the section will be appended to the end.
	@(link_name = "adw_sidebar_insert")
	sidebar_insert :: proc(self: ^Sidebar, section: ^SidebarSection, position: c.int) ---
	// Prepends @section to @self.
	@(link_name = "adw_sidebar_prepend")
	sidebar_prepend :: proc(self: ^Sidebar, section: ^SidebarSection) ---
	// Removes @section from @self.
	@(link_name = "adw_sidebar_remove")
	sidebar_remove :: proc(self: ^Sidebar, section: ^SidebarSection) ---
	// Removes all sections from @self.
	@(link_name = "adw_sidebar_remove_all")
	sidebar_remove_all :: proc(self: ^Sidebar) ---
	// Sets whether drop data should be preloaded on hover.
	//
	// See [property@Gtk.DropTarget:preload].
	@(link_name = "adw_sidebar_set_drop_preload")
	sidebar_set_drop_preload :: proc(self: ^Sidebar, preload: b32) ---
	// Sets the item filter for @self.
	//
	// Can be used to implement search within the sidebar.
	//
	// Use [property@Sidebar:placeholder] to provide an empty state.
	@(link_name = "adw_sidebar_set_filter")
	sidebar_set_filter :: proc(self: ^Sidebar, filter: ^gtk.Filter) ---
	// Sets the context menu model for @self's items.
	//
	// When a context menu is shown for an item, it will be constructed from the
	// provided menu model. Use the [signal@Sidebar::setup-menu] signal to set up
	// the menu actions for the particular item.
	//
	// [property@Sidebar:menu-model] will be preferred over this model if set.
	@(link_name = "adw_sidebar_set_menu_model")
	sidebar_set_menu_model :: proc(self: ^Sidebar, menu_model: ^gio.MenuModel) ---
	// Sets @self's look and behavior.
	//
	// <picture>
	//   <source srcset="sidebar-modes-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="sidebar-modes.png" alt="sidebar-modes">
	// </picture>
	//
	// If set to [enum@Adw.SidebarMode.sidebar], behaves like a sidebar: with a
	// sidebar style and a persistent selection.
	//
	// If set to [enum@Adw.SidebarMode.page], behaves like a page of boxed lists.
	// In this mode, the selection is invisible and only tracked to determine the
	// initially selected item once switched back to sidebar mode.
	//
	// The page mode is intended to be used with [class@NavigationSplitView] when
	// collapsed, as the sidebar pane becomes a page there.
	//
	// When used with [class@OverlaySplitView], the sidebar should stay in sidebar
	// mode, as the sidebar pane is still a sidebar when collapsed.
	@(link_name = "adw_sidebar_set_mode")
	sidebar_set_mode :: proc(self: ^Sidebar, mode: SidebarMode) ---
	// Sets the placeholder widget for @self.
	//
	// This widget will be shown if @self has no items, or all of its items have
	// been filtered out by [property@Sidebar:filter].
	@(link_name = "adw_sidebar_set_placeholder")
	sidebar_set_placeholder :: proc(self: ^Sidebar, placeholder: ^gtk.Widget) ---
	// Sets the widget to be displayed before the sidebar items.
	@(link_name = "adw_sidebar_set_prefix")
	sidebar_set_prefix :: proc(self: ^Sidebar, prefix: ^gtk.Widget) ---
	// Selects the item at @selected.
	//
	// If set to [const@Gtk.INVALID_LIST_POSITION], no item is selected.
	//
	// If [property@Sidebar:mode] is set to [enum@Adw.SidebarMode.page], the
	// selection is invisible, but still tracked, indicating which item will be
	// selected once the mode is changed to [enum@Adw.SidebarMode.sidebar].
	//
	// See also: [property@Sidebar:selected-item].
	@(link_name = "adw_sidebar_set_selected")
	sidebar_set_selected :: proc(self: ^Sidebar, selected: c.uint) ---
	// Sets the widget to be displayed after the sidebar items.
	//
	// The suffix will be displayed immediately after the items. To display it at
	// the bottom of the sidebar instead, set [property@Gtk.Widget:vexpand] to
	// `TRUE` and [property@Gtk.Widget:valign] to [enum@Gtk.Align.END].
	@(link_name = "adw_sidebar_set_suffix")
	sidebar_set_suffix :: proc(self: ^Sidebar, suffix: ^gtk.Widget) ---
	// Sets up a drop target on the items.
	//
	// This allows to drag arbitrary content onto items.
	//
	// The [signal@Sidebar::drop] signal can be used to handle the drop.
	@(link_name = "adw_sidebar_setup_drop_target")
	sidebar_setup_drop_target_c :: proc(self: ^Sidebar, actions: gdk.DragAction, types: [^]c.size_t, n_types: c.size_t) ---
	@(link_name = "adw_sidebar_item_get_type")
	sidebar_item_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSidebarItem` with @title as its title.
	// return transfer: full, nullable: false
	@(link_name = "adw_sidebar_item_new")
	sidebar_item_new :: proc(title: cstring) -> ^SidebarItem ---
	// Gets whether @self will be activated on pointer motion during Drag-and-Drop.
	@(link_name = "adw_sidebar_item_get_drag_motion_activate")
	sidebar_item_get_drag_motion_activate :: proc(self: ^SidebarItem) -> b32 ---
	// Gets whether @self is enabled.
	@(link_name = "adw_sidebar_item_get_enabled")
	sidebar_item_get_enabled :: proc(self: ^SidebarItem) -> b32 ---
	// Gets the icon name for @item.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_icon_name")
	sidebar_item_get_icon_name :: proc(self: ^SidebarItem) -> cstring ---
	// Gets the paintable used as the icon for @item.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_icon_paintable")
	sidebar_item_get_icon_paintable :: proc(self: ^SidebarItem) -> ^gdk.Paintable ---
	// Gets index of @self within its [class@Sidebar].
	//
	// If @self is within a section, but that section is not in a sidebar, index
	// will be within the section only.
	//
	// If @self is not within a section, the index will be 0.
	//
	// The item can later be retrieved by passing this index into
	// [method@Sidebar.get_item].
	@(link_name = "adw_sidebar_item_get_index")
	sidebar_item_get_index :: proc(self: ^SidebarItem) -> c.uint ---
	// Gets the prefix widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_prefix")
	sidebar_item_get_prefix :: proc(self: ^SidebarItem) -> ^gtk.Widget ---
	// Gets the section @self is in.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_section")
	sidebar_item_get_section :: proc(self: ^SidebarItem) -> ^SidebarSection ---
	// Gets index of @self within its [class@SidebarSection].
	//
	// If @self is not within a section, the index will be 0.
	//
	// The item can later be retrieved by passing this index into
	// [method@SidebarSection.get_item].
	@(link_name = "adw_sidebar_item_get_section_index")
	sidebar_item_get_section_index :: proc(self: ^SidebarItem) -> c.uint ---
	// Gets the subtitle of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_subtitle")
	sidebar_item_get_subtitle :: proc(self: ^SidebarItem) -> cstring ---
	// Gets the suffix widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_suffix")
	sidebar_item_get_suffix :: proc(self: ^SidebarItem) -> ^gtk.Widget ---
	// Gets the title of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_title")
	sidebar_item_get_title :: proc(self: ^SidebarItem) -> cstring ---
	// Gets the tooltip of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_item_get_tooltip")
	sidebar_item_get_tooltip :: proc(self: ^SidebarItem) -> cstring ---
	// Gets whether an underline in the title indicates a mnemonic.
	@(link_name = "adw_sidebar_item_get_use_underline")
	sidebar_item_get_use_underline :: proc(self: ^SidebarItem) -> b32 ---
	// Gets whether @self is visible.
	@(link_name = "adw_sidebar_item_get_visible")
	sidebar_item_get_visible :: proc(self: ^SidebarItem) -> b32 ---
	// Sets whether to activate @self on pointer motion during Drag-and-Drop.
	//
	// This is needed to be able to drag content into the page the item
	// represents, when the sidebar is used as a page switcher. However, it may be
	// unwanted when dropping content onto the item itself, so it can be disabled.
	@(link_name = "adw_sidebar_item_set_drag_motion_activate")
	sidebar_item_set_drag_motion_activate :: proc(self: ^SidebarItem, drag_motion_activate: b32) ---
	// Sets whether @self is enabled.
	//
	// See [property@Gtk.Widget:sensitive].
	@(link_name = "adw_sidebar_item_set_enabled")
	sidebar_item_set_enabled :: proc(self: ^SidebarItem, enabled: b32) ---
	// Sets the icon name for @item.
	//
	// Mutually exclusive with [property@SidebarItem:icon-paintable].
	@(link_name = "adw_sidebar_item_set_icon_name")
	sidebar_item_set_icon_name :: proc(self: ^SidebarItem, icon_name: cstring) ---
	// Sets the paintable to use as the icon for @item.
	//
	// Mutually exclusive with [property@SidebarItem:icon-name].
	@(link_name = "adw_sidebar_item_set_icon_paintable")
	sidebar_item_set_icon_paintable :: proc(self: ^SidebarItem, paintable: ^gdk.Paintable) ---
	// Sets the prefix widget for @self.
	//
	// Prefix will be shown at the start of the item's row, before the icon.
	@(link_name = "adw_sidebar_item_set_prefix")
	sidebar_item_set_prefix :: proc(self: ^SidebarItem, prefix: ^gtk.Widget) ---
	// Sets the subtitle of @self.
	@(link_name = "adw_sidebar_item_set_subtitle")
	sidebar_item_set_subtitle :: proc(self: ^SidebarItem, subtitle: cstring) ---
	// Sets the suffix widget for @self.
	//
	// Suffix will be shown at the end of the item's row, or before the arrow in
	// the [enum@Adw.SidebarMode.page] mode.
	@(link_name = "adw_sidebar_item_set_suffix")
	sidebar_item_set_suffix :: proc(self: ^SidebarItem, suffix: ^gtk.Widget) ---
	// Sets the title of @self.
	@(link_name = "adw_sidebar_item_set_title")
	sidebar_item_set_title :: proc(self: ^SidebarItem, title: cstring) ---
	// Sets the tooltip of @self.
	//
	// The tooltip can be marked up with the Pango text markup language.
	@(link_name = "adw_sidebar_item_set_tooltip")
	sidebar_item_set_tooltip :: proc(self: ^SidebarItem, tooltip: cstring) ---
	// Sets whether an underline in the title indicates a mnemonic.
	//
	// The mnemonic can be used to activate the item.
	@(link_name = "adw_sidebar_item_set_use_underline")
	sidebar_item_set_use_underline :: proc(self: ^SidebarItem, use_underline: b32) ---
	// Sets whether @self is visible.
	@(link_name = "adw_sidebar_item_set_visible")
	sidebar_item_set_visible :: proc(self: ^SidebarItem, visible: b32) ---
	@(link_name = "adw_sidebar_section_get_type")
	sidebar_section_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSidebarSection`.
	// return transfer: full, nullable: false
	@(link_name = "adw_sidebar_section_new")
	sidebar_section_new :: proc() -> ^SidebarSection ---
	// Appends @item to @self.
	//
	// Cannot be used while a model is bound via [method@SidebarSection.bind_model].
	@(link_name = "adw_sidebar_section_append")
	sidebar_section_append :: proc(self: ^SidebarSection, item: ^SidebarItem) ---
	// Binds @model to @self.
	//
	// If @self was already bound to a model, that previous binding is
	// destroyed.
	//
	// The contents of @self are cleared and then filled with items that
	// represent items from @model. @self is updated whenever @model changes.
	//
	// If @model is `NULL`, @self is left empty.
	//
	// Calling [method@SidebarSection.prepend], [method@SidebarSection.insert],
	// [method@SidebarSection.append], [method@SidebarSection.remove] or
	// [method@SidebarSection.remove_all] while a model is bound is not allowed.
	//
	// Accessing items and modifying them is allowed, but the changes will be erased
	// whenever that part of the model changes, so it's not recommended.
	@(link_name = "adw_sidebar_section_bind_model")
	sidebar_section_bind_model :: proc(self: ^SidebarSection, model: ^gio.ListModel, create_item_func: SidebarSectionCreateItemFunc, user_data: rawptr, user_data_free_func: glib.DestroyNotify) ---
	// Gets the item at @index within @self.
	//
	// The index starts from 0 at the top of the section, and is same as the one
	// returned by [method@SidebarItem.get_section_index].
	//
	// Can return `NULL` if @index is larger or equal to the number of items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_section_get_item")
	sidebar_section_get_item :: proc(self: ^SidebarSection, index: c.uint) -> ^SidebarItem ---
	// Gets a list model with @self's items.
	//
	// This can be used to keep an up-to-date view.
	// return transfer: full, nullable: false
	@(link_name = "adw_sidebar_section_get_items")
	sidebar_section_get_items :: proc(self: ^SidebarSection) -> ^gio.ListModel ---
	// Gets the context menu model for @self's items.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_section_get_menu_model")
	sidebar_section_get_menu_model :: proc(self: ^SidebarSection) -> ^gio.MenuModel ---
	// Gets the sidebar @self is in.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_section_get_sidebar")
	sidebar_section_get_sidebar :: proc(self: ^SidebarSection) -> ^Sidebar ---
	// Gets the suffix widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_section_get_suffix")
	sidebar_section_get_suffix :: proc(self: ^SidebarSection) -> ^gtk.Widget ---
	// Gets the title of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_sidebar_section_get_title")
	sidebar_section_get_title :: proc(self: ^SidebarSection) -> cstring ---
	// Inserts @item at @position to @self.
	//
	// If @position is -1, or larger than the total number of items in @self,
	// the item will be appended to the end.
	//
	// Cannot be used while a model is bound via [method@SidebarSection.bind_model].
	@(link_name = "adw_sidebar_section_insert")
	sidebar_section_insert :: proc(self: ^SidebarSection, item: ^SidebarItem, position: c.int) ---
	// Prepends @item to @self.
	//
	// Cannot be used while a model is bound via [method@SidebarSection.bind_model].
	@(link_name = "adw_sidebar_section_prepend")
	sidebar_section_prepend :: proc(self: ^SidebarSection, item: ^SidebarItem) ---
	// Removes @item from @self.
	//
	// Cannot be used while a model is bound via [method@SidebarSection.bind_model].
	@(link_name = "adw_sidebar_section_remove")
	sidebar_section_remove :: proc(self: ^SidebarSection, item: ^SidebarItem) ---
	// Removes all items from @self.
	//
	// Cannot be used while a model is bound via [method@SidebarSection.bind_model].
	@(link_name = "adw_sidebar_section_remove_all")
	sidebar_section_remove_all :: proc(self: ^SidebarSection) ---
	// Sets the context menu model for @self's items.
	//
	// When a context menu is shown for an item, it will be constructed from the
	// provided menu model. Use the [signal@Sidebar::setup-menu] signal to set up
	// the menu actions for the particular item.
	//
	// If not set, [property@Sidebar:menu-model] will be used instead.
	@(link_name = "adw_sidebar_section_set_menu_model")
	sidebar_section_set_menu_model :: proc(self: ^SidebarSection, menu_model: ^gio.MenuModel) ---
	// Sets the suffix widget for @self.
	//
	// Suffix will be shown at the end of the header.
	@(link_name = "adw_sidebar_section_set_suffix")
	sidebar_section_set_suffix :: proc(self: ^SidebarSection, suffix: ^gtk.Widget) ---
	// Sets the title of @self.
	//
	// If set, it will be displayed instead of the separator before the section.
	@(link_name = "adw_sidebar_section_set_title")
	sidebar_section_set_title :: proc(self: ^SidebarSection, title: cstring) ---
	@(link_name = "adw_spin_row_get_type")
	spin_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSpinRow`.
	@(link_name = "adw_spin_row_new")
	spin_row_new :: proc(adjustment: ^gtk.Adjustment, climb_rate: c.double, digits: c.uint) -> ^SpinRow ---
	// Creates a new `AdwSpinRow` with the given properties.
	//
	// This is a convenience constructor that allows creation of a numeric
	// `AdwSpinRow` without manually creating an adjustment. The value is initially
	// set to the minimum value and a page increment of 10 * @step is the default.
	// The precision of the spin row is equivalent to the precisions of @step.
	//
	// ::: note
	//     The way in which the precision is derived works best if @step is a power
	//     of ten. If the resulting precision is not suitable for your needs, use
	//     [method@SpinRow.set_digits] to correct it.
	@(link_name = "adw_spin_row_new_with_range")
	spin_row_new_with_range :: proc(min_: c.double, max_: c.double, step: c.double) -> ^SpinRow ---
	// Changes the properties of an existing spin row.
	//
	// The adjustment, climb rate, and number of decimal places are updated
	// accordingly.
	@(link_name = "adw_spin_row_configure")
	spin_row_configure :: proc(self: ^SpinRow, adjustment: ^gtk.Adjustment, climb_rate: c.double, digits: c.uint) ---
	// Gets the adjustment that holds the value for the spin row.
	@(link_name = "adw_spin_row_get_adjustment")
	spin_row_get_adjustment :: proc(self: ^SpinRow) -> ^gtk.Adjustment ---
	// Gets the acceleration rate when you hold down a button or key.
	@(link_name = "adw_spin_row_get_climb_rate")
	spin_row_get_climb_rate :: proc(self: ^SpinRow) -> c.double ---
	// Gets the number of decimal places to display.
	@(link_name = "adw_spin_row_get_digits")
	spin_row_get_digits :: proc(self: ^SpinRow) -> c.uint ---
	// Gets whether non-numeric characters should be ignored.
	@(link_name = "adw_spin_row_get_numeric")
	spin_row_get_numeric :: proc(self: ^SpinRow) -> b32 ---
	// Gets whether invalid values are snapped to nearest step increment.
	@(link_name = "adw_spin_row_get_snap_to_ticks")
	spin_row_get_snap_to_ticks :: proc(self: ^SpinRow) -> b32 ---
	// Gets the policy for updating the spin row.
	@(link_name = "adw_spin_row_get_update_policy")
	spin_row_get_update_policy :: proc(self: ^SpinRow) -> gtk.SpinButtonUpdatePolicy ---
	// Gets the current value.
	@(link_name = "adw_spin_row_get_value")
	spin_row_get_value :: proc(self: ^SpinRow) -> c.double ---
	// Gets whether the spin row should wrap upon reaching its limits.
	@(link_name = "adw_spin_row_get_wrap")
	spin_row_get_wrap :: proc(self: ^SpinRow) -> b32 ---
	// Sets the adjustment that holds the value for the spin row.
	@(link_name = "adw_spin_row_set_adjustment")
	spin_row_set_adjustment :: proc(self: ^SpinRow, adjustment: ^gtk.Adjustment) ---
	// Sets the acceleration rate when you hold down a button or key.
	@(link_name = "adw_spin_row_set_climb_rate")
	spin_row_set_climb_rate :: proc(self: ^SpinRow, climb_rate: c.double) ---
	// Sets the number of decimal places to display.
	@(link_name = "adw_spin_row_set_digits")
	spin_row_set_digits :: proc(self: ^SpinRow, digits: c.uint) ---
	// Sets whether non-numeric characters should be ignored.
	@(link_name = "adw_spin_row_set_numeric")
	spin_row_set_numeric :: proc(self: ^SpinRow, numeric: b32) ---
	// Sets the minimum and maximum allowable values for @self.
	//
	// If the current value is outside this range, it will be adjusted
	// to fit within the range, otherwise it will remain unchanged.
	@(link_name = "adw_spin_row_set_range")
	spin_row_set_range :: proc(self: ^SpinRow, min_: c.double, max_: c.double) ---
	// Sets whether invalid values are snapped to the nearest step increment.
	@(link_name = "adw_spin_row_set_snap_to_ticks")
	spin_row_set_snap_to_ticks :: proc(self: ^SpinRow, snap_to_ticks: b32) ---
	// Sets the policy for updating the spin row.
	//
	// The options are always, or only when the value is invalid.
	@(link_name = "adw_spin_row_set_update_policy")
	spin_row_set_update_policy :: proc(self: ^SpinRow, policy: gtk.SpinButtonUpdatePolicy) ---
	// Sets the current value.
	@(link_name = "adw_spin_row_set_value")
	spin_row_set_value :: proc(self: ^SpinRow, value: c.double) ---
	// Sets whether the spin row should wrap upon reaching its limits.
	@(link_name = "adw_spin_row_set_wrap")
	spin_row_set_wrap :: proc(self: ^SpinRow, wrap: b32) ---
	// Manually force an update of the spin row.
	@(link_name = "adw_spin_row_update")
	spin_row_update :: proc(self: ^SpinRow) ---
	@(link_name = "adw_spinner_get_type")
	spinner_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSpinner`.
	@(link_name = "adw_spinner_new")
	spinner_new :: proc() -> ^Spinner ---
	@(link_name = "adw_spinner_paintable_get_type")
	spinner_paintable_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSpinnerPaintable` for @widget.
	// return transfer: full, nullable: false
	@(link_name = "adw_spinner_paintable_new")
	spinner_paintable_new :: proc(widget: ^gtk.Widget) -> ^SpinnerPaintable ---
	// Gets the widget used for frame clock.
	// return transfer: none, nullable: true
	@(link_name = "adw_spinner_paintable_get_widget")
	spinner_paintable_get_widget :: proc(self: ^SpinnerPaintable) -> ^gtk.Widget ---
	// Sets the widget used for frame clock.
	@(link_name = "adw_spinner_paintable_set_widget")
	spinner_paintable_set_widget :: proc(self: ^SpinnerPaintable, widget: ^gtk.Widget) ---
	@(link_name = "adw_split_button_get_type")
	split_button_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSplitButton`.
	@(link_name = "adw_split_button_new")
	split_button_new :: proc() -> ^SplitButton ---
	// gets whether the button can be smaller than the natural size of its contents.
	@(link_name = "adw_split_button_get_can_shrink")
	split_button_get_can_shrink :: proc(self: ^SplitButton) -> b32 ---
	// Gets the child widget.
	// return transfer: none, nullable: true
	@(link_name = "adw_split_button_get_child")
	split_button_get_child :: proc(self: ^SplitButton) -> ^gtk.Widget ---
	// Gets the direction in which the popup will be popped up.
	@(link_name = "adw_split_button_get_direction")
	split_button_get_direction :: proc(self: ^SplitButton) -> gtk.ArrowType ---
	// Gets the tooltip of the dropdown button of @self.
	@(link_name = "adw_split_button_get_dropdown_tooltip")
	split_button_get_dropdown_tooltip :: proc(self: ^SplitButton) -> cstring ---
	// Gets the name of the icon used to automatically populate the button.
	// return transfer: none, nullable: true
	@(link_name = "adw_split_button_get_icon_name")
	split_button_get_icon_name :: proc(self: ^SplitButton) -> cstring ---
	// Gets the label for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_split_button_get_label")
	split_button_get_label :: proc(self: ^SplitButton) -> cstring ---
	// Gets the menu model from which the popup will be created.
	// return transfer: none, nullable: true
	@(link_name = "adw_split_button_get_menu_model")
	split_button_get_menu_model :: proc(self: ^SplitButton) -> ^gio.MenuModel ---
	// Gets the popover that will be popped up when the dropdown is clicked.
	// return transfer: none, nullable: true
	@(link_name = "adw_split_button_get_popover")
	split_button_get_popover :: proc(self: ^SplitButton) -> ^gtk.Popover ---
	// Gets whether an underline in the text indicates a mnemonic.
	@(link_name = "adw_split_button_get_use_underline")
	split_button_get_use_underline :: proc(self: ^SplitButton) -> b32 ---
	// Dismisses the menu.
	@(link_name = "adw_split_button_popdown")
	split_button_popdown :: proc(self: ^SplitButton) ---
	// Pops up the menu.
	@(link_name = "adw_split_button_popup")
	split_button_popup :: proc(self: ^SplitButton) ---
	// Sets whether the button can be smaller than the natural size of its contents.
	//
	// If set to `TRUE`, the label will ellipsize.
	//
	// See [method@Gtk.Button.set_can_shrink] and
	// [method@Gtk.MenuButton.set_can_shrink].
	@(link_name = "adw_split_button_set_can_shrink")
	split_button_set_can_shrink :: proc(self: ^SplitButton, can_shrink: b32) ---
	// Sets the child widget.
	//
	// Setting the child widget will set [property@SplitButton:label] and
	// [property@SplitButton:icon-name] to `NULL`.
	@(link_name = "adw_split_button_set_child")
	split_button_set_child :: proc(self: ^SplitButton, child: ^gtk.Widget) ---
	// Sets the direction in which the popup will be popped up.
	//
	// The dropdown arrow icon will point at the same direction.
	//
	// If the does not fit in the available space in the given direction, GTK will
	// try its best to keep it inside the screen and fully visible.
	//
	// [enum@Gtk.ArrowType.none] behaves same as [enum@Gtk.ArrowType.down].
	@(link_name = "adw_split_button_set_direction")
	split_button_set_direction :: proc(self: ^SplitButton, direction: gtk.ArrowType) ---
	// Sets the tooltip of the dropdown button of @self.
	//
	// The tooltip can be marked up with the Pango text markup language.
	@(link_name = "adw_split_button_set_dropdown_tooltip")
	split_button_set_dropdown_tooltip :: proc(self: ^SplitButton, tooltip: cstring) ---
	// Sets the name of the icon used to automatically populate the button.
	//
	// Setting the icon name will set [property@SplitButton:label] and
	// [property@SplitButton:child] to `NULL`.
	@(link_name = "adw_split_button_set_icon_name")
	split_button_set_icon_name :: proc(self: ^SplitButton, icon_name: cstring) ---
	// Sets the label for @self.
	//
	// Setting the label will set [property@SplitButton:icon-name] and
	// [property@SplitButton:child] to `NULL`.
	@(link_name = "adw_split_button_set_label")
	split_button_set_label :: proc(self: ^SplitButton, label: cstring) ---
	// Sets the menu model from which the popup will be created.
	//
	// If the menu model is `NULL`, the dropdown is disabled.
	//
	// A [class@Gtk.Popover] will be created from the menu model with
	// [ctor@Gtk.PopoverMenu.new_from_model]. Actions will be connected as
	// documented for this function.
	//
	// If [property@SplitButton:popover] is already set, it will be dissociated from
	// the button, and the property is set to `NULL`.
	@(link_name = "adw_split_button_set_menu_model")
	split_button_set_menu_model :: proc(self: ^SplitButton, menu_model: ^gio.MenuModel) ---
	// Sets the popover that will be popped up when the dropdown is clicked.
	//
	// If the popover is `NULL`, the dropdown is disabled.
	//
	// If [property@SplitButton:menu-model] is set, the menu model is dissociated
	// from the button, and the property is set to `NULL`.
	@(link_name = "adw_split_button_set_popover")
	split_button_set_popover :: proc(self: ^SplitButton, popover: ^gtk.Popover) ---
	// Sets whether an underline in the text indicates a mnemonic.
	//
	// See [property@SplitButton:label].
	@(link_name = "adw_split_button_set_use_underline")
	split_button_set_use_underline :: proc(self: ^SplitButton, use_underline: b32) ---
	@(link_name = "adw_spring_animation_get_type")
	spring_animation_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSpringAnimation` on @widget.
	//
	// The animation will animate @target from @from to @to with the dynamics of a
	// spring described by @spring_params.
	@(link_name = "adw_spring_animation_new")
	spring_animation_new :: proc(widget: ^gtk.Widget, from: c.double, to: c.double, spring_params: ^SpringParams, target: ^AnimationTarget) -> ^SpringAnimation ---
	// Calculates the value @self will have at @time.
	//
	// The time starts at 0 and ends at
	// [property@SpringAnimation:estimated_duration].
	//
	// See also [method@SpringAnimation.calculate_velocity].
	@(link_name = "adw_spring_animation_calculate_value")
	spring_animation_calculate_value :: proc(self: ^SpringAnimation, time: c.uint) -> c.double ---
	// Calculates the velocity @self will have at @time.
	//
	// The time starts at 0 and ends at
	// [property@SpringAnimation:estimated_duration].
	//
	// See also [method@SpringAnimation.calculate_value].
	@(link_name = "adw_spring_animation_calculate_velocity")
	spring_animation_calculate_velocity :: proc(self: ^SpringAnimation, time: c.uint) -> c.double ---
	// Gets whether @self should be clamped.
	@(link_name = "adw_spring_animation_get_clamp")
	spring_animation_get_clamp :: proc(self: ^SpringAnimation) -> b32 ---
	// Gets the precision of the spring.
	@(link_name = "adw_spring_animation_get_epsilon")
	spring_animation_get_epsilon :: proc(self: ^SpringAnimation) -> c.double ---
	// Gets the estimated duration of @self, in milliseconds.
	//
	// Can be [const@DURATION_INFINITE] if the spring damping is set to 0.
	@(link_name = "adw_spring_animation_get_estimated_duration")
	spring_animation_get_estimated_duration :: proc(self: ^SpringAnimation) -> c.uint ---
	// Gets the initial velocity of @self.
	@(link_name = "adw_spring_animation_get_initial_velocity")
	spring_animation_get_initial_velocity :: proc(self: ^SpringAnimation) -> c.double ---
	// Gets the physical parameters of the spring of @self.
	@(link_name = "adw_spring_animation_get_spring_params")
	spring_animation_get_spring_params :: proc(self: ^SpringAnimation) -> ^SpringParams ---
	// Gets the value @self will animate from.
	@(link_name = "adw_spring_animation_get_value_from")
	spring_animation_get_value_from :: proc(self: ^SpringAnimation) -> c.double ---
	// Gets the value @self will animate to.
	@(link_name = "adw_spring_animation_get_value_to")
	spring_animation_get_value_to :: proc(self: ^SpringAnimation) -> c.double ---
	// Gets the current velocity of @self.
	@(link_name = "adw_spring_animation_get_velocity")
	spring_animation_get_velocity :: proc(self: ^SpringAnimation) -> c.double ---
	// Sets whether @self should be clamped.
	//
	// If set to `TRUE`, the animation will abruptly end as soon as it reaches the
	// final value, preventing overshooting.
	//
	// It won't prevent overshooting [property@SpringAnimation:value-from] if a
	// relative negative [property@SpringAnimation:initial-velocity] is set.
	@(link_name = "adw_spring_animation_set_clamp")
	spring_animation_set_clamp :: proc(self: ^SpringAnimation, clamp: b32) ---
	// Sets the precision of the spring.
	//
	// The level of precision used to determine when the animation has come to a
	// rest, that is, when the amplitude of the oscillations becomes smaller than
	// this value.
	//
	// If the epsilon value is too small, the animation will take a long time to
	// stop after the animated value has stopped visibly changing.
	//
	// If the epsilon value is too large, the animation will end prematurely.
	//
	// The default value is 0.001.
	@(link_name = "adw_spring_animation_set_epsilon")
	spring_animation_set_epsilon :: proc(self: ^SpringAnimation, epsilon: c.double) ---
	// Sets the initial velocity of @self.
	//
	// Initial velocity affects only the animation curve, but not its duration.
	@(link_name = "adw_spring_animation_set_initial_velocity")
	spring_animation_set_initial_velocity :: proc(self: ^SpringAnimation, velocity: c.double) ---
	// Sets the physical parameters of the spring of @self.
	@(link_name = "adw_spring_animation_set_spring_params")
	spring_animation_set_spring_params :: proc(self: ^SpringAnimation, spring_params: ^SpringParams) ---
	// Sets the value @self will animate from.
	//
	// The animation will start at this value and end at
	// [property@SpringAnimation:value-to].
	@(link_name = "adw_spring_animation_set_value_from")
	spring_animation_set_value_from :: proc(self: ^SpringAnimation, value: c.double) ---
	// Sets the value @self will animate to.
	//
	// The animation will start at [property@SpringAnimation:value-from] and end at
	// this value.
	@(link_name = "adw_spring_animation_set_value_to")
	spring_animation_set_value_to :: proc(self: ^SpringAnimation, value: c.double) ---
	@(link_name = "adw_squeezer_get_type")
	squeezer_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSqueezer`.
	@(link_name = "adw_squeezer_new")
	squeezer_new :: proc() -> ^Squeezer ---
	// Adds a child to @self.
	@(link_name = "adw_squeezer_add")
	squeezer_add :: proc(self: ^Squeezer, child: ^gtk.Widget) -> ^SqueezerPage ---
	// Gets whether to allow squeezing beyond the last child's minimum size.
	@(link_name = "adw_squeezer_get_allow_none")
	squeezer_get_allow_none :: proc(self: ^Squeezer) -> b32 ---
	// Gets whether all children have the same size for the opposite orientation.
	@(link_name = "adw_squeezer_get_homogeneous")
	squeezer_get_homogeneous :: proc(self: ^Squeezer) -> b32 ---
	// Gets whether @self interpolates its size when changing the visible child.
	@(link_name = "adw_squeezer_get_interpolate_size")
	squeezer_get_interpolate_size :: proc(self: ^Squeezer) -> b32 ---
	// Returns the [class@SqueezerPage] object for @child.
	@(link_name = "adw_squeezer_get_page")
	squeezer_get_page :: proc(self: ^Squeezer, child: ^gtk.Widget) -> ^SqueezerPage ---
	// Returns a [iface@Gio.ListModel] that contains the pages of @self.
	//
	// This can be used to keep an up-to-date view. The model also implements
	// [iface@Gtk.SelectionModel] and can be used to track the visible page.
	// return transfer: full, nullable: false
	@(link_name = "adw_squeezer_get_pages")
	squeezer_get_pages :: proc(self: ^Squeezer) -> ^gtk.SelectionModel ---
	// Gets the switch threshold policy for @self.
	@(link_name = "adw_squeezer_get_switch_threshold_policy")
	squeezer_get_switch_threshold_policy :: proc(self: ^Squeezer) -> FoldThresholdPolicy ---
	// Gets the transition animation duration for @self.
	@(link_name = "adw_squeezer_get_transition_duration")
	squeezer_get_transition_duration :: proc(self: ^Squeezer) -> c.uint ---
	// Gets whether a transition is currently running for @self.
	//
	// If a transition is impossible, the property value will be set to `TRUE` and
	// then immediately to `FALSE`, so it's possible to rely on its notifications
	// to know that a transition has happened.
	@(link_name = "adw_squeezer_get_transition_running")
	squeezer_get_transition_running :: proc(self: ^Squeezer) -> b32 ---
	// Gets the type of animation used for transitions between children in @self.
	@(link_name = "adw_squeezer_get_transition_type")
	squeezer_get_transition_type :: proc(self: ^Squeezer) -> SqueezerTransitionType ---
	// Gets the currently visible child of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_squeezer_get_visible_child")
	squeezer_get_visible_child :: proc(self: ^Squeezer) -> ^gtk.Widget ---
	// Gets the horizontal alignment, from 0 (start) to 1 (end).
	@(link_name = "adw_squeezer_get_xalign")
	squeezer_get_xalign :: proc(self: ^Squeezer) -> c.float ---
	// Gets the vertical alignment, from 0 (top) to 1 (bottom).
	@(link_name = "adw_squeezer_get_yalign")
	squeezer_get_yalign :: proc(self: ^Squeezer) -> c.float ---
	// Removes a child widget from @self.
	@(link_name = "adw_squeezer_remove")
	squeezer_remove :: proc(self: ^Squeezer, child: ^gtk.Widget) ---
	// Sets whether to allow squeezing beyond the last child's minimum size.
	//
	// If set to `TRUE`, the squeezer can shrink to the point where no child can be
	// shown. This is functionally equivalent to appending a widget with 0×0 minimum
	// size.
	@(link_name = "adw_squeezer_set_allow_none")
	squeezer_set_allow_none :: proc(self: ^Squeezer, allow_none: b32) ---
	// Sets whether all children have the same size for the opposite orientation.
	//
	// For example, if a squeezer is horizontal and is homogeneous, it will request
	// the same height for all its children. If it isn't, the squeezer may change
	// size when a different child becomes visible.
	@(link_name = "adw_squeezer_set_homogeneous")
	squeezer_set_homogeneous :: proc(self: ^Squeezer, homogeneous: b32) ---
	// Sets whether @self interpolates its size when changing the visible child.
	//
	// If `TRUE`, the squeezer will interpolate its size between the one of the
	// previous visible child and the one of the new visible child, according to the
	// set transition duration and the orientation, e.g. if the squeezer is
	// horizontal, it will interpolate the its height.
	@(link_name = "adw_squeezer_set_interpolate_size")
	squeezer_set_interpolate_size :: proc(self: ^Squeezer, interpolate_size: b32) ---
	// Sets the switch threshold policy for @self.
	//
	// Determines when the squeezer will switch children.
	//
	// If set to [enum@Adw.FoldThresholdPolicy.minimum], it will only switch when
	// the visible child cannot fit anymore. With [enum@Adw.FoldThresholdPolicy.natural],
	// it will switch as soon as the visible child doesn't get their natural size.
	//
	// This can be useful if you have a long ellipsizing label and want to let it
	// ellipsize instead of immediately switching.
	@(link_name = "adw_squeezer_set_switch_threshold_policy")
	squeezer_set_switch_threshold_policy :: proc(self: ^Squeezer, policy: FoldThresholdPolicy) ---
	// Sets the transition animation duration for @self.
	@(link_name = "adw_squeezer_set_transition_duration")
	squeezer_set_transition_duration :: proc(self: ^Squeezer, duration: c.uint) ---
	// Sets the type of animation used for transitions between children in @self.
	@(link_name = "adw_squeezer_set_transition_type")
	squeezer_set_transition_type :: proc(self: ^Squeezer, transition: SqueezerTransitionType) ---
	// Sets the horizontal alignment, from 0 (start) to 1 (end).
	//
	// This affects the children allocation during transitions, when they exceed the
	// size of the squeezer.
	//
	// For example, 0.5 means the child will be centered, 0 means it will keep the
	// start side aligned and overflow the end side, and 1 means the opposite.
	@(link_name = "adw_squeezer_set_xalign")
	squeezer_set_xalign :: proc(self: ^Squeezer, xalign: c.float) ---
	// Sets the vertical alignment, from 0 (top) to 1 (bottom).
	//
	// This affects the children allocation during transitions, when they exceed the
	// size of the squeezer.
	//
	// For example, 0.5 means the child will be centered, 0 means it will keep the
	// top side aligned and overflow the bottom side, and 1 means the opposite.
	@(link_name = "adw_squeezer_set_yalign")
	squeezer_set_yalign :: proc(self: ^Squeezer, yalign: c.float) ---
	@(link_name = "adw_squeezer_page_get_type")
	squeezer_page_get_type :: proc() -> c.size_t ---
	// Returns the squeezer child to which @self belongs.
	@(link_name = "adw_squeezer_page_get_child")
	squeezer_page_get_child :: proc(self: ^SqueezerPage) -> ^gtk.Widget ---
	// Gets whether @self is enabled.
	@(link_name = "adw_squeezer_page_get_enabled")
	squeezer_page_get_enabled :: proc(self: ^SqueezerPage) -> b32 ---
	// Sets whether @self is enabled.
	//
	// If a child is disabled, it will be ignored when looking for the child
	// fitting the available size best.
	//
	// This allows to programmatically and prematurely hide a child even if it fits
	// in the available space.
	//
	// This can be used e.g. to ensure a certain child is hidden below a certain
	// window width, or any other constraint you find suitable.
	@(link_name = "adw_squeezer_page_set_enabled")
	squeezer_page_set_enabled :: proc(self: ^SqueezerPage, enabled: b32) ---
	@(link_name = "adw_status_page_get_type")
	status_page_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwStatusPage`.
	@(link_name = "adw_status_page_new")
	status_page_new :: proc() -> ^StatusPage ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_status_page_get_child")
	status_page_get_child :: proc(self: ^StatusPage) -> ^gtk.Widget ---
	// Gets the description markup for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_status_page_get_description")
	status_page_get_description :: proc(self: ^StatusPage) -> cstring ---
	// Gets the icon name for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_status_page_get_icon_name")
	status_page_get_icon_name :: proc(self: ^StatusPage) -> cstring ---
	// Gets the paintable for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_status_page_get_paintable")
	status_page_get_paintable :: proc(self: ^StatusPage) -> ^gdk.Paintable ---
	// Gets the title for @self.
	@(link_name = "adw_status_page_get_title")
	status_page_get_title :: proc(self: ^StatusPage) -> cstring ---
	// Sets the child widget of @self.
	@(link_name = "adw_status_page_set_child")
	status_page_set_child :: proc(self: ^StatusPage, child: ^gtk.Widget) ---
	// Sets the description markup for @self.
	//
	// The description is displayed below the title. It is parsed as Pango markup.
	@(link_name = "adw_status_page_set_description")
	status_page_set_description :: proc(self: ^StatusPage, description: cstring) ---
	// Sets the icon name for @self.
	//
	// Changing this will set [property@StatusPage:paintable] to `NULL`.
	@(link_name = "adw_status_page_set_icon_name")
	status_page_set_icon_name :: proc(self: ^StatusPage, icon_name: cstring) ---
	// Sets the paintable for @self.
	//
	// Changing this will set [property@StatusPage:icon-name] to `NULL`.
	@(link_name = "adw_status_page_set_paintable")
	status_page_set_paintable :: proc(self: ^StatusPage, paintable: ^gdk.Paintable) ---
	// Sets the title for @self.
	//
	// The title is displayed below the icon. It is not parsed as Pango markup.
	@(link_name = "adw_status_page_set_title")
	status_page_set_title :: proc(self: ^StatusPage, title: cstring) ---
	@(link_name = "adw_style_manager_get_type")
	style_manager_get_type :: proc() -> c.size_t ---
	// Gets the current system accent color.
	//
	// See also [property@StyleManager:accent-color-rgba].
	@(link_name = "adw_style_manager_get_accent_color")
	style_manager_get_accent_color :: proc(self: ^StyleManager) -> AccentColor ---
	// Gets the current system accent color as a `GdkRGBA`.
	//
	// Equivalent to calling [func@AccentColor.to_rgba] on the value of
	// [property@StyleManager:accent-color].
	//
	// This is a background color. The matching foreground color is white.
	// return transfer: full, nullable: false
	@(link_name = "adw_style_manager_get_accent_color_rgba")
	style_manager_get_accent_color_rgba :: proc(self: ^StyleManager) -> ^gdk.RGBA ---
	// Gets the requested application color scheme.
	@(link_name = "adw_style_manager_get_color_scheme")
	style_manager_get_color_scheme :: proc(self: ^StyleManager) -> ColorScheme ---
	// Gets whether the application is using dark appearance.
	//
	// This can be used to query the current appearance, as requested via
	// [property@StyleManager:color-scheme].
	@(link_name = "adw_style_manager_get_dark")
	style_manager_get_dark :: proc(self: ^StyleManager) -> b32 ---
	// Gets the display the style manager is associated with.
	//
	// The display will be `NULL` for the style manager returned by
	// [func@StyleManager.get_default].
	// return transfer: none, nullable: true
	@(link_name = "adw_style_manager_get_display")
	style_manager_get_display :: proc(self: ^StyleManager) -> ^gdk.Display ---
	// Gets the system document font.
	//
	// The font is in the same format as [property@Gtk.Settings:gtk-font-name],
	// e.g. "Adwaita Sans 12".
	//
	// Use [func@Pango.FontDescription.from_string] to parse it.
	@(link_name = "adw_style_manager_get_document_font_name")
	style_manager_get_document_font_name :: proc(self: ^StyleManager) -> cstring ---
	// Gets whether the application is using high contrast appearance.
	//
	// This cannot be overridden by applications.
	@(link_name = "adw_style_manager_get_high_contrast")
	style_manager_get_high_contrast :: proc(self: ^StyleManager) -> b32 ---
	// Gets the system monospace font.
	//
	// The font is in the same format as [property@Gtk.Settings:gtk-font-name],
	// e.g. "Adwaita Mono 11".
	//
	// Use [func@Pango.FontDescription.from_string] to parse it.
	@(link_name = "adw_style_manager_get_monospace_font_name")
	style_manager_get_monospace_font_name :: proc(self: ^StyleManager) -> cstring ---
	// Gets whether the system supports accent colors.
	//
	// This can be used to check if the current environment provides an accent color
	// preference. For example, applications might want to show a preference for
	// choosing accent color if it's set to `FALSE`.
	//
	// See [property@StyleManager:accent-color].
	@(link_name = "adw_style_manager_get_system_supports_accent_colors")
	style_manager_get_system_supports_accent_colors :: proc(self: ^StyleManager) -> b32 ---
	// Gets whether the system supports color schemes.
	//
	// This can be used to check if the current environment provides a color scheme
	// preference. For example, applications might want to show a separate
	// appearance switcher if it's set to `FALSE`.
	@(link_name = "adw_style_manager_get_system_supports_color_schemes")
	style_manager_get_system_supports_color_schemes :: proc(self: ^StyleManager) -> b32 ---
	// Sets the requested application color scheme.
	//
	// The effective appearance will be decided based on the application color
	// scheme and the system preferred color scheme. The
	// [property@StyleManager:dark] property can be used to query the current
	// effective appearance.
	//
	// The [enum@Adw.ColorScheme.prefer-light] color scheme results in the
	// application using light appearance unless the system prefers dark colors.
	// This is the default value.
	//
	// The [enum@Adw.ColorScheme.prefer-dark] color scheme results in the
	// application using dark appearance, but can still switch to the light
	// appearance if the system can prefers it, for example, when the high contrast
	// preference is enabled.
	//
	// The [enum@Adw.ColorScheme.force-light] and [enum@Adw.ColorScheme.force-dark]
	// values ignore the system preference entirely. They are useful if the
	// application wants to match its UI to its content or to provide a separate
	// color scheme switcher.
	//
	// If a per-[class@Gdk.Display] style manager has its color scheme set to
	// [enum@Adw.ColorScheme.default], it will inherit the color scheme from the
	// default style manager.
	//
	// For the default style manager, [enum@Adw.ColorScheme.default] is equivalent
	// to [enum@Adw.ColorScheme.prefer-light].
	//
	// The [property@StyleManager:system-supports-color-schemes] property can be
	// used to check if the current environment provides a color scheme
	// preference.
	@(link_name = "adw_style_manager_set_color_scheme")
	style_manager_set_color_scheme :: proc(self: ^StyleManager, color_scheme: ColorScheme) ---
	// Gets the default `AdwStyleManager` instance.
	//
	// It manages all [class@Gdk.Display] instances unless the style manager for
	// that display has an override.
	//
	// See [func@StyleManager.get_for_display].
	@(link_name = "adw_style_manager_get_default")
	style_manager_get_default :: proc() -> ^StyleManager ---
	// Gets the `AdwStyleManager` instance managing @display.
	//
	// It can be used to override styles for that specific display instead of the
	// whole application.
	//
	// Most applications should use [func@StyleManager.get_default] instead.
	@(link_name = "adw_style_manager_get_for_display")
	style_manager_get_for_display :: proc(display: ^gdk.Display) -> ^StyleManager ---
	@(link_name = "adw_swipe_tracker_get_type")
	swipe_tracker_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSwipeTracker` for @widget.
	// return transfer: full, nullable: false
	@(link_name = "adw_swipe_tracker_new")
	swipe_tracker_new :: proc(swipeable: ^Swipeable) -> ^SwipeTracker ---
	// Gets whether to allow swiping for more than one snap point at a time.
	@(link_name = "adw_swipe_tracker_get_allow_long_swipes")
	swipe_tracker_get_allow_long_swipes :: proc(self: ^SwipeTracker) -> b32 ---
	// Gets whether @self can be dragged with mouse pointer.
	@(link_name = "adw_swipe_tracker_get_allow_mouse_drag")
	swipe_tracker_get_allow_mouse_drag :: proc(self: ^SwipeTracker) -> b32 ---
	// Gets whether to allow touchscreen swiping from `GtkWindowHandle`.
	@(link_name = "adw_swipe_tracker_get_allow_window_handle")
	swipe_tracker_get_allow_window_handle :: proc(self: ^SwipeTracker) -> b32 ---
	// Gets whether @self is enabled.
	@(link_name = "adw_swipe_tracker_get_enabled")
	swipe_tracker_get_enabled :: proc(self: ^SwipeTracker) -> b32 ---
	// Gets whether to allow swiping past the first available snap point.
	@(link_name = "adw_swipe_tracker_get_lower_overshoot")
	swipe_tracker_get_lower_overshoot :: proc(self: ^SwipeTracker) -> b32 ---
	// Gets whether @self is reversing the swipe direction.
	@(link_name = "adw_swipe_tracker_get_reversed")
	swipe_tracker_get_reversed :: proc(self: ^SwipeTracker) -> b32 ---
	// Get the widget @self is attached to.
	@(link_name = "adw_swipe_tracker_get_swipeable")
	swipe_tracker_get_swipeable :: proc(self: ^SwipeTracker) -> ^Swipeable ---
	// Gets whether to allow swiping past the last available snap point.
	@(link_name = "adw_swipe_tracker_get_upper_overshoot")
	swipe_tracker_get_upper_overshoot :: proc(self: ^SwipeTracker) -> b32 ---
	// Sets whether to allow swiping for more than one snap point at a time.
	//
	// If the value is `FALSE`, each swipe can only move to the adjacent snap
	// points.
	@(link_name = "adw_swipe_tracker_set_allow_long_swipes")
	swipe_tracker_set_allow_long_swipes :: proc(self: ^SwipeTracker, allow_long_swipes: b32) ---
	// Sets whether @self can be dragged with mouse pointer.
	@(link_name = "adw_swipe_tracker_set_allow_mouse_drag")
	swipe_tracker_set_allow_mouse_drag :: proc(self: ^SwipeTracker, allow_mouse_drag: b32) ---
	// Sets whether to allow touchscreen swiping from `GtkWindowHandle`.
	//
	// Setting it to `TRUE` will make dragging the window impossible.
	@(link_name = "adw_swipe_tracker_set_allow_window_handle")
	swipe_tracker_set_allow_window_handle :: proc(self: ^SwipeTracker, allow_window_handle: b32) ---
	// Sets whether @self is enabled.
	//
	// When it's not enabled, no events will be processed. Usually widgets will want
	// to expose this via a property.
	@(link_name = "adw_swipe_tracker_set_enabled")
	swipe_tracker_set_enabled :: proc(self: ^SwipeTracker, enabled: b32) ---
	// Sets whether to allow swiping past the first available snap point.
	@(link_name = "adw_swipe_tracker_set_lower_overshoot")
	swipe_tracker_set_lower_overshoot :: proc(self: ^SwipeTracker, overshoot: b32) ---
	// Sets whether to reverse the swipe direction.
	//
	// If the swipe tracker is horizontal, it can be used for supporting RTL text
	// direction.
	@(link_name = "adw_swipe_tracker_set_reversed")
	swipe_tracker_set_reversed :: proc(self: ^SwipeTracker, reversed: b32) ---
	// Sets whether to allow swiping past the last available snap point.
	@(link_name = "adw_swipe_tracker_set_upper_overshoot")
	swipe_tracker_set_upper_overshoot :: proc(self: ^SwipeTracker, overshoot: b32) ---
	// Moves the current progress value by @delta.
	//
	// This can be used to adjust the current position if snap points move during
	// the gesture.
	@(link_name = "adw_swipe_tracker_shift_position")
	swipe_tracker_shift_position :: proc(self: ^SwipeTracker, delta: c.double) ---
	@(link_name = "adw_switch_row_get_type")
	switch_row_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwSwitchRow`.
	@(link_name = "adw_switch_row_new")
	switch_row_new :: proc() -> ^SwitchRow ---
	// Gets whether @self is in its "on" or "off" position.
	@(link_name = "adw_switch_row_get_active")
	switch_row_get_active :: proc(self: ^SwitchRow) -> b32 ---
	// Sets whether @self is in its "on" or "off" position
	@(link_name = "adw_switch_row_set_active")
	switch_row_set_active :: proc(self: ^SwitchRow, is_active: b32) ---
	@(link_name = "adw_tab_bar_get_type")
	tab_bar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwTabBar`.
	@(link_name = "adw_tab_bar_new")
	tab_bar_new :: proc() -> ^TabBar ---
	// Gets whether the tabs automatically hide.
	@(link_name = "adw_tab_bar_get_autohide")
	tab_bar_get_autohide :: proc(self: ^TabBar) -> b32 ---
	// Gets the widget shown after the tabs.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_bar_get_end_action_widget")
	tab_bar_get_end_action_widget :: proc(self: ^TabBar) -> ^gtk.Widget ---
	// Gets whether tabs expand to full width.
	@(link_name = "adw_tab_bar_get_expand_tabs")
	tab_bar_get_expand_tabs :: proc(self: ^TabBar) -> b32 ---
	// Gets the current drag action during a drop.
	//
	// This method should only be used from inside a
	// [signal@TabBar::extra-drag-drop] handler.
	//
	// The action will be a subset of what was originally passed to
	// [method@TabBar.setup_extra_drop_target].
	@(link_name = "adw_tab_bar_get_extra_drag_preferred_action")
	tab_bar_get_extra_drag_preferred_action :: proc(self: ^TabBar) -> gdk.DragAction ---
	// Gets whether drop data should be preloaded on hover.
	@(link_name = "adw_tab_bar_get_extra_drag_preload")
	tab_bar_get_extra_drag_preload :: proc(self: ^TabBar) -> b32 ---
	// Gets whether tabs use inverted layout.
	@(link_name = "adw_tab_bar_get_inverted")
	tab_bar_get_inverted :: proc(self: ^TabBar) -> b32 ---
	// Gets whether @self is overflowing.
	//
	// If `TRUE`, all tabs cannot be displayed at once and require scrolling.
	@(link_name = "adw_tab_bar_get_is_overflowing")
	tab_bar_get_is_overflowing :: proc(self: ^TabBar) -> b32 ---
	// Gets the widget shown before the tabs.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_bar_get_start_action_widget")
	tab_bar_get_start_action_widget :: proc(self: ^TabBar) -> ^gtk.Widget ---
	// Gets whether the tabs are currently revealed.
	//
	// See [property@TabBar:autohide].
	@(link_name = "adw_tab_bar_get_tabs_revealed")
	tab_bar_get_tabs_revealed :: proc(self: ^TabBar) -> b32 ---
	// Gets the tab view @self controls.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_bar_get_view")
	tab_bar_get_view :: proc(self: ^TabBar) -> ^TabView ---
	// Sets whether the tabs automatically hide.
	//
	// If set to `TRUE`, the tab bar disappears when [property@TabBar:view] has 0
	// or 1 tab, no pinned tabs, and no tab is being transferred.
	//
	// See [property@TabBar:tabs-revealed].
	@(link_name = "adw_tab_bar_set_autohide")
	tab_bar_set_autohide :: proc(self: ^TabBar, autohide: b32) ---
	// Sets the widget to show after the tabs.
	@(link_name = "adw_tab_bar_set_end_action_widget")
	tab_bar_set_end_action_widget :: proc(self: ^TabBar, widget: ^gtk.Widget) ---
	// Sets whether tabs expand to full width.
	//
	// If set to `TRUE`, the tabs will always vary width filling the whole width
	// when possible, otherwise tabs will always have the minimum possible size.
	@(link_name = "adw_tab_bar_set_expand_tabs")
	tab_bar_set_expand_tabs :: proc(self: ^TabBar, expand_tabs: b32) ---
	// Sets whether drop data should be preloaded on hover.
	//
	// See [property@Gtk.DropTarget:preload].
	@(link_name = "adw_tab_bar_set_extra_drag_preload")
	tab_bar_set_extra_drag_preload :: proc(self: ^TabBar, preload: b32) ---
	// Sets whether tabs tabs use inverted layout.
	//
	// If set to `TRUE`, non-pinned tabs will have the close button at the beginning
	// and the indicator at the end rather than the opposite.
	@(link_name = "adw_tab_bar_set_inverted")
	tab_bar_set_inverted :: proc(self: ^TabBar, inverted: b32) ---
	// Sets the widget to show before the tabs.
	@(link_name = "adw_tab_bar_set_start_action_widget")
	tab_bar_set_start_action_widget :: proc(self: ^TabBar, widget: ^gtk.Widget) ---
	// Sets the tab view @self controls.
	@(link_name = "adw_tab_bar_set_view")
	tab_bar_set_view :: proc(self: ^TabBar, view: ^TabView) ---
	// Sets up an extra drop target on tabs.
	//
	// This allows to drag arbitrary content onto tabs, for example URLs in a web
	// browser.
	//
	// If a tab is hovered for a certain period of time while dragging the content,
	// it will be automatically selected.
	//
	// The [signal@TabBar::extra-drag-drop] signal can be used to handle the drop.
	@(link_name = "adw_tab_bar_setup_extra_drop_target")
	tab_bar_setup_extra_drop_target_c :: proc(self: ^TabBar, actions: gdk.DragAction, types: [^]c.size_t, n_types: c.size_t) ---
	@(link_name = "adw_tab_button_get_type")
	tab_button_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwTabButton`.
	@(link_name = "adw_tab_button_new")
	tab_button_new :: proc() -> ^TabButton ---
	// Gets the tab view @self displays.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_button_get_view")
	tab_button_get_view :: proc(self: ^TabButton) -> ^TabView ---
	// Sets the tab view to display.
	@(link_name = "adw_tab_button_set_view")
	tab_button_set_view :: proc(self: ^TabButton, view: ^TabView) ---
	@(link_name = "adw_tab_overview_get_type")
	tab_overview_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwTabOverview`.
	@(link_name = "adw_tab_overview_new")
	tab_overview_new :: proc() -> ^TabOverview ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_overview_get_child")
	tab_overview_get_child :: proc(self: ^TabOverview) -> ^gtk.Widget ---
	// Gets whether to new tab button is enabled for @self.
	@(link_name = "adw_tab_overview_get_enable_new_tab")
	tab_overview_get_enable_new_tab :: proc(self: ^TabOverview) -> b32 ---
	// Gets whether search in tabs is enabled for @self.
	@(link_name = "adw_tab_overview_get_enable_search")
	tab_overview_get_enable_search :: proc(self: ^TabOverview) -> b32 ---
	// Gets the current action during a drop on the extra_drop_target.
	@(link_name = "adw_tab_overview_get_extra_drag_preferred_action")
	tab_overview_get_extra_drag_preferred_action :: proc(self: ^TabOverview) -> gdk.DragAction ---
	// Gets the current drag action during a drop.
	//
	// This method should only be used from inside a
	// [signal@TabOverview::extra-drag-drop] handler.
	//
	// The action will be a subset of what was originally passed to
	// [method@TabOverview.setup_extra_drop_target].
	@(link_name = "adw_tab_overview_get_extra_drag_preload")
	tab_overview_get_extra_drag_preload :: proc(self: ^TabOverview) -> b32 ---
	// Gets whether thumbnails use inverted layout.
	@(link_name = "adw_tab_overview_get_inverted")
	tab_overview_get_inverted :: proc(self: ^TabOverview) -> b32 ---
	// Gets whether @self is open.
	@(link_name = "adw_tab_overview_get_open")
	tab_overview_get_open :: proc(self: ^TabOverview) -> b32 ---
	// Gets whether search is currently active for @self.
	//
	// See [property@TabOverview:enable-search].
	@(link_name = "adw_tab_overview_get_search_active")
	tab_overview_get_search_active :: proc(self: ^TabOverview) -> b32 ---
	// Gets the secondary menu model for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_overview_get_secondary_menu")
	tab_overview_get_secondary_menu :: proc(self: ^TabOverview) -> ^gio.MenuModel ---
	// Gets whether end title buttons are shown in @self's header bar.
	@(link_name = "adw_tab_overview_get_show_end_title_buttons")
	tab_overview_get_show_end_title_buttons :: proc(self: ^TabOverview) -> b32 ---
	// Gets whether start title buttons are shown in @self's header bar.
	@(link_name = "adw_tab_overview_get_show_start_title_buttons")
	tab_overview_get_show_start_title_buttons :: proc(self: ^TabOverview) -> b32 ---
	// Gets the tab view @self controls.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_overview_get_view")
	tab_overview_get_view :: proc(self: ^TabOverview) -> ^TabView ---
	// Sets the child widget of @self.
	@(link_name = "adw_tab_overview_set_child")
	tab_overview_set_child :: proc(self: ^TabOverview, child: ^gtk.Widget) ---
	// Sets whether to enable new tab button for @self.
	//
	// Connect to the [signal@TabOverview::create-tab] signal to use it.
	@(link_name = "adw_tab_overview_set_enable_new_tab")
	tab_overview_set_enable_new_tab :: proc(self: ^TabOverview, enable_new_tab: b32) ---
	// Sets whether to enable search in tabs for @self.
	//
	// Search matches tab titles and tooltips, as well as keywords, set via
	// [property@TabPage:keyword]. Use keywords to search in e.g. page URLs in a web
	// browser.
	//
	// During search, tab reordering and drag-n-drop are disabled.
	//
	// Use [property@TabOverview:search-active] to check out if search is currently
	// active.
	@(link_name = "adw_tab_overview_set_enable_search")
	tab_overview_set_enable_search :: proc(self: ^TabOverview, enable_search: b32) ---
	// Sets whether drop data should be preloaded on hover.
	//
	// See [property@Gtk.DropTarget:preload].
	@(link_name = "adw_tab_overview_set_extra_drag_preload")
	tab_overview_set_extra_drag_preload :: proc(self: ^TabOverview, preload: b32) ---
	// Sets whether thumbnails use inverted layout.
	//
	// If set to `TRUE`, thumbnails will have the close or unpin button at the
	// beginning and the indicator at the end rather than the other way around.
	@(link_name = "adw_tab_overview_set_inverted")
	tab_overview_set_inverted :: proc(self: ^TabOverview, inverted: b32) ---
	// Sets whether the to open @self.
	@(link_name = "adw_tab_overview_set_open")
	tab_overview_set_open :: proc(self: ^TabOverview, open: b32) ---
	// Sets the secondary menu model for @self.
	//
	// Use it to add extra actions, e.g. to open a new window or undo closed tab.
	@(link_name = "adw_tab_overview_set_secondary_menu")
	tab_overview_set_secondary_menu :: proc(self: ^TabOverview, secondary_menu: ^gio.MenuModel) ---
	// Sets whether to show end title buttons in @self's header bar.
	//
	// See [property@HeaderBar:show-start-title-buttons] for the other side.
	@(link_name = "adw_tab_overview_set_show_end_title_buttons")
	tab_overview_set_show_end_title_buttons :: proc(self: ^TabOverview, show_end_title_buttons: b32) ---
	// Sets whether to show start title buttons in @self's header bar.
	//
	// See [property@HeaderBar:show-end-title-buttons] for the other side.
	@(link_name = "adw_tab_overview_set_show_start_title_buttons")
	tab_overview_set_show_start_title_buttons :: proc(self: ^TabOverview, show_start_title_buttons: b32) ---
	// Sets the tab view to control.
	//
	// The view must be inside @self, see [property@TabOverview:child].
	@(link_name = "adw_tab_overview_set_view")
	tab_overview_set_view :: proc(self: ^TabOverview, view: ^TabView) ---
	// Sets up an extra drop target on tabs.
	//
	// This allows to drag arbitrary content onto tabs, for example URLs in a web
	// browser.
	//
	// If a tab is hovered for a certain period of time while dragging the content,
	// it will be automatically selected.
	//
	// The [signal@TabOverview::extra-drag-drop] signal can be used to handle the
	// drop.
	@(link_name = "adw_tab_overview_setup_extra_drop_target")
	tab_overview_setup_extra_drop_target_c :: proc(self: ^TabOverview, actions: gdk.DragAction, types: [^]c.size_t, n_types: c.size_t) ---
	@(link_name = "adw_tab_page_get_type")
	tab_page_get_type :: proc() -> c.size_t ---
	// Gets the child of @self.
	@(link_name = "adw_tab_page_get_child")
	tab_page_get_child :: proc(self: ^TabPage) -> ^gtk.Widget ---
	// Gets the icon of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_page_get_icon")
	tab_page_get_icon :: proc(self: ^TabPage) -> ^gio.Icon ---
	// Gets whether the indicator of @self is activatable.
	@(link_name = "adw_tab_page_get_indicator_activatable")
	tab_page_get_indicator_activatable :: proc(self: ^TabPage) -> b32 ---
	// Gets the indicator icon of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_page_get_indicator_icon")
	tab_page_get_indicator_icon :: proc(self: ^TabPage) -> ^gio.Icon ---
	// Gets the tooltip of the indicator icon of @self.
	@(link_name = "adw_tab_page_get_indicator_tooltip")
	tab_page_get_indicator_tooltip :: proc(self: ^TabPage) -> cstring ---
	// Gets the search keyword of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_page_get_keyword")
	tab_page_get_keyword :: proc(self: ^TabPage) -> cstring ---
	// Gets whether to live thumbnail is enabled @self.
	@(link_name = "adw_tab_page_get_live_thumbnail")
	tab_page_get_live_thumbnail :: proc(self: ^TabPage) -> b32 ---
	// Gets whether @self is loading.
	@(link_name = "adw_tab_page_get_loading")
	tab_page_get_loading :: proc(self: ^TabPage) -> b32 ---
	// Gets whether @self needs attention.
	@(link_name = "adw_tab_page_get_needs_attention")
	tab_page_get_needs_attention :: proc(self: ^TabPage) -> b32 ---
	// Gets the parent page of @self.
	//
	// See [method@TabView.add_page] and [method@TabView.close_page].
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_page_get_parent")
	tab_page_get_parent :: proc(self: ^TabPage) -> ^TabPage ---
	// Gets whether @self is pinned.
	//
	// See [method@TabView.set_page_pinned].
	@(link_name = "adw_tab_page_get_pinned")
	tab_page_get_pinned :: proc(self: ^TabPage) -> b32 ---
	// Gets whether @self is selected.
	@(link_name = "adw_tab_page_get_selected")
	tab_page_get_selected :: proc(self: ^TabPage) -> b32 ---
	// Gets the horizontal alignment of the thumbnail for @self.
	@(link_name = "adw_tab_page_get_thumbnail_xalign")
	tab_page_get_thumbnail_xalign :: proc(self: ^TabPage) -> c.float ---
	// Gets the vertical alignment of the thumbnail for @self.
	@(link_name = "adw_tab_page_get_thumbnail_yalign")
	tab_page_get_thumbnail_yalign :: proc(self: ^TabPage) -> c.float ---
	// Gets the title of @self.
	@(link_name = "adw_tab_page_get_title")
	tab_page_get_title :: proc(self: ^TabPage) -> cstring ---
	// Gets the tooltip of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_page_get_tooltip")
	tab_page_get_tooltip :: proc(self: ^TabPage) -> cstring ---
	// Invalidates thumbnail for @self.
	//
	// If an [class@TabOverview] is open, the thumbnail representing @self will be
	// immediately updated. Otherwise it will be update when opening the overview.
	//
	// Does nothing if [property@TabPage:live-thumbnail] is set to `TRUE`.
	//
	// See also [method@TabView.invalidate_thumbnails].
	@(link_name = "adw_tab_page_invalidate_thumbnail")
	tab_page_invalidate_thumbnail :: proc(self: ^TabPage) ---
	// Sets the icon of @self.
	//
	// [class@TabBar] and [class@TabOverview] display the icon next to the title,
	// unless [property@TabPage:loading] is set to `TRUE`.
	//
	// `AdwTabBar` also won't show the icon if the page is pinned and
	// [propertyTabPage:indicator-icon] is set.
	@(link_name = "adw_tab_page_set_icon")
	tab_page_set_icon :: proc(self: ^TabPage, icon: ^gio.Icon) ---
	// Sets whether the indicator of @self is activatable.
	//
	// If set to `TRUE`, [signal@TabView::indicator-activated] will be emitted
	// when the indicator icon is clicked.
	//
	// If [property@TabPage:indicator-icon] is not set, does nothing.
	@(link_name = "adw_tab_page_set_indicator_activatable")
	tab_page_set_indicator_activatable :: proc(self: ^TabPage, activatable: b32) ---
	// Sets the indicator icon of @self.
	//
	// A common use case is an audio or camera indicator in a web browser.
	//
	// [class@TabBar] will show it at the beginning of the tab, alongside icon
	// representing [property@TabPage:icon] or loading spinner.
	//
	// If the page is pinned, the indicator will be shown instead of icon or
	// spinner.
	//
	// [class@TabOverview] will show it at the at the top part of the thumbnail.
	//
	// [property@TabPage:indicator-tooltip] can be used to set the tooltip on the
	// indicator icon.
	//
	// If [property@TabPage:indicator-activatable] is set to `TRUE`, the
	// indicator icon can act as a button.
	@(link_name = "adw_tab_page_set_indicator_icon")
	tab_page_set_indicator_icon :: proc(self: ^TabPage, indicator_icon: ^gio.Icon) ---
	// Sets the tooltip of the indicator icon of @self.
	//
	// The tooltip can be marked up with the Pango text markup language.
	//
	// See [property@TabPage:indicator-icon].
	@(link_name = "adw_tab_page_set_indicator_tooltip")
	tab_page_set_indicator_tooltip :: proc(self: ^TabPage, tooltip: cstring) ---
	// Sets the search keyword for @self.
	//
	// [class@TabOverview] can search pages by their keywords in addition to their
	// titles and tooltips.
	//
	// Keywords allow to include e.g. page URLs into tab search in a web browser.
	@(link_name = "adw_tab_page_set_keyword")
	tab_page_set_keyword :: proc(self: ^TabPage, keyword: cstring) ---
	// Sets whether to enable live thumbnail for @self.
	//
	// When set to `TRUE`, @self's thumbnail in [class@TabOverview] will update
	// immediately when @self is redrawn or resized.
	//
	// If it's set to `FALSE`, the thumbnail will only be live when the @self is
	// selected, and otherwise it will be static and will only update when
	// [method@TabPage.invalidate_thumbnail] or
	// [method@TabView.invalidate_thumbnails] is called.
	@(link_name = "adw_tab_page_set_live_thumbnail")
	tab_page_set_live_thumbnail :: proc(self: ^TabPage, live_thumbnail: b32) ---
	// Sets whether @self is loading.
	//
	// If set to `TRUE`, [class@TabBar] and [class@TabOverview] will display a
	// spinner in place of icon.
	//
	// If the page is pinned and [property@TabPage:indicator-icon] is set, loading
	// status will not be visible with `AdwTabBar`.
	@(link_name = "adw_tab_page_set_loading")
	tab_page_set_loading :: proc(self: ^TabPage, loading: b32) ---
	// Sets whether @self needs attention.
	//
	// [class@TabBar] will display a line under the tab representing the page if
	// set to `TRUE`. If the tab is not visible, the corresponding edge of the tab
	// bar will be highlighted.
	//
	// [class@TabOverview] will display a dot in the corner of the thumbnail if set
	// to `TRUE`.
	//
	// [class@TabButton] will display a dot if any of the pages that aren't
	// selected have [property@TabPage:needs-attention] set to `TRUE`.
	@(link_name = "adw_tab_page_set_needs_attention")
	tab_page_set_needs_attention :: proc(self: ^TabPage, needs_attention: b32) ---
	// Sets the horizontal alignment of the thumbnail for @self.
	//
	// If the page is so wide that [class@TabOverview] can't display it completely
	// and has to crop it, horizontal alignment will determine which part of the
	// page will be visible.
	//
	// For example, 0.5 means the center of the page will be visible, 0 means the
	// start edge will be visible and 1 means the end edge will be visible.
	//
	// The default horizontal alignment is 0.
	@(link_name = "adw_tab_page_set_thumbnail_xalign")
	tab_page_set_thumbnail_xalign :: proc(self: ^TabPage, xalign: c.float) ---
	// Sets the vertical alignment of the thumbnail for @self.
	//
	// If the page is so tall that [class@TabOverview] can't display it completely
	// and has to crop it, vertical alignment will determine which part of the page
	// will be visible.
	//
	// For example, 0.5 means the center of the page will be visible, 0 means the
	// top edge will be visible and 1 means the bottom edge will be visible.
	//
	// The default vertical alignment is 0.
	@(link_name = "adw_tab_page_set_thumbnail_yalign")
	tab_page_set_thumbnail_yalign :: proc(self: ^TabPage, yalign: c.float) ---
	// [class@TabBar] will display it in the center of the tab unless it's pinned,
	// and will use it as a tooltip unless [property@TabPage:tooltip] is set.
	//
	// [class@TabOverview] will display it below the thumbnail unless it's pinned,
	// or inside the card otherwise, and will use it as a tooltip unless
	// [property@TabPage:tooltip] is set.
	//
	// Sets the title of @self.
	@(link_name = "adw_tab_page_set_title")
	tab_page_set_title :: proc(self: ^TabPage, title: cstring) ---
	// Sets the tooltip of @self.
	//
	// The tooltip can be marked up with the Pango text markup language.
	//
	// If not set, [class@TabBar] and [class@TabOverview] will use
	// [property@TabPage:title] as a tooltip instead.
	@(link_name = "adw_tab_page_set_tooltip")
	tab_page_set_tooltip :: proc(self: ^TabPage, tooltip: cstring) ---
	@(link_name = "adw_tab_view_get_type")
	tab_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwTabView`.
	@(link_name = "adw_tab_view_new")
	tab_view_new :: proc() -> ^TabView ---
	// Adds @child to @self with @parent as the parent.
	//
	// This function can be used to automatically position new pages, and to select
	// the correct page when this page is closed while being selected (see
	// [method@TabView.close_page]).
	//
	// If @parent is `NULL`, this function is equivalent to [method@TabView.append].
	@(link_name = "adw_tab_view_add_page")
	tab_view_add_page :: proc(self: ^TabView, child: ^gtk.Widget, parent: ^TabPage) -> ^TabPage ---
	// Adds @shortcuts for @self.
	//
	// See [property@TabView:shortcuts] for details.
	@(link_name = "adw_tab_view_add_shortcuts")
	tab_view_add_shortcuts :: proc(self: ^TabView, shortcuts: TabViewShortcuts) ---
	// Inserts @child as the last non-pinned page.
	@(link_name = "adw_tab_view_append")
	tab_view_append :: proc(self: ^TabView, child: ^gtk.Widget) -> ^TabPage ---
	// Inserts @child as the last pinned page.
	@(link_name = "adw_tab_view_append_pinned")
	tab_view_append_pinned :: proc(self: ^TabView, child: ^gtk.Widget) -> ^TabPage ---
	// Requests to close all pages other than @page.
	@(link_name = "adw_tab_view_close_other_pages")
	tab_view_close_other_pages :: proc(self: ^TabView, page: ^TabPage) ---
	// Requests to close @page.
	//
	// Calling this function will result in the [signal@TabView::close-page] signal
	// being emitted for @page. Closing the page can then be confirmed or
	// denied via [method@TabView.close_page_finish].
	//
	// If the page is waiting for a [method@TabView.close_page_finish] call, this
	// function will do nothing.
	//
	// The default handler for [signal@TabView::close-page] will immediately confirm
	// closing the page if it's non-pinned, or reject it if it's pinned. This
	// behavior can be changed by registering your own handler for that signal.
	//
	// If @page was selected, another page will be selected instead:
	//
	// If the [property@TabPage:parent] value is `NULL`, the next page will be
	// selected when possible, or if the page was already last, the previous page
	// will be selected instead.
	//
	// If it's not `NULL`, the previous page will be selected if it's a descendant
	// (possibly indirect) of the parent. If both the previous page and the parent
	// are pinned, the parent will be selected instead.
	@(link_name = "adw_tab_view_close_page")
	tab_view_close_page :: proc(self: ^TabView, page: ^TabPage) ---
	// Completes a [method@TabView.close_page] call for @page.
	//
	// If @confirm is `TRUE`, @page will be closed. If it's `FALSE`, it will be
	// reverted to its previous state and [method@TabView.close_page] can be called
	// for it again.
	//
	// This function should not be called unless a custom handler for
	// [signal@TabView::close-page] is used.
	@(link_name = "adw_tab_view_close_page_finish")
	tab_view_close_page_finish :: proc(self: ^TabView, page: ^TabPage, confirm: b32) ---
	// Requests to close all pages after @page.
	@(link_name = "adw_tab_view_close_pages_after")
	tab_view_close_pages_after :: proc(self: ^TabView, page: ^TabPage) ---
	// Requests to close all pages before @page.
	@(link_name = "adw_tab_view_close_pages_before")
	tab_view_close_pages_before :: proc(self: ^TabView, page: ^TabPage) ---
	// Gets the default icon of @self.
	@(link_name = "adw_tab_view_get_default_icon")
	tab_view_get_default_icon :: proc(self: ^TabView) -> ^gio.Icon ---
	// Whether a page is being transferred.
	//
	// The corresponding property will be set to `TRUE` when a drag-n-drop tab
	// transfer starts on any `AdwTabView`, and to `FALSE` after it ends.
	//
	// During the transfer, children cannot receive pointer input and a tab can
	// be safely dropped on the tab view.
	@(link_name = "adw_tab_view_get_is_transferring_page")
	tab_view_get_is_transferring_page :: proc(self: ^TabView) -> b32 ---
	// Gets the tab context menu model for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_view_get_menu_model")
	tab_view_get_menu_model :: proc(self: ^TabView) -> ^gio.MenuModel ---
	// Gets the number of pages in @self.
	@(link_name = "adw_tab_view_get_n_pages")
	tab_view_get_n_pages :: proc(self: ^TabView) -> c.int ---
	// Gets the number of pinned pages in @self.
	//
	// See [method@TabView.set_page_pinned].
	@(link_name = "adw_tab_view_get_n_pinned_pages")
	tab_view_get_n_pinned_pages :: proc(self: ^TabView) -> c.int ---
	// Gets the [class@TabPage] representing the child at @position.
	@(link_name = "adw_tab_view_get_nth_page")
	tab_view_get_nth_page :: proc(self: ^TabView, position: c.int) -> ^TabPage ---
	// Gets the [class@TabPage] object representing @child.
	@(link_name = "adw_tab_view_get_page")
	tab_view_get_page :: proc(self: ^TabView, child: ^gtk.Widget) -> ^TabPage ---
	// Finds the position of @page in @self, starting from 0.
	@(link_name = "adw_tab_view_get_page_position")
	tab_view_get_page_position :: proc(self: ^TabView, page: ^TabPage) -> c.int ---
	// Returns a [iface@Gio.ListModel] that contains the pages of @self.
	//
	// This can be used to keep an up-to-date view.
	//
	// The model implements [iface@Gtk.SectionModel], with one section for pinned
	// pages and one for the rest of the pages.
	//
	// It also implements [iface@Gtk.SelectionModel] and can be used to track and
	// change the selected page.
	// return transfer: full, nullable: false
	@(link_name = "adw_tab_view_get_pages")
	tab_view_get_pages :: proc(self: ^TabView) -> ^gtk.SelectionModel ---
	// Gets the currently selected page in @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_tab_view_get_selected_page")
	tab_view_get_selected_page :: proc(self: ^TabView) -> ^TabPage ---
	// Gets the enabled shortcuts for @self.
	@(link_name = "adw_tab_view_get_shortcuts")
	tab_view_get_shortcuts :: proc(self: ^TabView) -> TabViewShortcuts ---
	// Inserts a non-pinned page at @position.
	//
	// It's an error to try to insert a page before a pinned page, in that case
	// [method@TabView.insert_pinned] should be used instead.
	@(link_name = "adw_tab_view_insert")
	tab_view_insert :: proc(self: ^TabView, child: ^gtk.Widget, position: c.int) -> ^TabPage ---
	// Inserts a pinned page at @position.
	//
	// It's an error to try to insert a pinned page after a non-pinned page, in
	// that case [method@TabView.insert] should be used instead.
	@(link_name = "adw_tab_view_insert_pinned")
	tab_view_insert_pinned :: proc(self: ^TabView, child: ^gtk.Widget, position: c.int) -> ^TabPage ---
	// Invalidates thumbnails for all pages in @self.
	//
	// This is a convenience method, equivalent to calling
	// [method@TabPage.invalidate_thumbnail] on each page.
	@(link_name = "adw_tab_view_invalidate_thumbnails")
	tab_view_invalidate_thumbnails :: proc(self: ^TabView) ---
	// Inserts @child as the first non-pinned page.
	@(link_name = "adw_tab_view_prepend")
	tab_view_prepend :: proc(self: ^TabView, child: ^gtk.Widget) -> ^TabPage ---
	// Inserts @child as the first pinned page.
	@(link_name = "adw_tab_view_prepend_pinned")
	tab_view_prepend_pinned :: proc(self: ^TabView, child: ^gtk.Widget) -> ^TabPage ---
	// Removes @shortcuts from @self.
	//
	// See [property@TabView:shortcuts] for details.
	@(link_name = "adw_tab_view_remove_shortcuts")
	tab_view_remove_shortcuts :: proc(self: ^TabView, shortcuts: TabViewShortcuts) ---
	// Reorders @page to before its previous page if possible.
	@(link_name = "adw_tab_view_reorder_backward")
	tab_view_reorder_backward :: proc(self: ^TabView, page: ^TabPage) -> b32 ---
	// Reorders @page to the first possible position.
	@(link_name = "adw_tab_view_reorder_first")
	tab_view_reorder_first :: proc(self: ^TabView, page: ^TabPage) -> b32 ---
	// Reorders @page to after its next page if possible.
	@(link_name = "adw_tab_view_reorder_forward")
	tab_view_reorder_forward :: proc(self: ^TabView, page: ^TabPage) -> b32 ---
	// Reorders @page to the last possible position.
	@(link_name = "adw_tab_view_reorder_last")
	tab_view_reorder_last :: proc(self: ^TabView, page: ^TabPage) -> b32 ---
	// Reorders @page to @position.
	//
	// It's a programmer error to try to reorder a pinned page after a non-pinned
	// one, or a non-pinned page before a pinned one.
	@(link_name = "adw_tab_view_reorder_page")
	tab_view_reorder_page :: proc(self: ^TabView, page: ^TabPage, position: c.int) -> b32 ---
	// Selects the page after the currently selected page.
	//
	// If the last page was already selected, this function does nothing.
	@(link_name = "adw_tab_view_select_next_page")
	tab_view_select_next_page :: proc(self: ^TabView) -> b32 ---
	// Selects the page before the currently selected page.
	//
	// If the first page was already selected, this function does nothing.
	@(link_name = "adw_tab_view_select_previous_page")
	tab_view_select_previous_page :: proc(self: ^TabView) -> b32 ---
	// Sets the default page icon for @self.
	//
	// If a page doesn't provide its own icon via [property@TabPage:icon], a default
	// icon may be used instead for contexts where having an icon is necessary.
	//
	// [class@TabBar] will use default icon for pinned tabs in case the page is not
	// loading, doesn't have an icon and an indicator. Default icon is never used
	// for tabs that aren't pinned.
	//
	// [class@TabOverview] will use default icon for pages with missing thumbnails.
	//
	// By default, the `adw-tab-icon-missing-symbolic` icon is used.
	@(link_name = "adw_tab_view_set_default_icon")
	tab_view_set_default_icon :: proc(self: ^TabView, default_icon: ^gio.Icon) ---
	// Sets the tab context menu model for @self.
	//
	// When a context menu is shown for a tab, it will be constructed from the
	// provided menu model. Use the [signal@TabView::setup-menu] signal to set up
	// the menu actions for the particular tab.
	@(link_name = "adw_tab_view_set_menu_model")
	tab_view_set_menu_model :: proc(self: ^TabView, menu_model: ^gio.MenuModel) ---
	// Pins or unpins @page.
	//
	// Pinned pages are guaranteed to be placed before all non-pinned pages; at any
	// given moment the first [property@TabView:n-pinned-pages] pages in @self are
	// guaranteed to be pinned.
	//
	// When a page is pinned or unpinned, it's automatically reordered: pinning a
	// page moves it after other pinned pages; unpinning a page moves it before
	// other non-pinned pages.
	//
	// Pinned pages can still be reordered between each other.
	//
	// [class@TabBar] will display pinned pages in a compact form, never showing the
	// title or close button, and only showing a single icon, selected in the
	// following order:
	//
	// 1. [property@TabPage:indicator-icon]
	// 2. A spinner if [property@TabPage:loading] is `TRUE`
	// 3. [property@TabPage:icon]
	// 4. [property@TabView:default-icon]
	//
	// [class@TabOverview] will not show a thumbnail for pinned pages, and replace
	// the close button with an unpin button. Unlike `AdwTabBar`, it will still
	// display the page's title, icon and indicator separately.
	//
	// Pinned pages cannot be closed by default, see [signal@TabView::close-page]
	// for how to override that behavior.
	//
	// Changes the value of the [property@TabPage:pinned] property.
	@(link_name = "adw_tab_view_set_page_pinned")
	tab_view_set_page_pinned :: proc(self: ^TabView, page: ^TabPage, pinned: b32) ---
	// Sets the currently selected page in @self.
	@(link_name = "adw_tab_view_set_selected_page")
	tab_view_set_selected_page :: proc(self: ^TabView, selected_page: ^TabPage) ---
	// Sets the enabled shortcuts for @self.
	//
	// See [flags@TabViewShortcuts] for the list of the available shortcuts. All of
	// the shortcuts are enabled by default.
	//
	// [method@TabView.add_shortcuts] and [method@TabView.remove_shortcuts] provide
	// a convenient way to manage individual shortcuts.
	@(link_name = "adw_tab_view_set_shortcuts")
	tab_view_set_shortcuts :: proc(self: ^TabView, shortcuts: TabViewShortcuts) ---
	// Transfers @page from @self to @other_view.
	//
	// The @page object will be reused.
	//
	// It's a programmer error to try to insert a pinned page after a non-pinned
	// one, or a non-pinned page before a pinned one.
	@(link_name = "adw_tab_view_transfer_page")
	tab_view_transfer_page :: proc(self: ^TabView, page: ^TabPage, other_view: ^TabView, position: c.int) ---
	@(link_name = "adw_timed_animation_get_type")
	timed_animation_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwTimedAnimation` on @widget to animate @target from @from
	// to @to.
	@(link_name = "adw_timed_animation_new")
	timed_animation_new :: proc(widget: ^gtk.Widget, from: c.double, to: c.double, duration: c.uint, target: ^AnimationTarget) -> ^TimedAnimation ---
	// Gets whether @self changes direction on every iteration.
	@(link_name = "adw_timed_animation_get_alternate")
	timed_animation_get_alternate :: proc(self: ^TimedAnimation) -> b32 ---
	// Gets the duration of @self.
	@(link_name = "adw_timed_animation_get_duration")
	timed_animation_get_duration :: proc(self: ^TimedAnimation) -> c.uint ---
	// Gets the easing function @self uses.
	@(link_name = "adw_timed_animation_get_easing")
	timed_animation_get_easing :: proc(self: ^TimedAnimation) -> Easing ---
	// Gets the number of times @self will play.
	@(link_name = "adw_timed_animation_get_repeat_count")
	timed_animation_get_repeat_count :: proc(self: ^TimedAnimation) -> c.uint ---
	// Gets whether @self plays backwards.
	@(link_name = "adw_timed_animation_get_reverse")
	timed_animation_get_reverse :: proc(self: ^TimedAnimation) -> b32 ---
	// Gets the value @self will animate from.
	@(link_name = "adw_timed_animation_get_value_from")
	timed_animation_get_value_from :: proc(self: ^TimedAnimation) -> c.double ---
	// Gets the value @self will animate to.
	@(link_name = "adw_timed_animation_get_value_to")
	timed_animation_get_value_to :: proc(self: ^TimedAnimation) -> c.double ---
	// Sets whether @self changes direction on every iteration.
	@(link_name = "adw_timed_animation_set_alternate")
	timed_animation_set_alternate :: proc(self: ^TimedAnimation, alternate: b32) ---
	// Sets the duration of @self.
	//
	// If the animation repeats more than once, sets the duration of one iteration.
	@(link_name = "adw_timed_animation_set_duration")
	timed_animation_set_duration :: proc(self: ^TimedAnimation, duration: c.uint) ---
	// Sets the easing function @self will use.
	//
	// See [enum@Easing] for the description of specific easing functions.
	@(link_name = "adw_timed_animation_set_easing")
	timed_animation_set_easing :: proc(self: ^TimedAnimation, easing: Easing) ---
	// Sets the number of times @self will play.
	//
	// If set to 0, @self will repeat endlessly.
	@(link_name = "adw_timed_animation_set_repeat_count")
	timed_animation_set_repeat_count :: proc(self: ^TimedAnimation, repeat_count: c.uint) ---
	// Sets whether @self plays backwards.
	@(link_name = "adw_timed_animation_set_reverse")
	timed_animation_set_reverse :: proc(self: ^TimedAnimation, reverse: b32) ---
	// Sets the value @self will animate from.
	//
	// The animation will start at this value and end at
	// [property@TimedAnimation:value-to].
	//
	// If [property@TimedAnimation:reverse] is `TRUE`, the animation will end at
	// this value instead.
	@(link_name = "adw_timed_animation_set_value_from")
	timed_animation_set_value_from :: proc(self: ^TimedAnimation, value: c.double) ---
	// Sets the value @self will animate to.
	//
	// The animation will start at [property@TimedAnimation:value-from] and end at
	// this value.
	//
	// If [property@TimedAnimation:reverse] is `TRUE`, the animation will start
	// at this value instead.
	@(link_name = "adw_timed_animation_set_value_to")
	timed_animation_set_value_to :: proc(self: ^TimedAnimation, value: c.double) ---
	@(link_name = "adw_toast_get_type")
	toast_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwToast`.
	//
	// The toast will use @title as its title.
	//
	// @title can be marked up with the Pango text markup language.
	// return transfer: full, nullable: false
	@(link_name = "adw_toast_new")
	toast_new :: proc(title: cstring) -> ^Toast ---
	// Dismisses @self.
	//
	// Does nothing if @self has already been dismissed, or hasn't been added to an
	// [class@ToastOverlay].
	@(link_name = "adw_toast_dismiss")
	toast_dismiss :: proc(self: ^Toast) ---
	// Gets the name of the associated action.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_get_action_name")
	toast_get_action_name :: proc(self: ^Toast) -> cstring ---
	// Gets the parameter for action invocations.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_get_action_target_value")
	toast_get_action_target_value :: proc(self: ^Toast) -> ^glib.Variant ---
	// Gets the label to show on the button.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_get_button_label")
	toast_get_button_label :: proc(self: ^Toast) -> cstring ---
	// Gets the custom title widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_get_custom_title")
	toast_get_custom_title :: proc(self: ^Toast) -> ^gtk.Widget ---
	// Gets priority for @self.
	@(link_name = "adw_toast_get_priority")
	toast_get_priority :: proc(self: ^Toast) -> ToastPriority ---
	// Gets timeout for @self.
	@(link_name = "adw_toast_get_timeout")
	toast_get_timeout :: proc(self: ^Toast) -> c.uint ---
	// Gets the title that will be displayed on the toast.
	//
	// If a custom title has been set with [method@Adw.Toast.set_custom_title]
	// the return value will be %NULL.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_get_title")
	toast_get_title :: proc(self: ^Toast) -> cstring ---
	// Gets whether to use Pango markup for the toast title.
	@(link_name = "adw_toast_get_use_markup")
	toast_get_use_markup :: proc(self: ^Toast) -> b32 ---
	// Sets the name of the associated action.
	//
	// It will be activated when clicking the button.
	//
	// See [property@Toast:action-target].
	@(link_name = "adw_toast_set_action_name")
	toast_set_action_name :: proc(self: ^Toast, action_name: cstring) ---
	// Sets the parameter for action invocations.
	//
	// If the @action_target variant has a floating reference this function
	// will sink it.
	@(link_name = "adw_toast_set_action_target_value")
	toast_set_action_target_value :: proc(self: ^Toast, action_target: ^glib.Variant) ---
	// Sets the label to show on the button.
	//
	// Underlines in the button text can be used to indicate a mnemonic.
	//
	// If set to `NULL`, the button won't be shown.
	//
	// See [property@Toast:action-name].
	@(link_name = "adw_toast_set_button_label")
	toast_set_button_label :: proc(self: ^Toast, button_label: cstring) ---
	// Sets the custom title widget of @self.
	//
	// It will be displayed instead of the title if set. In this case,
	// [property@Toast:title] is ignored.
	//
	// Setting a custom title will unset [property@Toast:title].
	@(link_name = "adw_toast_set_custom_title")
	toast_set_custom_title :: proc(self: ^Toast, widget: ^gtk.Widget) ---
	// Sets the action name and its parameter.
	//
	// @detailed_action_name is a string in the format accepted by
	// [func@Gio.Action.parse_detailed_name].
	@(link_name = "adw_toast_set_detailed_action_name")
	toast_set_detailed_action_name :: proc(self: ^Toast, detailed_action_name: cstring) ---
	// Sets priority for @self.
	//
	// Priority controls how the toast behaves when another toast is already
	// being displayed.
	//
	// If @priority is [enum@Adw.ToastPriority.normal], the toast will be queued.
	//
	// If @priority is [enum@Adw.ToastPriority.high], the toast will be displayed
	// immediately, pushing the previous toast into the queue instead.
	@(link_name = "adw_toast_set_priority")
	toast_set_priority :: proc(self: ^Toast, priority: ToastPriority) ---
	// Sets timeout for @self.
	//
	// If @timeout is 0, the toast is displayed indefinitely until manually
	// dismissed.
	//
	// Toasts cannot disappear while being hovered, pressed (on touchscreen), or
	// have keyboard focus inside them.
	@(link_name = "adw_toast_set_timeout")
	toast_set_timeout :: proc(self: ^Toast, timeout: c.uint) ---
	// Sets the title that will be displayed on the toast.
	//
	// The title can be marked up with the Pango text markup language.
	//
	// Setting a title will unset [property@Toast:custom-title].
	//
	// If [property@Toast:custom-title] is set, it will be used instead.
	@(link_name = "adw_toast_set_title")
	toast_set_title :: proc(self: ^Toast, title: cstring) ---
	// Whether to use Pango markup for the toast title.
	//
	// See also [func@Pango.parse_markup].
	@(link_name = "adw_toast_set_use_markup")
	toast_set_use_markup :: proc(self: ^Toast, use_markup: b32) ---
	@(link_name = "adw_toast_overlay_get_type")
	toast_overlay_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwToastOverlay`.
	@(link_name = "adw_toast_overlay_new")
	toast_overlay_new :: proc() -> ^ToastOverlay ---
	// Displays @toast.
	//
	// Only one toast can be shown at a time; if a toast is already being displayed,
	// either @toast or the original toast will be placed in a queue, depending on
	// the priority of @toast. See [property@Toast:priority].
	//
	// If called on a toast that's already displayed, its timeout will be reset.
	//
	// If called on a toast currently in the queue, the toast will be bumped
	// forward to be shown as soon as possible.
	@(link_name = "adw_toast_overlay_add_toast")
	toast_overlay_add_toast :: proc(self: ^ToastOverlay, toast: ^Toast) ---
	// Dismisses all displayed toasts.
	//
	// Use [method@Toast.dismiss] to dismiss a single toast.
	@(link_name = "adw_toast_overlay_dismiss_all")
	toast_overlay_dismiss_all :: proc(self: ^ToastOverlay) ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toast_overlay_get_child")
	toast_overlay_get_child :: proc(self: ^ToastOverlay) -> ^gtk.Widget ---
	// Sets the child widget of @self.
	@(link_name = "adw_toast_overlay_set_child")
	toast_overlay_set_child :: proc(self: ^ToastOverlay, child: ^gtk.Widget) ---
	@(link_name = "adw_toggle_get_type")
	toggle_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwToggle`.
	// return transfer: full, nullable: false
	@(link_name = "adw_toggle_new")
	toggle_new :: proc() -> ^Toggle ---
	// Gets the child widget of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_get_child")
	toggle_get_child :: proc(self: ^Toggle) -> ^gtk.Widget ---
	// Gets the description of @self.
	@(link_name = "adw_toggle_get_description")
	toggle_get_description :: proc(self: ^Toggle) -> cstring ---
	// Gets whether @self is enabled.
	@(link_name = "adw_toggle_get_enabled")
	toggle_get_enabled :: proc(self: ^Toggle) -> b32 ---
	// Gets the icon name of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_get_icon_name")
	toggle_get_icon_name :: proc(self: ^Toggle) -> cstring ---
	// Gets the index of @self within its toggle group.
	@(link_name = "adw_toggle_get_index")
	toggle_get_index :: proc(self: ^Toggle) -> c.uint ---
	// Gets the label of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_get_label")
	toggle_get_label :: proc(self: ^Toggle) -> cstring ---
	// Gets the name of @self.
	@(link_name = "adw_toggle_get_name")
	toggle_get_name :: proc(self: ^Toggle) -> cstring ---
	// Gets the tooltip of @self.
	@(link_name = "adw_toggle_get_tooltip")
	toggle_get_tooltip :: proc(self: ^Toggle) -> cstring ---
	// Gets whether @self uses underlines.
	@(link_name = "adw_toggle_get_use_underline")
	toggle_get_use_underline :: proc(self: ^Toggle) -> b32 ---
	// Sets the child of @self to @child.
	//
	// When the child is set, icon and label are not displayed.
	//
	// It's recommended to still set the label, as it can still be used by the
	// screen reader.
	@(link_name = "adw_toggle_set_child")
	toggle_set_child :: proc(self: ^Toggle, child: ^gtk.Widget) ---
	// Sets the description of @self to @description.
	//
	// The description will be read out when using screen reader. If not set,
	// [property@Toggle:tooltip] will be used instead.
	//
	// See [enum@Gtk.AccessibleProperty.description].
	@(link_name = "adw_toggle_set_description")
	toggle_set_description :: proc(self: ^Toggle, description: cstring) ---
	// Sets whether @self is enabled.
	@(link_name = "adw_toggle_set_enabled")
	toggle_set_enabled :: proc(self: ^Toggle, enabled: b32) ---
	// Sets the icon name of @self to @icon_name.
	//
	// The icon will be displayed alone or next to the label, unless
	// [property@Toggle:child] is set.
	@(link_name = "adw_toggle_set_icon_name")
	toggle_set_icon_name :: proc(self: ^Toggle, icon_name: cstring) ---
	// Sets the label of @self to @label.
	//
	// The label will be displayed alone or next to the icon, unless
	// [property@Toggle:child] is set, but will still be read out by the screen
	// reader.
	@(link_name = "adw_toggle_set_label")
	toggle_set_label :: proc(self: ^Toggle, label: cstring) ---
	// Sets the name of @self to @name.
	//
	// Allows accessing @self by its name instead of index.
	//
	// See [property@ToggleGroup:active-name].
	@(link_name = "adw_toggle_set_name")
	toggle_set_name :: proc(self: ^Toggle, name: cstring) ---
	// Sets the tooltip of @self to @tooltip.
	//
	// @tooltip can be marked up with the Pango text markup language.
	//
	// Tooltip text will also be used as accessible description. Use
	// [property@Toggle:description] to set it separately.
	@(link_name = "adw_toggle_set_tooltip")
	toggle_set_tooltip :: proc(self: ^Toggle, tooltip: cstring) ---
	// Sets whether an embedded underline in the label indicates a mnemonic.
	//
	// See [property@Toggle:label].
	@(link_name = "adw_toggle_set_use_underline")
	toggle_set_use_underline :: proc(self: ^Toggle, use_underline: b32) ---
	@(link_name = "adw_toggle_group_get_type")
	toggle_group_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwToggleGroup`.
	@(link_name = "adw_toggle_group_new")
	toggle_group_new :: proc() -> ^ToggleGroup ---
	// Adds a toggle to @self.
	@(link_name = "adw_toggle_group_add")
	toggle_group_add :: proc(self: ^ToggleGroup, toggle: ^Toggle) ---
	// Gets the index of the active toggle in @self.
	//
	// Returns [const@Gtk.INVALID_LIST_POSITION] if no toggle is active.
	@(link_name = "adw_toggle_group_get_active")
	toggle_group_get_active :: proc(self: ^ToggleGroup) -> c.uint ---
	// Gets the name of the active toggle in @self.
	//
	// Can be `NULL` if the currently active toggle doesn't have a name.
	//
	// See [property@Toggle:name].
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_group_get_active_name")
	toggle_group_get_active_name :: proc(self: ^ToggleGroup) -> cstring ---
	// Gets whether the toggles can be smaller than the natural size of their
	// contents.
	@(link_name = "adw_toggle_group_get_can_shrink")
	toggle_group_get_can_shrink :: proc(self: ^ToggleGroup) -> b32 ---
	// Gets whether all toggles take the same size.
	@(link_name = "adw_toggle_group_get_homogeneous")
	toggle_group_get_homogeneous :: proc(self: ^ToggleGroup) -> b32 ---
	// Gets the number of toggles within @self.
	@(link_name = "adw_toggle_group_get_n_toggles")
	toggle_group_get_n_toggles :: proc(self: ^ToggleGroup) -> c.uint ---
	// Gets the toggle with @index from @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_group_get_toggle")
	toggle_group_get_toggle :: proc(self: ^ToggleGroup, index: c.uint) -> ^Toggle ---
	// Gets the toggle with the name @name from @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toggle_group_get_toggle_by_name")
	toggle_group_get_toggle_by_name :: proc(self: ^ToggleGroup, name: cstring) -> ^Toggle ---
	// Returns a [iface@Gio.ListModel] that contains the toggles of the group.
	//
	// This can be used to keep an up-to-date view. The model also implements
	// [iface@Gtk.SelectionModel] and can be used to track and change the active
	// toggle.
	// return transfer: full, nullable: false
	@(link_name = "adw_toggle_group_get_toggles")
	toggle_group_get_toggles :: proc(self: ^ToggleGroup) -> ^gtk.SelectionModel ---
	// Removes @toggle from @self.
	@(link_name = "adw_toggle_group_remove")
	toggle_group_remove :: proc(self: ^ToggleGroup, toggle: ^Toggle) ---
	// Removes all toggles from @self.
	@(link_name = "adw_toggle_group_remove_all")
	toggle_group_remove_all :: proc(self: ^ToggleGroup) ---
	// Sets the active toggle for @self.
	//
	// If the index is larger than the number of toggles in @self, unsets the
	// current active toggle.
	@(link_name = "adw_toggle_group_set_active")
	toggle_group_set_active :: proc(self: ^ToggleGroup, active: c.uint) ---
	// Sets the active toggle for @self.
	//
	// The name can be set via [property@Toggle:name].
	//
	// If @name is `NULL`, unset the current active toggle instead.
	@(link_name = "adw_toggle_group_set_active_name")
	toggle_group_set_active_name :: proc(self: ^ToggleGroup, name: cstring) ---
	// Sets whether the toggles can be smaller than the natural size of their
	// contents.
	//
	// If @can_shrink is `TRUE`, the toggle labels will ellipsize.
	//
	// See [property@Gtk.Button:can-shrink].
	@(link_name = "adw_toggle_group_set_can_shrink")
	toggle_group_set_can_shrink :: proc(self: ^ToggleGroup, can_shrink: b32) ---
	// Sets whether all toggles take the same size.
	@(link_name = "adw_toggle_group_set_homogeneous")
	toggle_group_set_homogeneous :: proc(self: ^ToggleGroup, homogeneous: b32) ---
	@(link_name = "adw_toolbar_view_get_type")
	toolbar_view_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwToolbarView`.
	@(link_name = "adw_toolbar_view_new")
	toolbar_view_new :: proc() -> ^ToolbarView ---
	// Adds a bottom bar to @self.
	@(link_name = "adw_toolbar_view_add_bottom_bar")
	toolbar_view_add_bottom_bar :: proc(self: ^ToolbarView, widget: ^gtk.Widget) ---
	// Adds a top bar to @self.
	@(link_name = "adw_toolbar_view_add_top_bar")
	toolbar_view_add_top_bar :: proc(self: ^ToolbarView, widget: ^gtk.Widget) ---
	// Gets the current bottom bar height for @self.
	//
	// Bottom bar height does change depending on
	// [property@ToolbarView:reveal-bottom-bars], including during the transition.
	//
	// See [method@ToolbarView.get_top_bar_height].
	@(link_name = "adw_toolbar_view_get_bottom_bar_height")
	toolbar_view_get_bottom_bar_height :: proc(self: ^ToolbarView) -> c.int ---
	// Gets appearance of the bottom bars for @self.
	@(link_name = "adw_toolbar_view_get_bottom_bar_style")
	toolbar_view_get_bottom_bar_style :: proc(self: ^ToolbarView) -> ToolbarStyle ---
	// Gets the content widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_toolbar_view_get_content")
	toolbar_view_get_content :: proc(self: ^ToolbarView) -> ^gtk.Widget ---
	// Gets whether the content widget can extend behind bottom bars.
	@(link_name = "adw_toolbar_view_get_extend_content_to_bottom_edge")
	toolbar_view_get_extend_content_to_bottom_edge :: proc(self: ^ToolbarView) -> b32 ---
	// Gets whether the content widget can extend behind top bars.
	@(link_name = "adw_toolbar_view_get_extend_content_to_top_edge")
	toolbar_view_get_extend_content_to_top_edge :: proc(self: ^ToolbarView) -> b32 ---
	// Gets whether bottom bars are revealed for @self.
	@(link_name = "adw_toolbar_view_get_reveal_bottom_bars")
	toolbar_view_get_reveal_bottom_bars :: proc(self: ^ToolbarView) -> b32 ---
	// Gets whether top bars are revealed for @self.
	@(link_name = "adw_toolbar_view_get_reveal_top_bars")
	toolbar_view_get_reveal_top_bars :: proc(self: ^ToolbarView) -> b32 ---
	// Gets the current top bar height for @self.
	//
	// Top bar height does change depending on
	// [property@ToolbarView:reveal-top-bars], including during the transition.
	//
	// See [method@ToolbarView.get_bottom_bar_height].
	@(link_name = "adw_toolbar_view_get_top_bar_height")
	toolbar_view_get_top_bar_height :: proc(self: ^ToolbarView) -> c.int ---
	// Gets appearance of the top bars for @self.
	@(link_name = "adw_toolbar_view_get_top_bar_style")
	toolbar_view_get_top_bar_style :: proc(self: ^ToolbarView) -> ToolbarStyle ---
	// Removes a child from @self.
	@(link_name = "adw_toolbar_view_remove")
	toolbar_view_remove :: proc(self: ^ToolbarView, widget: ^gtk.Widget) ---
	// Sets appearance of the bottom bars for @self.
	//
	// If set to [enum@Adw.ToolbarStyle.flat], bottom bars are flat and scrolling
	// content has a subtle undershoot shadow when touching them, same as the
	// [`.undershoot-bottom`](style-classes.html#undershoot-indicators)
	// style class. This works well for simple content, e.g. [class@StatusPage] or
	// [class@PreferencesPage], where the background at the bottom of the page is
	// uniform. Additionally, windows with sidebars should always use this style.
	//
	// Undershoot shadow is only present if a bottom bar is actually present and
	// visible. It is also never present if
	// [property@ToolbarView:extend-content-to-bottom-edge] is set to `TRUE`.
	//
	// If set to [enum@Adw.ToolbarStyle.raised], bottom bars have an opaque
	// background and a persistent shadow, this is suitable for content such as
	// [utility panes](https://developer.gnome.org/hig/patterns/containers/utility-panes.html),
	// where some elements are directly adjacent to the bottom bars, or
	// [class@TabView], where each page can have a different background.
	//
	// [enum@Adw.ToolbarStyle.raised-border] is similar to
	// [enum@Adw.ToolbarStyle.raised], but the shadow is replaced with a more subtle
	// border. This can be useful for applications like image viewers.
	//
	// See also [method@ToolbarView.set_top_bar_style].
	@(link_name = "adw_toolbar_view_set_bottom_bar_style")
	toolbar_view_set_bottom_bar_style :: proc(self: ^ToolbarView, style: ToolbarStyle) ---
	// Sets the content widget for @self.
	@(link_name = "adw_toolbar_view_set_content")
	toolbar_view_set_content :: proc(self: ^ToolbarView, content: ^gtk.Widget) ---
	// Sets whether the content widget can extend behind bottom bars.
	//
	// This can be used in combination with [property@ToolbarView:reveal-bottom-bars]
	// to show and hide toolbars in fullscreen.
	//
	// See [method@ToolbarView.set_extend_content_to_top_edge].
	@(link_name = "adw_toolbar_view_set_extend_content_to_bottom_edge")
	toolbar_view_set_extend_content_to_bottom_edge :: proc(self: ^ToolbarView, extend: b32) ---
	// Sets whether the content widget can extend behind top bars.
	//
	// This can be used in combination with [property@ToolbarView:reveal-top-bars]
	// to show and hide toolbars in fullscreen.
	//
	// See [method@ToolbarView.set_extend_content_to_bottom_edge].
	@(link_name = "adw_toolbar_view_set_extend_content_to_top_edge")
	toolbar_view_set_extend_content_to_top_edge :: proc(self: ^ToolbarView, extend: b32) ---
	// Sets whether bottom bars are revealed for @self.
	//
	// The transition will be animated.
	//
	// This can be used in combination with
	// [property@ToolbarView:extend-content-to-bottom-edge] to show and hide
	// toolbars in fullscreen.
	//
	// See [method@ToolbarView.set_reveal_top_bars].
	@(link_name = "adw_toolbar_view_set_reveal_bottom_bars")
	toolbar_view_set_reveal_bottom_bars :: proc(self: ^ToolbarView, reveal: b32) ---
	// Sets whether top bars are revealed for @self.
	//
	// The transition will be animated.
	//
	// This can be used in combination with
	// [property@ToolbarView:extend-content-to-top-edge] to show and hide toolbars
	// in fullscreen.
	//
	// See [method@ToolbarView.set_reveal_bottom_bars].
	@(link_name = "adw_toolbar_view_set_reveal_top_bars")
	toolbar_view_set_reveal_top_bars :: proc(self: ^ToolbarView, reveal: b32) ---
	// Sets appearance of the top bars for @self.
	//
	// If set to [enum@Adw.ToolbarStyle.flat], top bars are flat and scrolling
	// content has a subtle undershoot shadow when touching them, same as the
	// [`.undershoot-top`](style-classes.html#undershoot-indicators)
	// style class. This works well for simple content, e.g. [class@StatusPage] or
	// [class@PreferencesPage], where the background at the top of the page is
	// uniform. Additionally, windows with sidebars should always use this style.
	//
	// Undershoot shadow is only present if a top bar is actually present and
	// visible. It is also never present if
	// [property@ToolbarView:extend-content-to-top-edge] is set to `TRUE`.
	//
	// If set to [enum@Adw.ToolbarStyle.raised], top bars have an opaque background
	// and a persistent shadow, this is suitable for content such as
	// [utility panes](https://developer.gnome.org/hig/patterns/containers/utility-panes.html),
	// where some elements are directly adjacent to the top bars, or
	// [class@TabView], where each page can have a different background.
	//
	// [enum@Adw.ToolbarStyle.raised-border] is similar to
	// [enum@Adw.ToolbarStyle.raised], but the shadow is replaced with a more subtle
	// border. This can be useful for applications like image viewers.
	//
	// See also [method@ToolbarView.set_bottom_bar_style].
	@(link_name = "adw_toolbar_view_set_top_bar_style")
	toolbar_view_set_top_bar_style :: proc(self: ^ToolbarView, style: ToolbarStyle) ---
	@(link_name = "adw_view_stack_get_type")
	view_stack_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwViewStack`.
	@(link_name = "adw_view_stack_new")
	view_stack_new :: proc() -> ^ViewStack ---
	// Adds a child to @self.
	@(link_name = "adw_view_stack_add")
	view_stack_add :: proc(self: ^ViewStack, child: ^gtk.Widget) -> ^ViewStackPage ---
	// Adds a child to @self.
	//
	// The child is identified by the @name.
	@(link_name = "adw_view_stack_add_named")
	view_stack_add_named :: proc(self: ^ViewStack, child: ^gtk.Widget, name: cstring) -> ^ViewStackPage ---
	// Adds a child to @self.
	//
	// The child is identified by the @name. The @title will be used by
	// [class@ViewSwitcher] to represent @child, so it should be short.
	@(link_name = "adw_view_stack_add_titled")
	view_stack_add_titled :: proc(self: ^ViewStack, child: ^gtk.Widget, name: cstring, title: cstring) -> ^ViewStackPage ---
	// Adds a child to @self.
	//
	// The child is identified by the @name. The @title and @icon_name will be used
	// by [class@ViewSwitcher] to represent @child.
	@(link_name = "adw_view_stack_add_titled_with_icon")
	view_stack_add_titled_with_icon :: proc(self: ^ViewStack, child: ^gtk.Widget, name: cstring, title: cstring, icon_name: cstring) -> ^ViewStackPage ---
	// Finds the child with @name in @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_get_child_by_name")
	view_stack_get_child_by_name :: proc(self: ^ViewStack, name: cstring) -> ^gtk.Widget ---
	// Gets whether @self uses a crossfade transition between pages.
	//
	// Use [property@ViewStack:transition-duration] to control the duration, and
	// [property@ViewStack:transition-running] to know when the transition is
	// running.
	@(link_name = "adw_view_stack_get_enable_transitions")
	view_stack_get_enable_transitions :: proc(self: ^ViewStack) -> b32 ---
	// Gets whether @self is horizontally homogeneous.
	@(link_name = "adw_view_stack_get_hhomogeneous")
	view_stack_get_hhomogeneous :: proc(self: ^ViewStack) -> b32 ---
	// Gets the [class@ViewStackPage] object for @child.
	@(link_name = "adw_view_stack_get_page")
	view_stack_get_page :: proc(self: ^ViewStack, child: ^gtk.Widget) -> ^ViewStackPage ---
	// Returns a [iface@Gio.ListModel] that contains the pages of the stack.
	//
	// This can be used to keep an up-to-date view.
	//
	// The model implements [iface@Gtk.SectionModel] and creates sections based on
	// [property@ViewStackPage:starts-section] values.
	//
	// The model also implements [iface@Gtk.SelectionModel] and can be used to track
	// and change the visible page.
	// return transfer: full, nullable: false
	@(link_name = "adw_view_stack_get_pages")
	view_stack_get_pages :: proc(self: ^ViewStack) -> ^gtk.SelectionModel ---
	// Gets the transition animation duration for @self.
	@(link_name = "adw_view_stack_get_transition_duration")
	view_stack_get_transition_duration :: proc(self: ^ViewStack) -> c.uint ---
	// Gets whether a transition is currently running for @self.
	//
	// If a transition is impossible, the property value will be set to `TRUE` and
	// then immediately to `FALSE`, so it's possible to rely on its notifications
	// to know that a transition has happened.
	@(link_name = "adw_view_stack_get_transition_running")
	view_stack_get_transition_running :: proc(self: ^ViewStack) -> b32 ---
	// Gets whether @self is vertically homogeneous.
	@(link_name = "adw_view_stack_get_vhomogeneous")
	view_stack_get_vhomogeneous :: proc(self: ^ViewStack) -> b32 ---
	// Gets the currently visible child of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_get_visible_child")
	view_stack_get_visible_child :: proc(self: ^ViewStack) -> ^gtk.Widget ---
	// Returns the name of the currently visible child of @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_get_visible_child_name")
	view_stack_get_visible_child_name :: proc(self: ^ViewStack) -> cstring ---
	// Removes a child widget from @self.
	@(link_name = "adw_view_stack_remove")
	view_stack_remove :: proc(self: ^ViewStack, child: ^gtk.Widget) ---
	// Sets whether @self uses a crossfade transition between pages.
	@(link_name = "adw_view_stack_set_enable_transitions")
	view_stack_set_enable_transitions :: proc(self: ^ViewStack, enable_transitions: b32) ---
	// Sets @self to be horizontally homogeneous or not.
	//
	// If the stack is horizontally homogeneous, it allocates the same width for
	// all children.
	//
	// If it's `FALSE`, the stack may change width when a different child becomes
	// visible.
	@(link_name = "adw_view_stack_set_hhomogeneous")
	view_stack_set_hhomogeneous :: proc(self: ^ViewStack, hhomogeneous: b32) ---
	// Sets the transition animation duration for @self.
	//
	// Only used when [property@ViewStack:enable-transitions] is set to `TRUE`.
	@(link_name = "adw_view_stack_set_transition_duration")
	view_stack_set_transition_duration :: proc(self: ^ViewStack, duration: c.uint) ---
	// Sets @self to be vertically homogeneous or not.
	//
	// If the stack is vertically homogeneous, it allocates the same height for
	// all children.
	//
	// If it's `FALSE`, the stack may change height when a different child becomes
	// visible.
	@(link_name = "adw_view_stack_set_vhomogeneous")
	view_stack_set_vhomogeneous :: proc(self: ^ViewStack, vhomogeneous: b32) ---
	// Makes @child the visible child of @self.
	@(link_name = "adw_view_stack_set_visible_child")
	view_stack_set_visible_child :: proc(self: ^ViewStack, child: ^gtk.Widget) ---
	// Makes the child with @name visible.
	//
	// See [property@ViewStack:visible-child].
	@(link_name = "adw_view_stack_set_visible_child_name")
	view_stack_set_visible_child_name :: proc(self: ^ViewStack, name: cstring) ---
	@(link_name = "adw_view_stack_page_get_type")
	view_stack_page_get_type :: proc() -> c.size_t ---
	// Gets the badge number for this page.
	@(link_name = "adw_view_stack_page_get_badge_number")
	view_stack_page_get_badge_number :: proc(self: ^ViewStackPage) -> c.uint ---
	// Gets the stack child to which @self belongs.
	@(link_name = "adw_view_stack_page_get_child")
	view_stack_page_get_child :: proc(self: ^ViewStackPage) -> ^gtk.Widget ---
	// Gets the icon name of the page.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_page_get_icon_name")
	view_stack_page_get_icon_name :: proc(self: ^ViewStackPage) -> cstring ---
	// Gets the name of the page.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_page_get_name")
	view_stack_page_get_name :: proc(self: ^ViewStackPage) -> cstring ---
	// Gets whether the page requires the user attention.
	@(link_name = "adw_view_stack_page_get_needs_attention")
	view_stack_page_get_needs_attention :: proc(self: ^ViewStackPage) -> b32 ---
	// Gets the section title for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_page_get_section_title")
	view_stack_page_get_section_title :: proc(self: ^ViewStackPage) -> cstring ---
	// Gets whether @self starts a section.
	@(link_name = "adw_view_stack_page_get_starts_section")
	view_stack_page_get_starts_section :: proc(self: ^ViewStackPage) -> b32 ---
	// Gets the page title.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_page_get_title")
	view_stack_page_get_title :: proc(self: ^ViewStackPage) -> cstring ---
	// Gets whether underlines in the page title indicate mnemonics.
	@(link_name = "adw_view_stack_page_get_use_underline")
	view_stack_page_get_use_underline :: proc(self: ^ViewStackPage) -> b32 ---
	// Gets whether @self is visible in its `AdwViewStack`.
	//
	// This is independent from the [property@Gtk.Widget:visible]
	// property of its widget.
	@(link_name = "adw_view_stack_page_get_visible")
	view_stack_page_get_visible :: proc(self: ^ViewStackPage) -> b32 ---
	// Sets the badge number for this page.
	//
	// [class@ViewSwitcher] can display it as a badge next to the page icon. It is
	// commonly used to display a number of unread items within the page.
	//
	// It can be used together with [property@ViewStack{age}:needs-attention].
	@(link_name = "adw_view_stack_page_set_badge_number")
	view_stack_page_set_badge_number :: proc(self: ^ViewStackPage, badge_number: c.uint) ---
	// Sets the icon name of the page.
	@(link_name = "adw_view_stack_page_set_icon_name")
	view_stack_page_set_icon_name :: proc(self: ^ViewStackPage, icon_name: cstring) ---
	// Sets the name of the page.
	@(link_name = "adw_view_stack_page_set_name")
	view_stack_page_set_name :: proc(self: ^ViewStackPage, name: cstring) ---
	// Sets whether the page requires the user attention.
	//
	// [class@ViewSwitcher] will display it as a dot next to the page icon.
	@(link_name = "adw_view_stack_page_set_needs_attention")
	view_stack_page_set_needs_attention :: proc(self: ^ViewStackPage, needs_attention: b32) ---
	// Sets the section title for @self.
	//
	// Does nothing unless [property@ViewStackPage:starts-section] is set.
	@(link_name = "adw_view_stack_page_set_section_title")
	view_stack_page_set_section_title :: proc(self: ^ViewStackPage, section_title: cstring) ---
	// Sets whether @self starts a section.
	//
	// If set to `TRUE`, [property@ViewStack:pages] will have a section starting
	// from this page.
	//
	// If [property@ViewStackPage:section-title] is set, it should be used as a
	// title for the section.
	@(link_name = "adw_view_stack_page_set_starts_section")
	view_stack_page_set_starts_section :: proc(self: ^ViewStackPage, starts_section: b32) ---
	// Sets the page title.
	@(link_name = "adw_view_stack_page_set_title")
	view_stack_page_set_title :: proc(self: ^ViewStackPage, title: cstring) ---
	// Sets whether underlines in the page title indicate mnemonics.
	@(link_name = "adw_view_stack_page_set_use_underline")
	view_stack_page_set_use_underline :: proc(self: ^ViewStackPage, use_underline: b32) ---
	// Sets whether @self is visible in its `AdwViewStack`.
	//
	// This is independent from the [property@Gtk.Widget:visible] property of
	// [property@ViewStackPage:child].
	@(link_name = "adw_view_stack_page_set_visible")
	view_stack_page_set_visible :: proc(self: ^ViewStackPage, visible: b32) ---
	@(link_name = "adw_view_stack_pages_get_type")
	view_stack_pages_get_type :: proc() -> c.size_t ---
	// Gets the [class@ViewStackPage] for the visible child of a view stack
	//
	// Gets the [class@ViewStackPage] for the visible child of the associated stack.
	//
	// Returns `NULL` if there's no selected page.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_stack_pages_get_selected_page")
	view_stack_pages_get_selected_page :: proc(self: ^ViewStackPages) -> ^ViewStackPage ---
	// Sets the visible child in the associated [class@ViewStack].
	//
	// See [property@ViewStack:visible-child].
	@(link_name = "adw_view_stack_pages_set_selected_page")
	view_stack_pages_set_selected_page :: proc(self: ^ViewStackPages, page: ^ViewStackPage) ---
	@(link_name = "adw_view_switcher_get_type")
	view_switcher_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwViewSwitcher`.
	@(link_name = "adw_view_switcher_new")
	view_switcher_new :: proc() -> ^ViewSwitcher ---
	// Gets the policy of @self.
	@(link_name = "adw_view_switcher_get_policy")
	view_switcher_get_policy :: proc(self: ^ViewSwitcher) -> ViewSwitcherPolicy ---
	// Gets the stack controlled by @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_get_stack")
	view_switcher_get_stack :: proc(self: ^ViewSwitcher) -> ^ViewStack ---
	// Sets the policy of @self.
	@(link_name = "adw_view_switcher_set_policy")
	view_switcher_set_policy :: proc(self: ^ViewSwitcher, policy: ViewSwitcherPolicy) ---
	// Sets the stack controlled by @self.
	@(link_name = "adw_view_switcher_set_stack")
	view_switcher_set_stack :: proc(self: ^ViewSwitcher, stack: ^ViewStack) ---
	@(link_name = "adw_view_switcher_bar_get_type")
	view_switcher_bar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwViewSwitcherBar`.
	@(link_name = "adw_view_switcher_bar_new")
	view_switcher_bar_new :: proc() -> ^ViewSwitcherBar ---
	// Gets whether @self should be revealed or hidden.
	@(link_name = "adw_view_switcher_bar_get_reveal")
	view_switcher_bar_get_reveal :: proc(self: ^ViewSwitcherBar) -> b32 ---
	// Gets the stack controlled by @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_bar_get_stack")
	view_switcher_bar_get_stack :: proc(self: ^ViewSwitcherBar) -> ^ViewStack ---
	// Sets whether @self should be revealed or hidden.
	@(link_name = "adw_view_switcher_bar_set_reveal")
	view_switcher_bar_set_reveal :: proc(self: ^ViewSwitcherBar, reveal: b32) ---
	// Sets the stack controlled by @self.
	@(link_name = "adw_view_switcher_bar_set_stack")
	view_switcher_bar_set_stack :: proc(self: ^ViewSwitcherBar, stack: ^ViewStack) ---
	@(link_name = "adw_view_switcher_sidebar_get_type")
	view_switcher_sidebar_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwViewSwitcherSidebar`.
	@(link_name = "adw_view_switcher_sidebar_new")
	view_switcher_sidebar_new :: proc() -> ^ViewSwitcherSidebar ---
	// Gets the item filter for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_sidebar_get_filter")
	view_switcher_sidebar_get_filter :: proc(self: ^ViewSwitcherSidebar) -> ^gtk.Filter ---
	// Gets @self's look and behavior.
	//
	// See [method@Sidebar.get_mode].
	@(link_name = "adw_view_switcher_sidebar_get_mode")
	view_switcher_sidebar_get_mode :: proc(self: ^ViewSwitcherSidebar) -> SidebarMode ---
	// Gets the placeholder widget for @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_sidebar_get_placeholder")
	view_switcher_sidebar_get_placeholder :: proc(self: ^ViewSwitcherSidebar) -> ^gtk.Widget ---
	// Gets the widget displayed before the sidebar items.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_sidebar_get_prefix")
	view_switcher_sidebar_get_prefix :: proc(self: ^ViewSwitcherSidebar) -> ^gtk.Widget ---
	// Gets the stack @self controls.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_sidebar_get_stack")
	view_switcher_sidebar_get_stack :: proc(self: ^ViewSwitcherSidebar) -> ^ViewStack ---
	// Gets the widget displayed after sidebar items.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_sidebar_get_suffix")
	view_switcher_sidebar_get_suffix :: proc(self: ^ViewSwitcherSidebar) -> ^gtk.Widget ---
	// Sets the item filter for @self.
	//
	// Can be used to implement search within the sidebar.
	//
	// Use [property@ViewSwitcherSidebar:placeholder] to provide an empty state.
	//
	// See [method@Sidebar.set_filter].
	@(link_name = "adw_view_switcher_sidebar_set_filter")
	view_switcher_sidebar_set_filter :: proc(self: ^ViewSwitcherSidebar, filter: ^gtk.Filter) ---
	// Sets @self's look and behavior.
	//
	// <picture>
	//   <source srcset="view-switcher-sidebar-modes-dark.png" media="(prefers-color-scheme: dark)">
	//   <img src="view-switcher-sidebar-modes.png" alt="view-switcher-sidebar-modes">
	// </picture>
	//
	// If set to [enum@Adw.SidebarMode.sidebar], behaves like a sidebar: with a
	// sidebar style and a persistent selection.
	//
	// If set to [enum@Adw.SidebarMode.page], behaves like a page of boxed lists.
	// In this mode, the selection is invisible and only tracked to determine the
	// initially selected item once switched back to sidebar mode.
	//
	// The page mode is intended to be used with [class@NavigationSplitView] when
	// collapsed, as the sidebar pane becomes a page there.
	//
	// When used with [class@OverlaySplitView], the sidebar should stay in sidebar
	// mode, as the sidebar pane is still a sidebar when collapsed.
	//
	// See [method@Sidebar.set_mode].
	@(link_name = "adw_view_switcher_sidebar_set_mode")
	view_switcher_sidebar_set_mode :: proc(self: ^ViewSwitcherSidebar, mode: SidebarMode) ---
	// Sets the placeholder widget for @self.
	//
	// This widget will be shown if @self has no items, or all of its items have
	// been filtered out by [property@ViewSwitcherSidebar:filter].
	//
	// See [method@Sidebar.set_placeholder].
	@(link_name = "adw_view_switcher_sidebar_set_placeholder")
	view_switcher_sidebar_set_placeholder :: proc(self: ^ViewSwitcherSidebar, placeholder: ^gtk.Widget) ---
	// Sets the widget to be displayed before the sidebar items.
	//
	// See [method@Sidebar.set_prefix].
	@(link_name = "adw_view_switcher_sidebar_set_prefix")
	view_switcher_sidebar_set_prefix :: proc(self: ^ViewSwitcherSidebar, prefix: ^gtk.Widget) ---
	// Sets the stack to control.
	@(link_name = "adw_view_switcher_sidebar_set_stack")
	view_switcher_sidebar_set_stack :: proc(self: ^ViewSwitcherSidebar, stack: ^ViewStack) ---
	// Sets the widget to be displayed after the sidebar items.
	//
	// The suffix will be displayed immediately after the items. To display it at
	// the bottom of the sidebar instead, set [property@Gtk.Widget:vexpand] to
	// `TRUE` and [property@Gtk.Widget:valign] to [enum@Gtk.Align.END].
	//
	// See [method@Sidebar.set_suffix].
	@(link_name = "adw_view_switcher_sidebar_set_suffix")
	view_switcher_sidebar_set_suffix :: proc(self: ^ViewSwitcherSidebar, suffix: ^gtk.Widget) ---
	@(link_name = "adw_view_switcher_title_get_type")
	view_switcher_title_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwViewSwitcherTitle`.
	@(link_name = "adw_view_switcher_title_new")
	view_switcher_title_new :: proc() -> ^ViewSwitcherTitle ---
	// Gets the stack controlled by @self.
	// return transfer: none, nullable: true
	@(link_name = "adw_view_switcher_title_get_stack")
	view_switcher_title_get_stack :: proc(self: ^ViewSwitcherTitle) -> ^ViewStack ---
	// Gets the subtitle of @self.
	@(link_name = "adw_view_switcher_title_get_subtitle")
	view_switcher_title_get_subtitle :: proc(self: ^ViewSwitcherTitle) -> cstring ---
	// Gets the title of @self.
	@(link_name = "adw_view_switcher_title_get_title")
	view_switcher_title_get_title :: proc(self: ^ViewSwitcherTitle) -> cstring ---
	// Gets whether the title of @self is currently visible.
	//
	// If the title is visible, it means the view switcher is hidden an it may be
	// wanted to show an alternative switcher, e.g. a [class@ViewSwitcherBar].
	@(link_name = "adw_view_switcher_title_get_title_visible")
	view_switcher_title_get_title_visible :: proc(self: ^ViewSwitcherTitle) -> b32 ---
	// Gets whether @self's view switcher is enabled.
	@(link_name = "adw_view_switcher_title_get_view_switcher_enabled")
	view_switcher_title_get_view_switcher_enabled :: proc(self: ^ViewSwitcherTitle) -> b32 ---
	// Sets the stack controlled by @self.
	@(link_name = "adw_view_switcher_title_set_stack")
	view_switcher_title_set_stack :: proc(self: ^ViewSwitcherTitle, stack: ^ViewStack) ---
	// Sets the subtitle of @self.
	//
	// The subtitle should give the user additional details.
	@(link_name = "adw_view_switcher_title_set_subtitle")
	view_switcher_title_set_subtitle :: proc(self: ^ViewSwitcherTitle, subtitle: cstring) ---
	// Sets the title of @self.
	//
	// The title typically identifies the current view or content item, and
	// generally does not use the application name.
	@(link_name = "adw_view_switcher_title_set_title")
	view_switcher_title_set_title :: proc(self: ^ViewSwitcherTitle, title: cstring) ---
	// Sets whether @self's view switcher is enabled.
	//
	// If it is disabled, the title will be displayed instead. This allows to
	// programmatically hide the view switcher even if it fits in the available
	// space.
	//
	// This can be used e.g. to ensure the view switcher is hidden below a certain
	// window width, or any other constraint you find suitable.
	@(link_name = "adw_view_switcher_title_set_view_switcher_enabled")
	view_switcher_title_set_view_switcher_enabled :: proc(self: ^ViewSwitcherTitle, enabled: b32) ---
	@(link_name = "adw_window_get_type")
	window_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwWindow`.
	@(link_name = "adw_window_new")
	window_new :: proc() -> ^Window ---
	// Adds @breakpoint to @self.
	@(link_name = "adw_window_add_breakpoint")
	window_add_breakpoint :: proc(self: ^Window, breakpoint: ^Breakpoint) ---
	// Gets whether adaptive preview for @self is currently open.
	@(link_name = "adw_window_get_adaptive_preview")
	window_get_adaptive_preview :: proc(self: ^Window) -> b32 ---
	// Gets the content widget of @self.
	//
	// This method should always be used instead of [method@Gtk.Window.get_child].
	// return transfer: none, nullable: true
	@(link_name = "adw_window_get_content")
	window_get_content :: proc(self: ^Window) -> ^gtk.Widget ---
	// Gets the current breakpoint.
	// return transfer: none, nullable: true
	@(link_name = "adw_window_get_current_breakpoint")
	window_get_current_breakpoint :: proc(self: ^Window) -> ^Breakpoint ---
	// Returns a [iface@Gio.ListModel] that contains the open dialogs of @self.
	//
	// This can be used to keep an up-to-date view.
	// return transfer: full, nullable: false
	@(link_name = "adw_window_get_dialogs")
	window_get_dialogs :: proc(self: ^Window) -> ^gio.ListModel ---
	// Returns the currently visible dialog in @self, if there's one.
	// return transfer: none, nullable: true
	@(link_name = "adw_window_get_visible_dialog")
	window_get_visible_dialog :: proc(self: ^Window) -> ^Dialog ---
	// Sets whether adaptive preview for @self is currently open.
	//
	// Adaptive preview is a debugging tool used for testing the window
	// contents at specific screen sizes, simulating mobile environment.
	//
	// Adaptive preview can always be accessed from inspector. This function
	// allows applications to open it manually.
	//
	// Most applications should not use this function.
	@(link_name = "adw_window_set_adaptive_preview")
	window_set_adaptive_preview :: proc(self: ^Window, adaptive_preview: b32) ---
	// Sets the content widget of @self.
	//
	// This method should always be used instead of [method@Gtk.Window.set_child].
	@(link_name = "adw_window_set_content")
	window_set_content :: proc(self: ^Window, content: ^gtk.Widget) ---
	@(link_name = "adw_window_title_get_type")
	window_title_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwWindowTitle`.
	@(link_name = "adw_window_title_new")
	window_title_new :: proc(title: cstring, subtitle: cstring) -> ^WindowTitle ---
	// Gets the subtitle of @self.
	@(link_name = "adw_window_title_get_subtitle")
	window_title_get_subtitle :: proc(self: ^WindowTitle) -> cstring ---
	// Gets the title of @self.
	@(link_name = "adw_window_title_get_title")
	window_title_get_title :: proc(self: ^WindowTitle) -> cstring ---
	// Sets the subtitle of @self.
	//
	// The subtitle should give the user additional details.
	@(link_name = "adw_window_title_set_subtitle")
	window_title_set_subtitle :: proc(self: ^WindowTitle, subtitle: cstring) ---
	// Sets the title of @self.
	//
	// The title typically identifies the current view or content item, and
	// generally does not use the application name.
	@(link_name = "adw_window_title_set_title")
	window_title_set_title :: proc(self: ^WindowTitle, title: cstring) ---
	@(link_name = "adw_wrap_box_get_type")
	wrap_box_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwWrapBox`.
	@(link_name = "adw_wrap_box_new")
	wrap_box_new :: proc() -> ^WrapBox ---
	// Adds @child as the last child to @self.
	@(link_name = "adw_wrap_box_append")
	wrap_box_append :: proc(self: ^WrapBox, child: ^gtk.Widget) ---
	// Gets the alignment of the children within each line.
	@(link_name = "adw_wrap_box_get_align")
	wrap_box_get_align :: proc(self: ^WrapBox) -> c.float ---
	// Gets spacing between widgets on the same line.
	@(link_name = "adw_wrap_box_get_child_spacing")
	wrap_box_get_child_spacing :: proc(self: ^WrapBox) -> c.int ---
	// Gets the length unit for child spacing.
	@(link_name = "adw_wrap_box_get_child_spacing_unit")
	wrap_box_get_child_spacing_unit :: proc(self: ^WrapBox) -> LengthUnit ---
	// Gets whether and how each complete line is stretched to fill the entire widget.
	@(link_name = "adw_wrap_box_get_justify")
	wrap_box_get_justify :: proc(self: ^WrapBox) -> JustifyMode ---
	// Gets whether the last line should be stretched to fill the entire widget.
	@(link_name = "adw_wrap_box_get_justify_last_line")
	wrap_box_get_justify_last_line :: proc(self: ^WrapBox) -> b32 ---
	// Gets whether all lines should take the same amount of space.
	@(link_name = "adw_wrap_box_get_line_homogeneous")
	wrap_box_get_line_homogeneous :: proc(self: ^WrapBox) -> b32 ---
	// Gets the spacing between lines.
	//
	// See [property@WrapBox:line-spacing-unit].
	@(link_name = "adw_wrap_box_get_line_spacing")
	wrap_box_get_line_spacing :: proc(self: ^WrapBox) -> c.int ---
	// Gets the length unit for line spacing.
	@(link_name = "adw_wrap_box_get_line_spacing_unit")
	wrap_box_get_line_spacing_unit :: proc(self: ^WrapBox) -> LengthUnit ---
	// Gets the natural size for each line.
	@(link_name = "adw_wrap_box_get_natural_line_length")
	wrap_box_get_natural_line_length :: proc(self: ^WrapBox) -> c.int ---
	// Gets the length unit for line spacing.
	@(link_name = "adw_wrap_box_get_natural_line_length_unit")
	wrap_box_get_natural_line_length_unit :: proc(self: ^WrapBox) -> LengthUnit ---
	// Gets the direction children are packed in each line.
	@(link_name = "adw_wrap_box_get_pack_direction")
	wrap_box_get_pack_direction :: proc(self: ^WrapBox) -> PackDirection ---
	// Gets the policy for line wrapping.
	@(link_name = "adw_wrap_box_get_wrap_policy")
	wrap_box_get_wrap_policy :: proc(self: ^WrapBox) -> WrapPolicy ---
	// Gets whether wrap direction is reversed.
	@(link_name = "adw_wrap_box_get_wrap_reverse")
	wrap_box_get_wrap_reverse :: proc(self: ^WrapBox) -> b32 ---
	// Inserts @child in the position after @sibling in the list of @self children.
	//
	// If @sibling is `NULL`, inserts @child at the first position.
	@(link_name = "adw_wrap_box_insert_child_after")
	wrap_box_insert_child_after :: proc(self: ^WrapBox, child: ^gtk.Widget, sibling: ^gtk.Widget) ---
	// Adds @child as the first child to @self.
	@(link_name = "adw_wrap_box_prepend")
	wrap_box_prepend :: proc(self: ^WrapBox, child: ^gtk.Widget) ---
	// Removes a child widget from @self.
	//
	// The child must have been added before with [method@Adw.WrapBox.append],
	// [method@Adw.WrapBox.prepend], or [method@Adw.WrapBox.insert_child_after].
	@(link_name = "adw_wrap_box_remove")
	wrap_box_remove :: proc(self: ^WrapBox, child: ^gtk.Widget) ---
	// Removes all children from @self.
	@(link_name = "adw_wrap_box_remove_all")
	wrap_box_remove_all :: proc(self: ^WrapBox) ---
	// Moves @child to the position after @sibling in the list of @self children.
	//
	// If @sibling is `NULL`, moves @child to the first position.
	@(link_name = "adw_wrap_box_reorder_child_after")
	wrap_box_reorder_child_after :: proc(self: ^WrapBox, child: ^gtk.Widget, sibling: ^gtk.Widget) ---
	// Sets the alignment of the children within each line.
	//
	// 0 means the children are placed at the start of the line, 1 means they are
	// placed at the end of the line. 0.5 means they are placed in the middle of the
	// line.
	//
	// Alignment is only used when [property@WrapBox:justify] is set to
	// [enum@Adw.JustifyMode.none], or on the last line when the
	// [property@WrapBox:justify-last-line] is `FALSE`.
	@(link_name = "adw_wrap_box_set_align")
	wrap_box_set_align :: proc(self: ^WrapBox, align: c.float) ---
	// Sets the spacing between widgets on the same line.
	//
	// See [property@WrapBox:child-spacing-unit].
	@(link_name = "adw_wrap_box_set_child_spacing")
	wrap_box_set_child_spacing :: proc(self: ^WrapBox, child_spacing: c.int) ---
	// Sets the length unit for child spacing.
	//
	// Allows the spacing to vary depending on the text scale factor.
	//
	// See [property@WrapBox:child-spacing].
	@(link_name = "adw_wrap_box_set_child_spacing_unit")
	wrap_box_set_child_spacing_unit :: proc(self: ^WrapBox, unit: LengthUnit) ---
	// Determines whether and how each complete line should be stretched to fill
	// the entire widget.
	//
	// If set to [enum@Adw.JustifyMode.fill], each widget in the line will be
	// stretched, keeping consistent spacing, so that the line fills the entire
	// widget.
	//
	// If set to [enum@Adw.JustifyMode.spread], the spacing between widgets will be
	// increased, keeping widget sizes intact. The first and last widget will be
	// aligned with the beginning and end of the line. If the line only contains a
	// single widget, it will be stretched regardless.
	//
	// If set to [enum@Adw.JustifyMode.none], the line will not be stretched and the
	// children will be placed together within the line, according to
	// [property@WrapBox:align].
	//
	// By default this doesn't affect the last line, as it will be incomplete. Use
	// [property@WrapBox:justify-last-line] to justify it as well.
	@(link_name = "adw_wrap_box_set_justify")
	wrap_box_set_justify :: proc(self: ^WrapBox, justify: JustifyMode) ---
	// Sets whether the last line should be stretched to fill the entire widget.
	//
	// See [property@WrapBox:justify].
	@(link_name = "adw_wrap_box_set_justify_last_line")
	wrap_box_set_justify_last_line :: proc(self: ^WrapBox, justify_last_line: b32) ---
	// Sets whether all lines should take the same amount of space.
	@(link_name = "adw_wrap_box_set_line_homogeneous")
	wrap_box_set_line_homogeneous :: proc(self: ^WrapBox, homogeneous: b32) ---
	// Sets the spacing between lines.
	@(link_name = "adw_wrap_box_set_line_spacing")
	wrap_box_set_line_spacing :: proc(self: ^WrapBox, line_spacing: c.int) ---
	// Sets the length unit for line spacing.
	//
	// Allows the spacing to vary depending on the text scale factor.
	//
	// See [property@WrapBox:line-spacing].
	@(link_name = "adw_wrap_box_set_line_spacing_unit")
	wrap_box_set_line_spacing_unit :: proc(self: ^WrapBox, unit: LengthUnit) ---
	// Sets the natural size for each line.
	//
	// It should be used to limit the line lengths, for example when used in
	// popovers.
	//
	// See [property@WrapBox:natural-line-length-unit].
	@(link_name = "adw_wrap_box_set_natural_line_length")
	wrap_box_set_natural_line_length :: proc(self: ^WrapBox, natural_line_length: c.int) ---
	// Sets the length unit for natural line length.
	//
	// Allows the length to vary depending on the text scale factor.
	//
	// See [property@WrapBox:natural-line-length].
	@(link_name = "adw_wrap_box_set_natural_line_length_unit")
	wrap_box_set_natural_line_length_unit :: proc(self: ^WrapBox, unit: LengthUnit) ---
	// Sets the direction children are packed in each line.
	@(link_name = "adw_wrap_box_set_pack_direction")
	wrap_box_set_pack_direction :: proc(self: ^WrapBox, pack_direction: PackDirection) ---
	// Sets the policy for line wrapping.
	//
	// If set to [enum@Adw.WrapPolicy.natural], the box will wrap to the next line
	// as soon as the previous line cannot fit any more children without shrinking
	// them past their natural size.
	//
	// If set to [enum@Adw.WrapPolicy.minimum], the box will try to fit as many
	// children into each line as possible, shrinking them down to their minimum\
	// size before wrapping to the next line.
	@(link_name = "adw_wrap_box_set_wrap_policy")
	wrap_box_set_wrap_policy :: proc(self: ^WrapBox, wrap_policy: WrapPolicy) ---
	// Sets whether wrap direction should be reversed.
	//
	// By default, lines wrap downwards in a horizontal box, and towards the end
	// in a vertical box. If set to `TRUE`, they wrap upwards or towards the start
	// respectively.
	@(link_name = "adw_wrap_box_set_wrap_reverse")
	wrap_box_set_wrap_reverse :: proc(self: ^WrapBox, wrap_reverse: b32) ---
	@(link_name = "adw_wrap_layout_get_type")
	wrap_layout_get_type :: proc() -> c.size_t ---
	// Creates a new `AdwWrapLayout`.
	// return transfer: full, nullable: false
	@(link_name = "adw_wrap_layout_new")
	wrap_layout_new :: proc() -> ^WrapLayout ---
	// Gets the alignment of the children within each line.
	@(link_name = "adw_wrap_layout_get_align")
	wrap_layout_get_align :: proc(self: ^WrapLayout) -> c.float ---
	// Gets spacing between widgets on the same line.
	@(link_name = "adw_wrap_layout_get_child_spacing")
	wrap_layout_get_child_spacing :: proc(self: ^WrapLayout) -> c.int ---
	// Gets the length unit for child spacing.
	@(link_name = "adw_wrap_layout_get_child_spacing_unit")
	wrap_layout_get_child_spacing_unit :: proc(self: ^WrapLayout) -> LengthUnit ---
	// Gets whether and how each complete line is stretched to fill the entire widget.
	@(link_name = "adw_wrap_layout_get_justify")
	wrap_layout_get_justify :: proc(self: ^WrapLayout) -> JustifyMode ---
	// Gets whether the last line should be stretched to fill the entire widget.
	@(link_name = "adw_wrap_layout_get_justify_last_line")
	wrap_layout_get_justify_last_line :: proc(self: ^WrapLayout) -> b32 ---
	// Gets whether all lines should take the same amount of space.
	@(link_name = "adw_wrap_layout_get_line_homogeneous")
	wrap_layout_get_line_homogeneous :: proc(self: ^WrapLayout) -> b32 ---
	// Gets the spacing between lines.
	@(link_name = "adw_wrap_layout_get_line_spacing")
	wrap_layout_get_line_spacing :: proc(self: ^WrapLayout) -> c.int ---
	// Gets the length unit for line spacing.
	@(link_name = "adw_wrap_layout_get_line_spacing_unit")
	wrap_layout_get_line_spacing_unit :: proc(self: ^WrapLayout) -> LengthUnit ---
	// Gets the natural size for each line.
	@(link_name = "adw_wrap_layout_get_natural_line_length")
	wrap_layout_get_natural_line_length :: proc(self: ^WrapLayout) -> c.int ---
	// Gets the length unit for line spacing.
	@(link_name = "adw_wrap_layout_get_natural_line_length_unit")
	wrap_layout_get_natural_line_length_unit :: proc(self: ^WrapLayout) -> LengthUnit ---
	// Gets the direction children are packed in each line.
	@(link_name = "adw_wrap_layout_get_pack_direction")
	wrap_layout_get_pack_direction :: proc(self: ^WrapLayout) -> PackDirection ---
	// Gets the policy for line wrapping.
	@(link_name = "adw_wrap_layout_get_wrap_policy")
	wrap_layout_get_wrap_policy :: proc(self: ^WrapLayout) -> WrapPolicy ---
	// Gets whether wrap direction is reversed.
	@(link_name = "adw_wrap_layout_get_wrap_reverse")
	wrap_layout_get_wrap_reverse :: proc(self: ^WrapLayout) -> b32 ---
	// Sets the alignment of the children within each line.
	//
	// 0 means the children are placed at the start of the line, 1 means they are
	// placed at the end of the line. 0.5 means they are placed in the middle of the
	// line.
	//
	// Alignment is only used when [property@WrapLayout:justify] is set to
	// [enum@Adw.JustifyMode.none], or on the last line when the
	// [property@WrapLayout:justify-last-line] is `FALSE`.
	@(link_name = "adw_wrap_layout_set_align")
	wrap_layout_set_align :: proc(self: ^WrapLayout, align: c.float) ---
	// Sets the spacing between widgets on the same line.
	//
	// See [property@WrapLayout:child-spacing-unit].
	@(link_name = "adw_wrap_layout_set_child_spacing")
	wrap_layout_set_child_spacing :: proc(self: ^WrapLayout, child_spacing: c.int) ---
	// Sets the length unit for child spacing.
	//
	// Allows the spacing to vary depending on the text scale factor.
	//
	// See [property@WrapLayout:child-spacing].
	@(link_name = "adw_wrap_layout_set_child_spacing_unit")
	wrap_layout_set_child_spacing_unit :: proc(self: ^WrapLayout, unit: LengthUnit) ---
	// Sets whether and how each complete line should be stretched to fill the
	// entire widget.
	//
	// If set to [enum@Adw.JustifyMode.fill], each widget in the line will be
	// stretched, keeping consistent spacing, so that the line fills the entire
	// widget.
	//
	// If set to [enum@Adw.JustifyMode.spread], the spacing between widgets will be
	// increased, keeping widget sizes intact. The first and last widget will be
	// aligned with the beginning and end of the line. If the line only contains a
	// single widget, it will be stretched regardless.
	//
	// If set to [enum@Adw.JustifyMode.none], the line will not be stretched and the
	// children will be placed together within the line, according to
	// [property@WrapLayout:align].
	//
	// By default this doesn't affect the last line, as it will be incomplete. Use
	// [property@WrapLayout:justify-last-line] to justify it as well.
	@(link_name = "adw_wrap_layout_set_justify")
	wrap_layout_set_justify :: proc(self: ^WrapLayout, justify: JustifyMode) ---
	// Sets whether the last line should be stretched to fill the entire widget.
	//
	// See [property@WrapLayout:justify].
	@(link_name = "adw_wrap_layout_set_justify_last_line")
	wrap_layout_set_justify_last_line :: proc(self: ^WrapLayout, justify_last_line: b32) ---
	// Sets whether all lines should take the same amount of space.
	@(link_name = "adw_wrap_layout_set_line_homogeneous")
	wrap_layout_set_line_homogeneous :: proc(self: ^WrapLayout, homogeneous: b32) ---
	// Sets the spacing between lines.
	//
	// See [property@WrapLayout:line-spacing-unit].
	@(link_name = "adw_wrap_layout_set_line_spacing")
	wrap_layout_set_line_spacing :: proc(self: ^WrapLayout, line_spacing: c.int) ---
	// Sets the length unit for line spacing.
	//
	// Allows the spacing to vary depending on the text scale factor.
	//
	// See [property@WrapLayout:line-spacing].
	@(link_name = "adw_wrap_layout_set_line_spacing_unit")
	wrap_layout_set_line_spacing_unit :: proc(self: ^WrapLayout, unit: LengthUnit) ---
	// Sets the natural size for each line.
	//
	// It should be used to limit the line lengths, for example when used in
	// popovers.
	//
	// See [property@WrapLayout:natural-line-length-unit].
	@(link_name = "adw_wrap_layout_set_natural_line_length")
	wrap_layout_set_natural_line_length :: proc(self: ^WrapLayout, natural_line_length: c.int) ---
	// Sets the length unit for natural line length.
	//
	// Allows the length to vary depending on the text scale factor.
	//
	// See [property@WrapLayout:natural-line-length].
	@(link_name = "adw_wrap_layout_set_natural_line_length_unit")
	wrap_layout_set_natural_line_length_unit :: proc(self: ^WrapLayout, unit: LengthUnit) ---
	// Sets the direction children are packed in each line.
	@(link_name = "adw_wrap_layout_set_pack_direction")
	wrap_layout_set_pack_direction :: proc(self: ^WrapLayout, pack_direction: PackDirection) ---
	// Sets the policy for line wrapping.
	//
	// If set to [enum@Adw.WrapPolicy.natural], the box will wrap to the next line
	// as soon as the previous line cannot fit any more children without shrinking
	// them past their natural size.
	//
	// If set to [enum@Adw.WrapPolicy.minimum], the box will try to fit as many
	// children into each line as possible, shrinking them down to their minimum
	// size before wrapping to the next line.
	@(link_name = "adw_wrap_layout_set_wrap_policy")
	wrap_layout_set_wrap_policy :: proc(self: ^WrapLayout, wrap_policy: WrapPolicy) ---
	// Sets whether wrap direction should be reversed.
	//
	// By default, lines wrap downwards in a horizontal box, and towards the end
	// in a vertical box. If set to `TRUE`, they wrap upwards or towards the start
	// respectively.
	@(link_name = "adw_wrap_layout_set_wrap_reverse")
	wrap_layout_set_wrap_reverse :: proc(self: ^WrapLayout, wrap_reverse: b32) ---
	@(link_name = "adw_swipeable_get_type")
	swipeable_get_type :: proc() -> c.size_t ---
	// Gets the progress @self will snap back to after the gesture is canceled.
	@(link_name = "adw_swipeable_get_cancel_progress")
	swipeable_get_cancel_progress :: proc(self: ^Swipeable) -> c.double ---
	// Gets the swipe distance of @self.
	//
	// This corresponds to how many pixels 1 unit represents.
	@(link_name = "adw_swipeable_get_distance")
	swipeable_get_distance :: proc(self: ^Swipeable) -> c.double ---
	// Gets the current progress of @self.
	@(link_name = "adw_swipeable_get_progress")
	swipeable_get_progress :: proc(self: ^Swipeable) -> c.double ---
	// Gets the snap points of @self.
	//
	// Each snap point represents a progress value that is considered acceptable to
	// end the swipe on.
	// return transfer: full, nullable: false
	@(link_name = "adw_swipeable_get_snap_points")
	swipeable_get_snap_points_c :: proc(self: ^Swipeable, n_snap_points: ^c.int) -> [^]c.double ---
	// Gets the area @self can start a swipe from for the given direction and
	// gesture type.
	//
	// This can be used to restrict swipes to only be possible from a certain area,
	// for example, to only allow edge swipes, or to have a draggable element and
	// ignore swipes elsewhere.
	//
	// If not implemented, the default implementation returns the allocation of
	// @self, allowing swipes from anywhere.
	@(link_name = "adw_swipeable_get_swipe_area")
	swipeable_get_swipe_area_c :: proc(self: ^Swipeable, navigation_direction: NavigationDirection, is_drag: b32, rect: ^gdk.Rectangle) ---
}

accent_color_to_rgba_vals :: proc(self: AccentColor) -> gdk.RGBA {
	out_rgba: gdk.RGBA
	accent_color_to_rgba_c(self, &out_rgba)
	return out_rgba
}
accent_color_to_rgba :: proc {
	accent_color_to_rgba_c,
	accent_color_to_rgba_vals,
}
accent_color_to_standalone_rgba_vals :: proc(self: AccentColor, dark: b32) -> gdk.RGBA {
	out_rgba: gdk.RGBA
	accent_color_to_standalone_rgba_c(self, dark, &out_rgba)
	return out_rgba
}
accent_color_to_standalone_rgba :: proc {
	accent_color_to_standalone_rgba_c,
	accent_color_to_standalone_rgba_vals,
}
rgba_to_standalone_vals :: proc(rgba: ^gdk.RGBA, dark: b32) -> gdk.RGBA {
	out_standalone_rgba: gdk.RGBA
	rgba_to_standalone_c(rgba, dark, &out_standalone_rgba)
	return out_standalone_rgba
}
rgba_to_standalone :: proc {
	rgba_to_standalone_c,
	rgba_to_standalone_vals,
}
about_dialog_add_acknowledgement_section_strings :: proc(
	self: ^AboutDialog,
	name: cstring,
	people: []string,
	allocator := context.allocator,
) {
	_cv_1 := glib.cstrv(people, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	about_dialog_add_acknowledgement_section_c(self, name, _cv_1)
}
about_dialog_add_acknowledgement_section :: proc {
	about_dialog_add_acknowledgement_section_c,
	about_dialog_add_acknowledgement_section_strings,
}
about_dialog_add_credit_section_strings :: proc(
	self: ^AboutDialog,
	name: cstring,
	people: []string,
	allocator := context.allocator,
) {
	_cv_1 := glib.cstrv(people, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	about_dialog_add_credit_section_c(self, name, _cv_1)
}
about_dialog_add_credit_section :: proc {
	about_dialog_add_credit_section_c,
	about_dialog_add_credit_section_strings,
}
about_dialog_set_artists_strings :: proc(
	self: ^AboutDialog,
	artists: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(artists, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_dialog_set_artists_c(self, _cv_0)
}
about_dialog_set_artists :: proc {
	about_dialog_set_artists_c,
	about_dialog_set_artists_strings,
}
about_dialog_set_designers_strings :: proc(
	self: ^AboutDialog,
	designers: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(designers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_dialog_set_designers_c(self, _cv_0)
}
about_dialog_set_designers :: proc {
	about_dialog_set_designers_c,
	about_dialog_set_designers_strings,
}
about_dialog_set_developers_strings :: proc(
	self: ^AboutDialog,
	developers: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(developers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_dialog_set_developers_c(self, _cv_0)
}
about_dialog_set_developers :: proc {
	about_dialog_set_developers_c,
	about_dialog_set_developers_strings,
}
about_dialog_set_documenters_strings :: proc(
	self: ^AboutDialog,
	documenters: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(documenters, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_dialog_set_documenters_c(self, _cv_0)
}
about_dialog_set_documenters :: proc {
	about_dialog_set_documenters_c,
	about_dialog_set_documenters_strings,
}
about_window_add_acknowledgement_section_strings :: proc(
	self: ^AboutWindow,
	name: cstring,
	people: []string,
	allocator := context.allocator,
) {
	_cv_1 := glib.cstrv(people, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	about_window_add_acknowledgement_section_c(self, name, _cv_1)
}
about_window_add_acknowledgement_section :: proc {
	about_window_add_acknowledgement_section_c,
	about_window_add_acknowledgement_section_strings,
}
about_window_add_credit_section_strings :: proc(
	self: ^AboutWindow,
	name: cstring,
	people: []string,
	allocator := context.allocator,
) {
	_cv_1 := glib.cstrv(people, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	about_window_add_credit_section_c(self, name, _cv_1)
}
about_window_add_credit_section :: proc {
	about_window_add_credit_section_c,
	about_window_add_credit_section_strings,
}
about_window_set_artists_strings :: proc(
	self: ^AboutWindow,
	artists: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(artists, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_window_set_artists_c(self, _cv_0)
}
about_window_set_artists :: proc {
	about_window_set_artists_c,
	about_window_set_artists_strings,
}
about_window_set_designers_strings :: proc(
	self: ^AboutWindow,
	designers: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(designers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_window_set_designers_c(self, _cv_0)
}
about_window_set_designers :: proc {
	about_window_set_designers_c,
	about_window_set_designers_strings,
}
about_window_set_developers_strings :: proc(
	self: ^AboutWindow,
	developers: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(developers, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_window_set_developers_c(self, _cv_0)
}
about_window_set_developers :: proc {
	about_window_set_developers_c,
	about_window_set_developers_strings,
}
about_window_set_documenters_strings :: proc(
	self: ^AboutWindow,
	documenters: []string,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(documenters, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	about_window_set_documenters_c(self, _cv_0)
}
about_window_set_documenters :: proc {
	about_window_set_documenters_c,
	about_window_set_documenters_strings,
}
breakpoint_add_settersv_strings :: proc(
	self: ^Breakpoint,
	n_setters: c.int,
	objects: [^]^gobject.Object,
	names: []string,
	values: [^]^gobject.Value,
	allocator := context.allocator,
) {
	_cv_2 := glib.cstrv(names, allocator)
	defer glib.cstrv_free(_cv_2, allocator)
	breakpoint_add_settersv_c(self, n_setters, objects, _cv_2, values)
}
breakpoint_add_settersv :: proc {
	breakpoint_add_settersv_c,
	breakpoint_add_settersv_strings,
}
navigation_view_replace_slice :: proc(self: ^NavigationView, pages: []^NavigationPage) {
	navigation_view_replace_c(self, raw_data(pages), c.int(len(pages)))
}
navigation_view_replace :: proc {
	navigation_view_replace_c,
	navigation_view_replace_slice,
}
navigation_view_replace_with_tags_strings :: proc(
	self: ^NavigationView,
	tags: []string,
	n_tags: c.int,
	allocator := context.allocator,
) {
	_cv_0 := glib.cstrv(tags, allocator)
	defer glib.cstrv_free(_cv_0, allocator)
	navigation_view_replace_with_tags_c(self, _cv_0, n_tags)
}
navigation_view_replace_with_tags_slice :: proc(self: ^NavigationView, tags: []cstring) {
	navigation_view_replace_with_tags_c(self, raw_data(tags), c.int(len(tags)))
}
navigation_view_replace_with_tags :: proc {
	navigation_view_replace_with_tags_c,
	navigation_view_replace_with_tags_strings,
	navigation_view_replace_with_tags_slice,
}
sidebar_setup_drop_target_slice :: proc(
	self: ^Sidebar,
	actions: gdk.DragAction,
	types: []c.size_t,
) {
	sidebar_setup_drop_target_c(self, actions, raw_data(types), c.size_t(len(types)))
}
sidebar_setup_drop_target :: proc {
	sidebar_setup_drop_target_c,
	sidebar_setup_drop_target_slice,
}
tab_bar_setup_extra_drop_target_slice :: proc(
	self: ^TabBar,
	actions: gdk.DragAction,
	types: []c.size_t,
) {
	tab_bar_setup_extra_drop_target_c(self, actions, raw_data(types), c.size_t(len(types)))
}
tab_bar_setup_extra_drop_target :: proc {
	tab_bar_setup_extra_drop_target_c,
	tab_bar_setup_extra_drop_target_slice,
}
tab_overview_setup_extra_drop_target_slice :: proc(
	self: ^TabOverview,
	actions: gdk.DragAction,
	types: []c.size_t,
) {
	tab_overview_setup_extra_drop_target_c(self, actions, raw_data(types), c.size_t(len(types)))
}
tab_overview_setup_extra_drop_target :: proc {
	tab_overview_setup_extra_drop_target_c,
	tab_overview_setup_extra_drop_target_slice,
}
swipeable_get_snap_points_out_slice :: proc(self: ^Swipeable) -> []c.double {
	out_len: c.int
	ptr := swipeable_get_snap_points_c(self, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
swipeable_get_snap_points :: proc {
	swipeable_get_snap_points_c,
	swipeable_get_snap_points_out_slice,
}
swipeable_get_swipe_area_vals :: proc(
	self: ^Swipeable,
	navigation_direction: NavigationDirection,
	is_drag: b32,
) -> gdk.Rectangle {
	out_rect: gdk.Rectangle
	swipeable_get_swipe_area_c(self, navigation_direction, is_drag, &out_rect)
	return out_rect
}
swipeable_get_swipe_area :: proc {
	swipeable_get_swipe_area_c,
	swipeable_get_swipe_area_vals,
}

SIGNAL_ABOUTDIALOG_ACTIVATE_LINK :: "activate-link"
AboutDialogActivateLinkCallback :: #type proc "c" (
	self: ^AboutDialog,
	uri: cstring,
	user_data: rawptr,
) -> b32
about_dialog_on_activate_link :: #force_inline proc "c" (
	instance: ^AboutDialog,
	c_handler: AboutDialogActivateLinkCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ABOUTDIALOG_ACTIVATE_LINK,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ABOUTWINDOW_ACTIVATE_LINK :: "activate-link"
AboutWindowActivateLinkCallback :: #type proc "c" (
	self: ^AboutWindow,
	uri: cstring,
	user_data: rawptr,
) -> b32
about_window_on_activate_link :: #force_inline proc "c" (
	instance: ^AboutWindow,
	c_handler: AboutWindowActivateLinkCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ABOUTWINDOW_ACTIVATE_LINK,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ACTIONROW_ACTIVATED :: "activated"
ActionRowActivatedCallback :: #type proc "c" (self: ^ActionRow, user_data: rawptr)
action_row_on_activated :: #force_inline proc "c" (
	instance: ^ActionRow,
	c_handler: ActionRowActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ACTIONROW_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ALERTDIALOG_RESPONSE :: "response"
AlertDialogResponseCallback :: #type proc "c" (
	self: ^AlertDialog,
	response: cstring,
	user_data: rawptr,
)
alert_dialog_on_response :: #force_inline proc "c" (
	instance: ^AlertDialog,
	c_handler: AlertDialogResponseCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ALERTDIALOG_RESPONSE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ANIMATION_DONE :: "done"
AnimationDoneCallback :: #type proc "c" (self: ^Animation, user_data: rawptr)
animation_on_done :: #force_inline proc "c" (
	instance: ^Animation,
	c_handler: AnimationDoneCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ANIMATION_DONE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BANNER_BUTTON_CLICKED :: "button-clicked"
BannerButtonClickedCallback :: #type proc "c" (self: ^Banner, user_data: rawptr)
banner_on_button_clicked :: #force_inline proc "c" (
	instance: ^Banner,
	c_handler: BannerButtonClickedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BANNER_BUTTON_CLICKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BOTTOMSHEET_CLOSE_ATTEMPT :: "close-attempt"
BottomSheetCloseAttemptCallback :: #type proc "c" (self: ^BottomSheet, user_data: rawptr)
bottom_sheet_on_close_attempt :: #force_inline proc "c" (
	instance: ^BottomSheet,
	c_handler: BottomSheetCloseAttemptCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BOTTOMSHEET_CLOSE_ATTEMPT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BREAKPOINT_APPLY :: "apply"
BreakpointApplyCallback :: #type proc "c" (self: ^Breakpoint, user_data: rawptr)
breakpoint_on_apply :: #force_inline proc "c" (
	instance: ^Breakpoint,
	c_handler: BreakpointApplyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BREAKPOINT_APPLY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BREAKPOINT_UNAPPLY :: "unapply"
BreakpointUnapplyCallback :: #type proc "c" (self: ^Breakpoint, user_data: rawptr)
breakpoint_on_unapply :: #force_inline proc "c" (
	instance: ^Breakpoint,
	c_handler: BreakpointUnapplyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BREAKPOINT_UNAPPLY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_BUTTONROW_ACTIVATED :: "activated"
ButtonRowActivatedCallback :: #type proc "c" (self: ^ButtonRow, user_data: rawptr)
button_row_on_activated :: #force_inline proc "c" (
	instance: ^ButtonRow,
	c_handler: ButtonRowActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_BUTTONROW_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_CAROUSEL_PAGE_CHANGED :: "page-changed"
CarouselPageChangedCallback :: #type proc "c" (self: ^Carousel, index: c.uint, user_data: rawptr)
carousel_on_page_changed :: #force_inline proc "c" (
	instance: ^Carousel,
	c_handler: CarouselPageChangedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_CAROUSEL_PAGE_CHANGED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DIALOG_CLOSE_ATTEMPT :: "close-attempt"
DialogCloseAttemptCallback :: #type proc "c" (self: ^Dialog, user_data: rawptr)
dialog_on_close_attempt :: #force_inline proc "c" (
	instance: ^Dialog,
	c_handler: DialogCloseAttemptCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DIALOG_CLOSE_ATTEMPT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_DIALOG_CLOSED :: "closed"
DialogClosedCallback :: #type proc "c" (self: ^Dialog, user_data: rawptr)
dialog_on_closed :: #force_inline proc "c" (
	instance: ^Dialog,
	c_handler: DialogClosedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_DIALOG_CLOSED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ENTRYROW_APPLY :: "apply"
EntryRowApplyCallback :: #type proc "c" (self: ^EntryRow, user_data: rawptr)
entry_row_on_apply :: #force_inline proc "c" (
	instance: ^EntryRow,
	c_handler: EntryRowApplyCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ENTRYROW_APPLY,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_ENTRYROW_ENTRY_ACTIVATED :: "entry-activated"
EntryRowEntryActivatedCallback :: #type proc "c" (self: ^EntryRow, user_data: rawptr)
entry_row_on_entry_activated :: #force_inline proc "c" (
	instance: ^EntryRow,
	c_handler: EntryRowEntryActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_ENTRYROW_ENTRY_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_MESSAGEDIALOG_RESPONSE :: "response"
MessageDialogResponseCallback :: #type proc "c" (
	self: ^MessageDialog,
	response: cstring,
	user_data: rawptr,
)
message_dialog_on_response :: #force_inline proc "c" (
	instance: ^MessageDialog,
	c_handler: MessageDialogResponseCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_MESSAGEDIALOG_RESPONSE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONPAGE_HIDDEN :: "hidden"
NavigationPageHiddenCallback :: #type proc "c" (self: ^NavigationPage, user_data: rawptr)
navigation_page_on_hidden :: #force_inline proc "c" (
	instance: ^NavigationPage,
	c_handler: NavigationPageHiddenCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONPAGE_HIDDEN,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONPAGE_HIDING :: "hiding"
NavigationPageHidingCallback :: #type proc "c" (self: ^NavigationPage, user_data: rawptr)
navigation_page_on_hiding :: #force_inline proc "c" (
	instance: ^NavigationPage,
	c_handler: NavigationPageHidingCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONPAGE_HIDING,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONPAGE_SHOWING :: "showing"
NavigationPageShowingCallback :: #type proc "c" (self: ^NavigationPage, user_data: rawptr)
navigation_page_on_showing :: #force_inline proc "c" (
	instance: ^NavigationPage,
	c_handler: NavigationPageShowingCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONPAGE_SHOWING,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONPAGE_SHOWN :: "shown"
NavigationPageShownCallback :: #type proc "c" (self: ^NavigationPage, user_data: rawptr)
navigation_page_on_shown :: #force_inline proc "c" (
	instance: ^NavigationPage,
	c_handler: NavigationPageShownCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONPAGE_SHOWN,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONVIEW_GET_NEXT_PAGE :: "get-next-page"
NavigationViewGetNextPageCallback :: #type proc "c" (
	self: ^NavigationView,
	user_data: rawptr,
) -> NavigationPage
navigation_view_on_get_next_page :: #force_inline proc "c" (
	instance: ^NavigationView,
	c_handler: NavigationViewGetNextPageCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONVIEW_GET_NEXT_PAGE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONVIEW_POPPED :: "popped"
NavigationViewPoppedCallback :: #type proc "c" (
	self: ^NavigationView,
	page: ^NavigationPage,
	user_data: rawptr,
)
navigation_view_on_popped :: #force_inline proc "c" (
	instance: ^NavigationView,
	c_handler: NavigationViewPoppedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONVIEW_POPPED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONVIEW_PUSHED :: "pushed"
NavigationViewPushedCallback :: #type proc "c" (self: ^NavigationView, user_data: rawptr)
navigation_view_on_pushed :: #force_inline proc "c" (
	instance: ^NavigationView,
	c_handler: NavigationViewPushedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONVIEW_PUSHED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_NAVIGATIONVIEW_REPLACED :: "replaced"
NavigationViewReplacedCallback :: #type proc "c" (self: ^NavigationView, user_data: rawptr)
navigation_view_on_replaced :: #force_inline proc "c" (
	instance: ^NavigationView,
	c_handler: NavigationViewReplacedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_NAVIGATIONVIEW_REPLACED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SIDEBAR_ACTIVATED :: "activated"
SidebarActivatedCallback :: #type proc "c" (self: ^Sidebar, index: c.uint, user_data: rawptr)
sidebar_on_activated :: #force_inline proc "c" (
	instance: ^Sidebar,
	c_handler: SidebarActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SIDEBAR_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SIDEBAR_DROP :: "drop"
SidebarDropCallback :: #type proc "c" (
	self: ^Sidebar,
	index: c.uint,
	value: ^gobject.Value,
	preferred_action: gdk.DragAction,
	user_data: rawptr,
) -> b32
sidebar_on_drop :: #force_inline proc "c" (
	instance: ^Sidebar,
	c_handler: SidebarDropCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SIDEBAR_DROP,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SIDEBAR_DROP_ENTER :: "drop-enter"
SidebarDropEnterCallback :: #type proc "c" (
	self: ^Sidebar,
	index: c.uint,
	user_data: rawptr,
) -> gdk.DragAction
sidebar_on_drop_enter :: #force_inline proc "c" (
	instance: ^Sidebar,
	c_handler: SidebarDropEnterCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SIDEBAR_DROP_ENTER,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SIDEBAR_DROP_VALUE_LOADED :: "drop-value-loaded"
SidebarDropValueLoadedCallback :: #type proc "c" (
	self: ^Sidebar,
	index: c.uint,
	value: ^gobject.Value,
	user_data: rawptr,
) -> gdk.DragAction
sidebar_on_drop_value_loaded :: #force_inline proc "c" (
	instance: ^Sidebar,
	c_handler: SidebarDropValueLoadedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SIDEBAR_DROP_VALUE_LOADED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SIDEBAR_SETUP_MENU :: "setup-menu"
SidebarSetupMenuCallback :: #type proc "c" (self: ^Sidebar, item: ^SidebarItem, user_data: rawptr)
sidebar_on_setup_menu :: #force_inline proc "c" (
	instance: ^Sidebar,
	c_handler: SidebarSetupMenuCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SIDEBAR_SETUP_MENU,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SPINROW_INPUT :: "input"
SpinRowInputCallback :: #type proc "c" (
	self: ^SpinRow,
	new_value: ^c.double,
	user_data: rawptr,
) -> c.int
spin_row_on_input :: #force_inline proc "c" (
	instance: ^SpinRow,
	c_handler: SpinRowInputCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SPINROW_INPUT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SPINROW_OUTPUT :: "output"
SpinRowOutputCallback :: #type proc "c" (self: ^SpinRow, user_data: rawptr) -> b32
spin_row_on_output :: #force_inline proc "c" (
	instance: ^SpinRow,
	c_handler: SpinRowOutputCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SPINROW_OUTPUT,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SPINROW_WRAPPED :: "wrapped"
SpinRowWrappedCallback :: #type proc "c" (self: ^SpinRow, user_data: rawptr)
spin_row_on_wrapped :: #force_inline proc "c" (
	instance: ^SpinRow,
	c_handler: SpinRowWrappedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SPINROW_WRAPPED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SPLITBUTTON_ACTIVATE :: "activate"
SplitButtonActivateCallback :: #type proc "c" (self: ^SplitButton, user_data: rawptr)
split_button_on_activate :: #force_inline proc "c" (
	instance: ^SplitButton,
	c_handler: SplitButtonActivateCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SPLITBUTTON_ACTIVATE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SPLITBUTTON_CLICKED :: "clicked"
SplitButtonClickedCallback :: #type proc "c" (self: ^SplitButton, user_data: rawptr)
split_button_on_clicked :: #force_inline proc "c" (
	instance: ^SplitButton,
	c_handler: SplitButtonClickedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SPLITBUTTON_CLICKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SWIPETRACKER_BEGIN_SWIPE :: "begin-swipe"
SwipeTrackerBeginSwipeCallback :: #type proc "c" (self: ^SwipeTracker, user_data: rawptr)
swipe_tracker_on_begin_swipe :: #force_inline proc "c" (
	instance: ^SwipeTracker,
	c_handler: SwipeTrackerBeginSwipeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SWIPETRACKER_BEGIN_SWIPE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SWIPETRACKER_END_SWIPE :: "end-swipe"
SwipeTrackerEndSwipeCallback :: #type proc "c" (
	self: ^SwipeTracker,
	velocity: c.double,
	to: c.double,
	user_data: rawptr,
)
swipe_tracker_on_end_swipe :: #force_inline proc "c" (
	instance: ^SwipeTracker,
	c_handler: SwipeTrackerEndSwipeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SWIPETRACKER_END_SWIPE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SWIPETRACKER_PREPARE :: "prepare"
SwipeTrackerPrepareCallback :: #type proc "c" (
	self: ^SwipeTracker,
	direction: NavigationDirection,
	user_data: rawptr,
)
swipe_tracker_on_prepare :: #force_inline proc "c" (
	instance: ^SwipeTracker,
	c_handler: SwipeTrackerPrepareCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SWIPETRACKER_PREPARE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_SWIPETRACKER_UPDATE_SWIPE :: "update-swipe"
SwipeTrackerUpdateSwipeCallback :: #type proc "c" (
	self: ^SwipeTracker,
	progress: c.double,
	user_data: rawptr,
)
swipe_tracker_on_update_swipe :: #force_inline proc "c" (
	instance: ^SwipeTracker,
	c_handler: SwipeTrackerUpdateSwipeCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_SWIPETRACKER_UPDATE_SWIPE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABBAR_EXTRA_DRAG_DROP :: "extra-drag-drop"
TabBarExtraDragDropCallback :: #type proc "c" (
	self: ^TabBar,
	page: ^TabPage,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32
tab_bar_on_extra_drag_drop :: #force_inline proc "c" (
	instance: ^TabBar,
	c_handler: TabBarExtraDragDropCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABBAR_EXTRA_DRAG_DROP,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABBAR_EXTRA_DRAG_VALUE :: "extra-drag-value"
TabBarExtraDragValueCallback :: #type proc "c" (
	self: ^TabBar,
	page: ^TabPage,
	value: ^gobject.Value,
	user_data: rawptr,
) -> gdk.DragAction
tab_bar_on_extra_drag_value :: #force_inline proc "c" (
	instance: ^TabBar,
	c_handler: TabBarExtraDragValueCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABBAR_EXTRA_DRAG_VALUE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABBUTTON_ACTIVATE :: "activate"
TabButtonActivateCallback :: #type proc "c" (self: ^TabButton, user_data: rawptr)
tab_button_on_activate :: #force_inline proc "c" (
	instance: ^TabButton,
	c_handler: TabButtonActivateCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABBUTTON_ACTIVATE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABBUTTON_CLICKED :: "clicked"
TabButtonClickedCallback :: #type proc "c" (self: ^TabButton, user_data: rawptr)
tab_button_on_clicked :: #force_inline proc "c" (
	instance: ^TabButton,
	c_handler: TabButtonClickedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABBUTTON_CLICKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABOVERVIEW_CREATE_TAB :: "create-tab"
TabOverviewCreateTabCallback :: #type proc "c" (self: ^TabOverview, user_data: rawptr) -> TabPage
tab_overview_on_create_tab :: #force_inline proc "c" (
	instance: ^TabOverview,
	c_handler: TabOverviewCreateTabCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABOVERVIEW_CREATE_TAB,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABOVERVIEW_EXTRA_DRAG_DROP :: "extra-drag-drop"
TabOverviewExtraDragDropCallback :: #type proc "c" (
	self: ^TabOverview,
	page: ^TabPage,
	value: ^gobject.Value,
	user_data: rawptr,
) -> b32
tab_overview_on_extra_drag_drop :: #force_inline proc "c" (
	instance: ^TabOverview,
	c_handler: TabOverviewExtraDragDropCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABOVERVIEW_EXTRA_DRAG_DROP,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABOVERVIEW_EXTRA_DRAG_VALUE :: "extra-drag-value"
TabOverviewExtraDragValueCallback :: #type proc "c" (
	self: ^TabOverview,
	page: ^TabPage,
	value: ^gobject.Value,
	user_data: rawptr,
) -> gdk.DragAction
tab_overview_on_extra_drag_value :: #force_inline proc "c" (
	instance: ^TabOverview,
	c_handler: TabOverviewExtraDragValueCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABOVERVIEW_EXTRA_DRAG_VALUE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_CLOSE_PAGE :: "close-page"
TabViewClosePageCallback :: #type proc "c" (
	self: ^TabView,
	page: ^TabPage,
	user_data: rawptr,
) -> b32
tab_view_on_close_page :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewClosePageCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_CLOSE_PAGE,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_CREATE_WINDOW :: "create-window"
TabViewCreateWindowCallback :: #type proc "c" (self: ^TabView, user_data: rawptr) -> TabView
tab_view_on_create_window :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewCreateWindowCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_CREATE_WINDOW,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_INDICATOR_ACTIVATED :: "indicator-activated"
TabViewIndicatorActivatedCallback :: #type proc "c" (
	self: ^TabView,
	page: ^TabPage,
	user_data: rawptr,
)
tab_view_on_indicator_activated :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewIndicatorActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_INDICATOR_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_PAGE_ATTACHED :: "page-attached"
TabViewPageAttachedCallback :: #type proc "c" (
	self: ^TabView,
	page: ^TabPage,
	position: c.int,
	user_data: rawptr,
)
tab_view_on_page_attached :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewPageAttachedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_PAGE_ATTACHED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_PAGE_DETACHED :: "page-detached"
TabViewPageDetachedCallback :: #type proc "c" (
	self: ^TabView,
	page: ^TabPage,
	position: c.int,
	user_data: rawptr,
)
tab_view_on_page_detached :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewPageDetachedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_PAGE_DETACHED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_PAGE_REORDERED :: "page-reordered"
TabViewPageReorderedCallback :: #type proc "c" (
	self: ^TabView,
	page: ^TabPage,
	position: c.int,
	user_data: rawptr,
)
tab_view_on_page_reordered :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewPageReorderedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_PAGE_REORDERED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TABVIEW_SETUP_MENU :: "setup-menu"
TabViewSetupMenuCallback :: #type proc "c" (self: ^TabView, page: ^TabPage, user_data: rawptr)
tab_view_on_setup_menu :: #force_inline proc "c" (
	instance: ^TabView,
	c_handler: TabViewSetupMenuCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TABVIEW_SETUP_MENU,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TOAST_BUTTON_CLICKED :: "button-clicked"
ToastButtonClickedCallback :: #type proc "c" (self: ^Toast, user_data: rawptr)
toast_on_button_clicked :: #force_inline proc "c" (
	instance: ^Toast,
	c_handler: ToastButtonClickedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TOAST_BUTTON_CLICKED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_TOAST_DISMISSED :: "dismissed"
ToastDismissedCallback :: #type proc "c" (self: ^Toast, user_data: rawptr)
toast_on_dismissed :: #force_inline proc "c" (
	instance: ^Toast,
	c_handler: ToastDismissedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_TOAST_DISMISSED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
SIGNAL_VIEWSWITCHERSIDEBAR_ACTIVATED :: "activated"
ViewSwitcherSidebarActivatedCallback :: #type proc "c" (
	self: ^ViewSwitcherSidebar,
	user_data: rawptr,
)
view_switcher_sidebar_on_activated :: #force_inline proc "c" (
	instance: ^ViewSwitcherSidebar,
	c_handler: ViewSwitcherSidebarActivatedCallback,
	user_data: rawptr = nil,
	destroy_data: gobject.ClosureNotify = nil,
	connect_flags: gobject.ConnectFlags = {},
) -> c.ulong {
	return gobject.signal_connect_data(
		instance,
		SIGNAL_VIEWSWITCHERSIDEBAR_ACTIVATED,
		cast(gobject.Callback)c_handler,
		user_data,
		destroy_data,
		connect_flags,
	)
}
PROP_ABOUTDIALOG_APPDATA_RESOURCE_PATH :: "appdata-resource-path"
PROP_ABOUTDIALOG_APPLICATION_ICON :: "application-icon"
PROP_ABOUTDIALOG_APPLICATION_NAME :: "application-name"
PROP_ABOUTDIALOG_ARTISTS :: "artists"
PROP_ABOUTDIALOG_COMMENTS :: "comments"
PROP_ABOUTDIALOG_COPYRIGHT :: "copyright"
PROP_ABOUTDIALOG_DEBUG_INFO :: "debug-info"
PROP_ABOUTDIALOG_DEBUG_INFO_FILENAME :: "debug-info-filename"
PROP_ABOUTDIALOG_DESIGNERS :: "designers"
PROP_ABOUTDIALOG_DEVELOPER_NAME :: "developer-name"
PROP_ABOUTDIALOG_DEVELOPERS :: "developers"
PROP_ABOUTDIALOG_DOCUMENTERS :: "documenters"
PROP_ABOUTDIALOG_ISSUE_URL :: "issue-url"
PROP_ABOUTDIALOG_LICENSE :: "license"
PROP_ABOUTDIALOG_LICENSE_TYPE :: "license-type"
PROP_ABOUTDIALOG_OTHER_APPS_TITLE :: "other-apps-title"
PROP_ABOUTDIALOG_RELEASE_NOTES :: "release-notes"
PROP_ABOUTDIALOG_RELEASE_NOTES_VERSION :: "release-notes-version"
PROP_ABOUTDIALOG_SUPPORT_URL :: "support-url"
PROP_ABOUTDIALOG_TRANSLATOR_CREDITS :: "translator-credits"
PROP_ABOUTDIALOG_VERSION :: "version"
PROP_ABOUTDIALOG_WEBSITE :: "website"
PROP_ABOUTWINDOW_APPLICATION_ICON :: "application-icon"
PROP_ABOUTWINDOW_APPLICATION_NAME :: "application-name"
PROP_ABOUTWINDOW_ARTISTS :: "artists"
PROP_ABOUTWINDOW_COMMENTS :: "comments"
PROP_ABOUTWINDOW_COPYRIGHT :: "copyright"
PROP_ABOUTWINDOW_DEBUG_INFO :: "debug-info"
PROP_ABOUTWINDOW_DEBUG_INFO_FILENAME :: "debug-info-filename"
PROP_ABOUTWINDOW_DESIGNERS :: "designers"
PROP_ABOUTWINDOW_DEVELOPER_NAME :: "developer-name"
PROP_ABOUTWINDOW_DEVELOPERS :: "developers"
PROP_ABOUTWINDOW_DOCUMENTERS :: "documenters"
PROP_ABOUTWINDOW_ISSUE_URL :: "issue-url"
PROP_ABOUTWINDOW_LICENSE :: "license"
PROP_ABOUTWINDOW_LICENSE_TYPE :: "license-type"
PROP_ABOUTWINDOW_RELEASE_NOTES :: "release-notes"
PROP_ABOUTWINDOW_RELEASE_NOTES_VERSION :: "release-notes-version"
PROP_ABOUTWINDOW_SUPPORT_URL :: "support-url"
PROP_ABOUTWINDOW_TRANSLATOR_CREDITS :: "translator-credits"
PROP_ABOUTWINDOW_VERSION :: "version"
PROP_ABOUTWINDOW_WEBSITE :: "website"
PROP_ACTIONROW_ACTIVATABLE_WIDGET :: "activatable-widget"
PROP_ACTIONROW_ICON_NAME :: "icon-name"
PROP_ACTIONROW_SUBTITLE :: "subtitle"
PROP_ACTIONROW_SUBTITLE_LINES :: "subtitle-lines"
PROP_ACTIONROW_SUBTITLE_SELECTABLE :: "subtitle-selectable"
PROP_ACTIONROW_TITLE_LINES :: "title-lines"
PROP_ALERTDIALOG_BODY :: "body"
PROP_ALERTDIALOG_BODY_USE_MARKUP :: "body-use-markup"
PROP_ALERTDIALOG_CLOSE_RESPONSE :: "close-response"
PROP_ALERTDIALOG_DEFAULT_RESPONSE :: "default-response"
PROP_ALERTDIALOG_EXTRA_CHILD :: "extra-child"
PROP_ALERTDIALOG_HEADING :: "heading"
PROP_ALERTDIALOG_HEADING_USE_MARKUP :: "heading-use-markup"
PROP_ALERTDIALOG_PREFER_WIDE_LAYOUT :: "prefer-wide-layout"
PROP_ANIMATION_FOLLOW_ENABLE_ANIMATIONS_SETTING :: "follow-enable-animations-setting"
PROP_ANIMATION_STATE :: "state"
PROP_ANIMATION_TARGET :: "target"
PROP_ANIMATION_VALUE :: "value"
PROP_ANIMATION_WIDGET :: "widget"
PROP_APPLICATION_STYLE_MANAGER :: "style-manager"
PROP_APPLICATIONWINDOW_ADAPTIVE_PREVIEW :: "adaptive-preview"
PROP_APPLICATIONWINDOW_CONTENT :: "content"
PROP_APPLICATIONWINDOW_CURRENT_BREAKPOINT :: "current-breakpoint"
PROP_APPLICATIONWINDOW_DIALOGS :: "dialogs"
PROP_APPLICATIONWINDOW_VISIBLE_DIALOG :: "visible-dialog"
PROP_AVATAR_CUSTOM_IMAGE :: "custom-image"
PROP_AVATAR_ICON_NAME :: "icon-name"
PROP_AVATAR_SHOW_INITIALS :: "show-initials"
PROP_AVATAR_SIZE :: "size"
PROP_AVATAR_TEXT :: "text"
PROP_BANNER_BUTTON_LABEL :: "button-label"
PROP_BANNER_BUTTON_STYLE :: "button-style"
PROP_BANNER_REVEALED :: "revealed"
PROP_BANNER_TITLE :: "title"
PROP_BANNER_USE_MARKUP :: "use-markup"
PROP_BIN_CHILD :: "child"
PROP_BOTTOMSHEET_ALIGN :: "align"
PROP_BOTTOMSHEET_BOTTOM_BAR :: "bottom-bar"
PROP_BOTTOMSHEET_BOTTOM_BAR_HEIGHT :: "bottom-bar-height"
PROP_BOTTOMSHEET_CAN_CLOSE :: "can-close"
PROP_BOTTOMSHEET_CAN_OPEN :: "can-open"
PROP_BOTTOMSHEET_CONTENT :: "content"
PROP_BOTTOMSHEET_FULL_WIDTH :: "full-width"
PROP_BOTTOMSHEET_MODAL :: "modal"
PROP_BOTTOMSHEET_OPEN :: "open"
PROP_BOTTOMSHEET_REVEAL_BOTTOM_BAR :: "reveal-bottom-bar"
PROP_BOTTOMSHEET_SHEET :: "sheet"
PROP_BOTTOMSHEET_SHEET_HEIGHT :: "sheet-height"
PROP_BOTTOMSHEET_SHOW_DRAG_HANDLE :: "show-drag-handle"
PROP_BREAKPOINT_CONDITION :: "condition"
PROP_BREAKPOINTBIN_CHILD :: "child"
PROP_BREAKPOINTBIN_CURRENT_BREAKPOINT :: "current-breakpoint"
PROP_BUTTONCONTENT_CAN_SHRINK :: "can-shrink"
PROP_BUTTONCONTENT_ICON_NAME :: "icon-name"
PROP_BUTTONCONTENT_LABEL :: "label"
PROP_BUTTONCONTENT_USE_UNDERLINE :: "use-underline"
PROP_BUTTONROW_END_ICON_NAME :: "end-icon-name"
PROP_BUTTONROW_START_ICON_NAME :: "start-icon-name"
PROP_CAROUSEL_ALLOW_LONG_SWIPES :: "allow-long-swipes"
PROP_CAROUSEL_ALLOW_MOUSE_DRAG :: "allow-mouse-drag"
PROP_CAROUSEL_ALLOW_SCROLL_WHEEL :: "allow-scroll-wheel"
PROP_CAROUSEL_INTERACTIVE :: "interactive"
PROP_CAROUSEL_N_PAGES :: "n-pages"
PROP_CAROUSEL_POSITION :: "position"
PROP_CAROUSEL_REVEAL_DURATION :: "reveal-duration"
PROP_CAROUSEL_SCROLL_PARAMS :: "scroll-params"
PROP_CAROUSEL_SPACING :: "spacing"
PROP_CAROUSELINDICATORDOTS_CAROUSEL :: "carousel"
PROP_CAROUSELINDICATORLINES_CAROUSEL :: "carousel"
PROP_CLAMP_CHILD :: "child"
PROP_CLAMP_MAXIMUM_SIZE :: "maximum-size"
PROP_CLAMP_TIGHTENING_THRESHOLD :: "tightening-threshold"
PROP_CLAMP_UNIT :: "unit"
PROP_CLAMPLAYOUT_MAXIMUM_SIZE :: "maximum-size"
PROP_CLAMPLAYOUT_TIGHTENING_THRESHOLD :: "tightening-threshold"
PROP_CLAMPLAYOUT_UNIT :: "unit"
PROP_CLAMPSCROLLABLE_CHILD :: "child"
PROP_CLAMPSCROLLABLE_MAXIMUM_SIZE :: "maximum-size"
PROP_CLAMPSCROLLABLE_TIGHTENING_THRESHOLD :: "tightening-threshold"
PROP_CLAMPSCROLLABLE_UNIT :: "unit"
PROP_COMBOROW_ENABLE_SEARCH :: "enable-search"
PROP_COMBOROW_EXPRESSION :: "expression"
PROP_COMBOROW_FACTORY :: "factory"
PROP_COMBOROW_HEADER_FACTORY :: "header-factory"
PROP_COMBOROW_LIST_FACTORY :: "list-factory"
PROP_COMBOROW_MODEL :: "model"
PROP_COMBOROW_SEARCH_MATCH_MODE :: "search-match-mode"
PROP_COMBOROW_SELECTED :: "selected"
PROP_COMBOROW_SELECTED_ITEM :: "selected-item"
PROP_COMBOROW_USE_SUBTITLE :: "use-subtitle"
PROP_CSSCLASSBINDING_FLAGS :: "flags"
PROP_CSSCLASSBINDING_SOURCE :: "source"
PROP_CSSCLASSBINDING_SOURCE_PROPERTY :: "source-property"
PROP_CSSCLASSBINDING_TARGET :: "target"
PROP_CSSCLASSBINDING_TARGET_CSS_CLASS :: "target-css-class"
PROP_DIALOG_CAN_CLOSE :: "can-close"
PROP_DIALOG_CHILD :: "child"
PROP_DIALOG_CONTENT_HEIGHT :: "content-height"
PROP_DIALOG_CONTENT_WIDTH :: "content-width"
PROP_DIALOG_CURRENT_BREAKPOINT :: "current-breakpoint"
PROP_DIALOG_DEFAULT_WIDGET :: "default-widget"
PROP_DIALOG_FOCUS_WIDGET :: "focus-widget"
PROP_DIALOG_FOLLOWS_CONTENT_SIZE :: "follows-content-size"
PROP_DIALOG_PRESENTATION_MODE :: "presentation-mode"
PROP_DIALOG_TITLE :: "title"
PROP_ENTRYROW_ACTIVATES_DEFAULT :: "activates-default"
PROP_ENTRYROW_ATTRIBUTES :: "attributes"
PROP_ENTRYROW_ENABLE_EMOJI_COMPLETION :: "enable-emoji-completion"
PROP_ENTRYROW_INPUT_HINTS :: "input-hints"
PROP_ENTRYROW_INPUT_PURPOSE :: "input-purpose"
PROP_ENTRYROW_MAX_LENGTH :: "max-length"
PROP_ENTRYROW_SHOW_APPLY_BUTTON :: "show-apply-button"
PROP_ENTRYROW_TEXT_LENGTH :: "text-length"
PROP_ENUMLISTITEM_NAME :: "name"
PROP_ENUMLISTITEM_NICK :: "nick"
PROP_ENUMLISTITEM_VALUE :: "value"
PROP_ENUMLISTMODEL_ENUM_TYPE :: "enum-type"
PROP_ENUMLISTMODEL_ITEM_TYPE :: "item-type"
PROP_ENUMLISTMODEL_N_ITEMS :: "n-items"
PROP_EXPANDERROW_ENABLE_EXPANSION :: "enable-expansion"
PROP_EXPANDERROW_EXPANDED :: "expanded"
PROP_EXPANDERROW_ICON_NAME :: "icon-name"
PROP_EXPANDERROW_SHOW_ENABLE_SWITCH :: "show-enable-switch"
PROP_EXPANDERROW_SUBTITLE :: "subtitle"
PROP_EXPANDERROW_SUBTITLE_LINES :: "subtitle-lines"
PROP_EXPANDERROW_TITLE_LINES :: "title-lines"
PROP_FLAP_CONTENT :: "content"
PROP_FLAP_FLAP :: "flap"
PROP_FLAP_FLAP_POSITION :: "flap-position"
PROP_FLAP_FOLD_DURATION :: "fold-duration"
PROP_FLAP_FOLD_POLICY :: "fold-policy"
PROP_FLAP_FOLD_THRESHOLD_POLICY :: "fold-threshold-policy"
PROP_FLAP_FOLDED :: "folded"
PROP_FLAP_LOCKED :: "locked"
PROP_FLAP_MODAL :: "modal"
PROP_FLAP_REVEAL_FLAP :: "reveal-flap"
PROP_FLAP_REVEAL_PARAMS :: "reveal-params"
PROP_FLAP_REVEAL_PROGRESS :: "reveal-progress"
PROP_FLAP_SEPARATOR :: "separator"
PROP_FLAP_SWIPE_TO_CLOSE :: "swipe-to-close"
PROP_FLAP_SWIPE_TO_OPEN :: "swipe-to-open"
PROP_FLAP_TRANSITION_TYPE :: "transition-type"
PROP_HEADERBAR_CENTERING_POLICY :: "centering-policy"
PROP_HEADERBAR_DECORATION_LAYOUT :: "decoration-layout"
PROP_HEADERBAR_SHOW_BACK_BUTTON :: "show-back-button"
PROP_HEADERBAR_SHOW_END_TITLE_BUTTONS :: "show-end-title-buttons"
PROP_HEADERBAR_SHOW_START_TITLE_BUTTONS :: "show-start-title-buttons"
PROP_HEADERBAR_SHOW_TITLE :: "show-title"
PROP_HEADERBAR_TITLE_WIDGET :: "title-widget"
PROP_INLINEVIEWSWITCHER_CAN_SHRINK :: "can-shrink"
PROP_INLINEVIEWSWITCHER_DISPLAY_MODE :: "display-mode"
PROP_INLINEVIEWSWITCHER_HOMOGENEOUS :: "homogeneous"
PROP_INLINEVIEWSWITCHER_STACK :: "stack"
PROP_LAYOUT_CONTENT :: "content"
PROP_LAYOUT_NAME :: "name"
PROP_LAYOUTSLOT_ID :: "id"
PROP_LEAFLET_CAN_NAVIGATE_BACK :: "can-navigate-back"
PROP_LEAFLET_CAN_NAVIGATE_FORWARD :: "can-navigate-forward"
PROP_LEAFLET_CAN_UNFOLD :: "can-unfold"
PROP_LEAFLET_CHILD_TRANSITION_PARAMS :: "child-transition-params"
PROP_LEAFLET_CHILD_TRANSITION_RUNNING :: "child-transition-running"
PROP_LEAFLET_FOLD_THRESHOLD_POLICY :: "fold-threshold-policy"
PROP_LEAFLET_FOLDED :: "folded"
PROP_LEAFLET_HOMOGENEOUS :: "homogeneous"
PROP_LEAFLET_MODE_TRANSITION_DURATION :: "mode-transition-duration"
PROP_LEAFLET_PAGES :: "pages"
PROP_LEAFLET_TRANSITION_TYPE :: "transition-type"
PROP_LEAFLET_VISIBLE_CHILD :: "visible-child"
PROP_LEAFLET_VISIBLE_CHILD_NAME :: "visible-child-name"
PROP_LEAFLETPAGE_CHILD :: "child"
PROP_LEAFLETPAGE_NAME :: "name"
PROP_LEAFLETPAGE_NAVIGATABLE :: "navigatable"
PROP_MESSAGEDIALOG_BODY :: "body"
PROP_MESSAGEDIALOG_BODY_USE_MARKUP :: "body-use-markup"
PROP_MESSAGEDIALOG_CLOSE_RESPONSE :: "close-response"
PROP_MESSAGEDIALOG_DEFAULT_RESPONSE :: "default-response"
PROP_MESSAGEDIALOG_EXTRA_CHILD :: "extra-child"
PROP_MESSAGEDIALOG_HEADING :: "heading"
PROP_MESSAGEDIALOG_HEADING_USE_MARKUP :: "heading-use-markup"
PROP_MULTILAYOUTVIEW_LAYOUT :: "layout"
PROP_MULTILAYOUTVIEW_LAYOUT_NAME :: "layout-name"
PROP_NAVIGATIONPAGE_CAN_POP :: "can-pop"
PROP_NAVIGATIONPAGE_CHILD :: "child"
PROP_NAVIGATIONPAGE_TAG :: "tag"
PROP_NAVIGATIONPAGE_TITLE :: "title"
PROP_NAVIGATIONSPLITVIEW_COLLAPSED :: "collapsed"
PROP_NAVIGATIONSPLITVIEW_CONTENT :: "content"
PROP_NAVIGATIONSPLITVIEW_MAX_SIDEBAR_WIDTH :: "max-sidebar-width"
PROP_NAVIGATIONSPLITVIEW_MIN_SIDEBAR_WIDTH :: "min-sidebar-width"
PROP_NAVIGATIONSPLITVIEW_SHOW_CONTENT :: "show-content"
PROP_NAVIGATIONSPLITVIEW_SIDEBAR :: "sidebar"
PROP_NAVIGATIONSPLITVIEW_SIDEBAR_POSITION :: "sidebar-position"
PROP_NAVIGATIONSPLITVIEW_SIDEBAR_WIDTH_FRACTION :: "sidebar-width-fraction"
PROP_NAVIGATIONSPLITVIEW_SIDEBAR_WIDTH_UNIT :: "sidebar-width-unit"
PROP_NAVIGATIONVIEW_ANIMATE_TRANSITIONS :: "animate-transitions"
PROP_NAVIGATIONVIEW_HHOMOGENEOUS :: "hhomogeneous"
PROP_NAVIGATIONVIEW_NAVIGATION_STACK :: "navigation-stack"
PROP_NAVIGATIONVIEW_POP_ON_ESCAPE :: "pop-on-escape"
PROP_NAVIGATIONVIEW_VHOMOGENEOUS :: "vhomogeneous"
PROP_NAVIGATIONVIEW_VISIBLE_PAGE :: "visible-page"
PROP_NAVIGATIONVIEW_VISIBLE_PAGE_TAG :: "visible-page-tag"
PROP_OVERLAYSPLITVIEW_COLLAPSED :: "collapsed"
PROP_OVERLAYSPLITVIEW_CONTENT :: "content"
PROP_OVERLAYSPLITVIEW_ENABLE_HIDE_GESTURE :: "enable-hide-gesture"
PROP_OVERLAYSPLITVIEW_ENABLE_SHOW_GESTURE :: "enable-show-gesture"
PROP_OVERLAYSPLITVIEW_MAX_SIDEBAR_WIDTH :: "max-sidebar-width"
PROP_OVERLAYSPLITVIEW_MIN_SIDEBAR_WIDTH :: "min-sidebar-width"
PROP_OVERLAYSPLITVIEW_PIN_SIDEBAR :: "pin-sidebar"
PROP_OVERLAYSPLITVIEW_SHOW_SIDEBAR :: "show-sidebar"
PROP_OVERLAYSPLITVIEW_SIDEBAR :: "sidebar"
PROP_OVERLAYSPLITVIEW_SIDEBAR_POSITION :: "sidebar-position"
PROP_OVERLAYSPLITVIEW_SIDEBAR_WIDTH_FRACTION :: "sidebar-width-fraction"
PROP_OVERLAYSPLITVIEW_SIDEBAR_WIDTH_UNIT :: "sidebar-width-unit"
PROP_PREFERENCESDIALOG_SEARCH_ENABLED :: "search-enabled"
PROP_PREFERENCESDIALOG_VISIBLE_PAGE :: "visible-page"
PROP_PREFERENCESDIALOG_VISIBLE_PAGE_NAME :: "visible-page-name"
PROP_PREFERENCESGROUP_DESCRIPTION :: "description"
PROP_PREFERENCESGROUP_HEADER_SUFFIX :: "header-suffix"
PROP_PREFERENCESGROUP_SEPARATE_ROWS :: "separate-rows"
PROP_PREFERENCESGROUP_TITLE :: "title"
PROP_PREFERENCESPAGE_BANNER :: "banner"
PROP_PREFERENCESPAGE_DESCRIPTION :: "description"
PROP_PREFERENCESPAGE_DESCRIPTION_CENTERED :: "description-centered"
PROP_PREFERENCESPAGE_ICON_NAME :: "icon-name"
PROP_PREFERENCESPAGE_NAME :: "name"
PROP_PREFERENCESPAGE_TITLE :: "title"
PROP_PREFERENCESPAGE_USE_UNDERLINE :: "use-underline"
PROP_PREFERENCESROW_TITLE :: "title"
PROP_PREFERENCESROW_TITLE_SELECTABLE :: "title-selectable"
PROP_PREFERENCESROW_USE_MARKUP :: "use-markup"
PROP_PREFERENCESROW_USE_UNDERLINE :: "use-underline"
PROP_PREFERENCESWINDOW_CAN_NAVIGATE_BACK :: "can-navigate-back"
PROP_PREFERENCESWINDOW_SEARCH_ENABLED :: "search-enabled"
PROP_PREFERENCESWINDOW_VISIBLE_PAGE :: "visible-page"
PROP_PREFERENCESWINDOW_VISIBLE_PAGE_NAME :: "visible-page-name"
PROP_PROPERTYANIMATIONTARGET_OBJECT :: "object"
PROP_PROPERTYANIMATIONTARGET_PSPEC :: "pspec"
PROP_SHORTCUTLABEL_ACCELERATOR :: "accelerator"
PROP_SHORTCUTLABEL_DISABLED_TEXT :: "disabled-text"
PROP_SHORTCUTSITEM_ACCELERATOR :: "accelerator"
PROP_SHORTCUTSITEM_ACTION_NAME :: "action-name"
PROP_SHORTCUTSITEM_DIRECTION :: "direction"
PROP_SHORTCUTSITEM_SUBTITLE :: "subtitle"
PROP_SHORTCUTSITEM_TITLE :: "title"
PROP_SHORTCUTSSECTION_ITEM_TYPE :: "item-type"
PROP_SHORTCUTSSECTION_N_ITEMS :: "n-items"
PROP_SHORTCUTSSECTION_TITLE :: "title"
PROP_SIDEBAR_DROP_PRELOAD :: "drop-preload"
PROP_SIDEBAR_FILTER :: "filter"
PROP_SIDEBAR_ITEMS :: "items"
PROP_SIDEBAR_MENU_MODEL :: "menu-model"
PROP_SIDEBAR_MODE :: "mode"
PROP_SIDEBAR_PLACEHOLDER :: "placeholder"
PROP_SIDEBAR_PREFIX :: "prefix"
PROP_SIDEBAR_SECTIONS :: "sections"
PROP_SIDEBAR_SELECTED :: "selected"
PROP_SIDEBAR_SELECTED_ITEM :: "selected-item"
PROP_SIDEBAR_SUFFIX :: "suffix"
PROP_SIDEBARITEM_DRAG_MOTION_ACTIVATE :: "drag-motion-activate"
PROP_SIDEBARITEM_ENABLED :: "enabled"
PROP_SIDEBARITEM_ICON_NAME :: "icon-name"
PROP_SIDEBARITEM_ICON_PAINTABLE :: "icon-paintable"
PROP_SIDEBARITEM_PREFIX :: "prefix"
PROP_SIDEBARITEM_SECTION :: "section"
PROP_SIDEBARITEM_SUBTITLE :: "subtitle"
PROP_SIDEBARITEM_SUFFIX :: "suffix"
PROP_SIDEBARITEM_TITLE :: "title"
PROP_SIDEBARITEM_TOOLTIP :: "tooltip"
PROP_SIDEBARITEM_USE_UNDERLINE :: "use-underline"
PROP_SIDEBARITEM_VISIBLE :: "visible"
PROP_SIDEBARSECTION_ITEMS :: "items"
PROP_SIDEBARSECTION_MENU_MODEL :: "menu-model"
PROP_SIDEBARSECTION_SIDEBAR :: "sidebar"
PROP_SIDEBARSECTION_SUFFIX :: "suffix"
PROP_SIDEBARSECTION_TITLE :: "title"
PROP_SPINROW_ADJUSTMENT :: "adjustment"
PROP_SPINROW_CLIMB_RATE :: "climb-rate"
PROP_SPINROW_DIGITS :: "digits"
PROP_SPINROW_NUMERIC :: "numeric"
PROP_SPINROW_SNAP_TO_TICKS :: "snap-to-ticks"
PROP_SPINROW_UPDATE_POLICY :: "update-policy"
PROP_SPINROW_VALUE :: "value"
PROP_SPINROW_WRAP :: "wrap"
PROP_SPINNERPAINTABLE_WIDGET :: "widget"
PROP_SPLITBUTTON_CAN_SHRINK :: "can-shrink"
PROP_SPLITBUTTON_CHILD :: "child"
PROP_SPLITBUTTON_DIRECTION :: "direction"
PROP_SPLITBUTTON_DROPDOWN_TOOLTIP :: "dropdown-tooltip"
PROP_SPLITBUTTON_ICON_NAME :: "icon-name"
PROP_SPLITBUTTON_LABEL :: "label"
PROP_SPLITBUTTON_MENU_MODEL :: "menu-model"
PROP_SPLITBUTTON_POPOVER :: "popover"
PROP_SPLITBUTTON_USE_UNDERLINE :: "use-underline"
PROP_SPRINGANIMATION_CLAMP :: "clamp"
PROP_SPRINGANIMATION_EPSILON :: "epsilon"
PROP_SPRINGANIMATION_ESTIMATED_DURATION :: "estimated-duration"
PROP_SPRINGANIMATION_INITIAL_VELOCITY :: "initial-velocity"
PROP_SPRINGANIMATION_SPRING_PARAMS :: "spring-params"
PROP_SPRINGANIMATION_VALUE_FROM :: "value-from"
PROP_SPRINGANIMATION_VALUE_TO :: "value-to"
PROP_SPRINGANIMATION_VELOCITY :: "velocity"
PROP_SQUEEZER_ALLOW_NONE :: "allow-none"
PROP_SQUEEZER_HOMOGENEOUS :: "homogeneous"
PROP_SQUEEZER_INTERPOLATE_SIZE :: "interpolate-size"
PROP_SQUEEZER_PAGES :: "pages"
PROP_SQUEEZER_SWITCH_THRESHOLD_POLICY :: "switch-threshold-policy"
PROP_SQUEEZER_TRANSITION_DURATION :: "transition-duration"
PROP_SQUEEZER_TRANSITION_RUNNING :: "transition-running"
PROP_SQUEEZER_TRANSITION_TYPE :: "transition-type"
PROP_SQUEEZER_VISIBLE_CHILD :: "visible-child"
PROP_SQUEEZER_XALIGN :: "xalign"
PROP_SQUEEZER_YALIGN :: "yalign"
PROP_SQUEEZERPAGE_CHILD :: "child"
PROP_SQUEEZERPAGE_ENABLED :: "enabled"
PROP_STATUSPAGE_CHILD :: "child"
PROP_STATUSPAGE_DESCRIPTION :: "description"
PROP_STATUSPAGE_ICON_NAME :: "icon-name"
PROP_STATUSPAGE_PAINTABLE :: "paintable"
PROP_STATUSPAGE_TITLE :: "title"
PROP_STYLEMANAGER_ACCENT_COLOR :: "accent-color"
PROP_STYLEMANAGER_ACCENT_COLOR_RGBA :: "accent-color-rgba"
PROP_STYLEMANAGER_COLOR_SCHEME :: "color-scheme"
PROP_STYLEMANAGER_DARK :: "dark"
PROP_STYLEMANAGER_DISPLAY :: "display"
PROP_STYLEMANAGER_DOCUMENT_FONT_NAME :: "document-font-name"
PROP_STYLEMANAGER_HIGH_CONTRAST :: "high-contrast"
PROP_STYLEMANAGER_MONOSPACE_FONT_NAME :: "monospace-font-name"
PROP_STYLEMANAGER_SYSTEM_SUPPORTS_ACCENT_COLORS :: "system-supports-accent-colors"
PROP_STYLEMANAGER_SYSTEM_SUPPORTS_COLOR_SCHEMES :: "system-supports-color-schemes"
PROP_SWIPETRACKER_ALLOW_LONG_SWIPES :: "allow-long-swipes"
PROP_SWIPETRACKER_ALLOW_MOUSE_DRAG :: "allow-mouse-drag"
PROP_SWIPETRACKER_ALLOW_WINDOW_HANDLE :: "allow-window-handle"
PROP_SWIPETRACKER_ENABLED :: "enabled"
PROP_SWIPETRACKER_LOWER_OVERSHOOT :: "lower-overshoot"
PROP_SWIPETRACKER_REVERSED :: "reversed"
PROP_SWIPETRACKER_SWIPEABLE :: "swipeable"
PROP_SWIPETRACKER_UPPER_OVERSHOOT :: "upper-overshoot"
PROP_SWITCHROW_ACTIVE :: "active"
PROP_TABBAR_AUTOHIDE :: "autohide"
PROP_TABBAR_END_ACTION_WIDGET :: "end-action-widget"
PROP_TABBAR_EXPAND_TABS :: "expand-tabs"
PROP_TABBAR_EXTRA_DRAG_PREFERRED_ACTION :: "extra-drag-preferred-action"
PROP_TABBAR_EXTRA_DRAG_PRELOAD :: "extra-drag-preload"
PROP_TABBAR_INVERTED :: "inverted"
PROP_TABBAR_IS_OVERFLOWING :: "is-overflowing"
PROP_TABBAR_START_ACTION_WIDGET :: "start-action-widget"
PROP_TABBAR_TABS_REVEALED :: "tabs-revealed"
PROP_TABBAR_VIEW :: "view"
PROP_TABBUTTON_VIEW :: "view"
PROP_TABOVERVIEW_CHILD :: "child"
PROP_TABOVERVIEW_ENABLE_NEW_TAB :: "enable-new-tab"
PROP_TABOVERVIEW_ENABLE_SEARCH :: "enable-search"
PROP_TABOVERVIEW_EXTRA_DRAG_PREFERRED_ACTION :: "extra-drag-preferred-action"
PROP_TABOVERVIEW_EXTRA_DRAG_PRELOAD :: "extra-drag-preload"
PROP_TABOVERVIEW_INVERTED :: "inverted"
PROP_TABOVERVIEW_OPEN :: "open"
PROP_TABOVERVIEW_SEARCH_ACTIVE :: "search-active"
PROP_TABOVERVIEW_SECONDARY_MENU :: "secondary-menu"
PROP_TABOVERVIEW_SHOW_END_TITLE_BUTTONS :: "show-end-title-buttons"
PROP_TABOVERVIEW_SHOW_START_TITLE_BUTTONS :: "show-start-title-buttons"
PROP_TABOVERVIEW_VIEW :: "view"
PROP_TABPAGE_CHILD :: "child"
PROP_TABPAGE_ICON :: "icon"
PROP_TABPAGE_INDICATOR_ACTIVATABLE :: "indicator-activatable"
PROP_TABPAGE_INDICATOR_ICON :: "indicator-icon"
PROP_TABPAGE_INDICATOR_TOOLTIP :: "indicator-tooltip"
PROP_TABPAGE_KEYWORD :: "keyword"
PROP_TABPAGE_LIVE_THUMBNAIL :: "live-thumbnail"
PROP_TABPAGE_LOADING :: "loading"
PROP_TABPAGE_NEEDS_ATTENTION :: "needs-attention"
PROP_TABPAGE_PARENT :: "parent"
PROP_TABPAGE_PINNED :: "pinned"
PROP_TABPAGE_SELECTED :: "selected"
PROP_TABPAGE_THUMBNAIL_XALIGN :: "thumbnail-xalign"
PROP_TABPAGE_THUMBNAIL_YALIGN :: "thumbnail-yalign"
PROP_TABPAGE_TITLE :: "title"
PROP_TABPAGE_TOOLTIP :: "tooltip"
PROP_TABVIEW_DEFAULT_ICON :: "default-icon"
PROP_TABVIEW_IS_TRANSFERRING_PAGE :: "is-transferring-page"
PROP_TABVIEW_MENU_MODEL :: "menu-model"
PROP_TABVIEW_N_PAGES :: "n-pages"
PROP_TABVIEW_N_PINNED_PAGES :: "n-pinned-pages"
PROP_TABVIEW_PAGES :: "pages"
PROP_TABVIEW_SELECTED_PAGE :: "selected-page"
PROP_TABVIEW_SHORTCUTS :: "shortcuts"
PROP_TIMEDANIMATION_ALTERNATE :: "alternate"
PROP_TIMEDANIMATION_DURATION :: "duration"
PROP_TIMEDANIMATION_EASING :: "easing"
PROP_TIMEDANIMATION_REPEAT_COUNT :: "repeat-count"
PROP_TIMEDANIMATION_REVERSE :: "reverse"
PROP_TIMEDANIMATION_VALUE_FROM :: "value-from"
PROP_TIMEDANIMATION_VALUE_TO :: "value-to"
PROP_TOAST_ACTION_NAME :: "action-name"
PROP_TOAST_ACTION_TARGET :: "action-target"
PROP_TOAST_BUTTON_LABEL :: "button-label"
PROP_TOAST_CUSTOM_TITLE :: "custom-title"
PROP_TOAST_PRIORITY :: "priority"
PROP_TOAST_TIMEOUT :: "timeout"
PROP_TOAST_TITLE :: "title"
PROP_TOAST_USE_MARKUP :: "use-markup"
PROP_TOASTOVERLAY_CHILD :: "child"
PROP_TOGGLE_CHILD :: "child"
PROP_TOGGLE_DESCRIPTION :: "description"
PROP_TOGGLE_ENABLED :: "enabled"
PROP_TOGGLE_ICON_NAME :: "icon-name"
PROP_TOGGLE_LABEL :: "label"
PROP_TOGGLE_NAME :: "name"
PROP_TOGGLE_TOOLTIP :: "tooltip"
PROP_TOGGLE_USE_UNDERLINE :: "use-underline"
PROP_TOGGLEGROUP_ACTIVE :: "active"
PROP_TOGGLEGROUP_ACTIVE_NAME :: "active-name"
PROP_TOGGLEGROUP_CAN_SHRINK :: "can-shrink"
PROP_TOGGLEGROUP_HOMOGENEOUS :: "homogeneous"
PROP_TOGGLEGROUP_N_TOGGLES :: "n-toggles"
PROP_TOGGLEGROUP_TOGGLES :: "toggles"
PROP_TOOLBARVIEW_BOTTOM_BAR_HEIGHT :: "bottom-bar-height"
PROP_TOOLBARVIEW_BOTTOM_BAR_STYLE :: "bottom-bar-style"
PROP_TOOLBARVIEW_CONTENT :: "content"
PROP_TOOLBARVIEW_EXTEND_CONTENT_TO_BOTTOM_EDGE :: "extend-content-to-bottom-edge"
PROP_TOOLBARVIEW_EXTEND_CONTENT_TO_TOP_EDGE :: "extend-content-to-top-edge"
PROP_TOOLBARVIEW_REVEAL_BOTTOM_BARS :: "reveal-bottom-bars"
PROP_TOOLBARVIEW_REVEAL_TOP_BARS :: "reveal-top-bars"
PROP_TOOLBARVIEW_TOP_BAR_HEIGHT :: "top-bar-height"
PROP_TOOLBARVIEW_TOP_BAR_STYLE :: "top-bar-style"
PROP_VIEWSTACK_ENABLE_TRANSITIONS :: "enable-transitions"
PROP_VIEWSTACK_HHOMOGENEOUS :: "hhomogeneous"
PROP_VIEWSTACK_PAGES :: "pages"
PROP_VIEWSTACK_TRANSITION_DURATION :: "transition-duration"
PROP_VIEWSTACK_TRANSITION_RUNNING :: "transition-running"
PROP_VIEWSTACK_VHOMOGENEOUS :: "vhomogeneous"
PROP_VIEWSTACK_VISIBLE_CHILD :: "visible-child"
PROP_VIEWSTACK_VISIBLE_CHILD_NAME :: "visible-child-name"
PROP_VIEWSTACKPAGE_BADGE_NUMBER :: "badge-number"
PROP_VIEWSTACKPAGE_CHILD :: "child"
PROP_VIEWSTACKPAGE_ICON_NAME :: "icon-name"
PROP_VIEWSTACKPAGE_NAME :: "name"
PROP_VIEWSTACKPAGE_NEEDS_ATTENTION :: "needs-attention"
PROP_VIEWSTACKPAGE_SECTION_TITLE :: "section-title"
PROP_VIEWSTACKPAGE_STARTS_SECTION :: "starts-section"
PROP_VIEWSTACKPAGE_TITLE :: "title"
PROP_VIEWSTACKPAGE_USE_UNDERLINE :: "use-underline"
PROP_VIEWSTACKPAGE_VISIBLE :: "visible"
PROP_VIEWSTACKPAGES_ITEM_TYPE :: "item-type"
PROP_VIEWSTACKPAGES_N_ITEMS :: "n-items"
PROP_VIEWSTACKPAGES_SELECTED_PAGE :: "selected-page"
PROP_VIEWSWITCHER_POLICY :: "policy"
PROP_VIEWSWITCHER_STACK :: "stack"
PROP_VIEWSWITCHERBAR_REVEAL :: "reveal"
PROP_VIEWSWITCHERBAR_STACK :: "stack"
PROP_VIEWSWITCHERSIDEBAR_FILTER :: "filter"
PROP_VIEWSWITCHERSIDEBAR_MODE :: "mode"
PROP_VIEWSWITCHERSIDEBAR_PLACEHOLDER :: "placeholder"
PROP_VIEWSWITCHERSIDEBAR_PREFIX :: "prefix"
PROP_VIEWSWITCHERSIDEBAR_STACK :: "stack"
PROP_VIEWSWITCHERSIDEBAR_SUFFIX :: "suffix"
PROP_VIEWSWITCHERTITLE_STACK :: "stack"
PROP_VIEWSWITCHERTITLE_SUBTITLE :: "subtitle"
PROP_VIEWSWITCHERTITLE_TITLE :: "title"
PROP_VIEWSWITCHERTITLE_TITLE_VISIBLE :: "title-visible"
PROP_VIEWSWITCHERTITLE_VIEW_SWITCHER_ENABLED :: "view-switcher-enabled"
PROP_WINDOW_ADAPTIVE_PREVIEW :: "adaptive-preview"
PROP_WINDOW_CONTENT :: "content"
PROP_WINDOW_CURRENT_BREAKPOINT :: "current-breakpoint"
PROP_WINDOW_DIALOGS :: "dialogs"
PROP_WINDOW_VISIBLE_DIALOG :: "visible-dialog"
PROP_WINDOWTITLE_SUBTITLE :: "subtitle"
PROP_WINDOWTITLE_TITLE :: "title"
PROP_WRAPBOX_ALIGN :: "align"
PROP_WRAPBOX_CHILD_SPACING :: "child-spacing"
PROP_WRAPBOX_CHILD_SPACING_UNIT :: "child-spacing-unit"
PROP_WRAPBOX_JUSTIFY :: "justify"
PROP_WRAPBOX_JUSTIFY_LAST_LINE :: "justify-last-line"
PROP_WRAPBOX_LINE_HOMOGENEOUS :: "line-homogeneous"
PROP_WRAPBOX_LINE_SPACING :: "line-spacing"
PROP_WRAPBOX_LINE_SPACING_UNIT :: "line-spacing-unit"
PROP_WRAPBOX_NATURAL_LINE_LENGTH :: "natural-line-length"
PROP_WRAPBOX_NATURAL_LINE_LENGTH_UNIT :: "natural-line-length-unit"
PROP_WRAPBOX_PACK_DIRECTION :: "pack-direction"
PROP_WRAPBOX_WRAP_POLICY :: "wrap-policy"
PROP_WRAPBOX_WRAP_REVERSE :: "wrap-reverse"
PROP_WRAPLAYOUT_ALIGN :: "align"
PROP_WRAPLAYOUT_CHILD_SPACING :: "child-spacing"
PROP_WRAPLAYOUT_CHILD_SPACING_UNIT :: "child-spacing-unit"
PROP_WRAPLAYOUT_JUSTIFY :: "justify"
PROP_WRAPLAYOUT_JUSTIFY_LAST_LINE :: "justify-last-line"
PROP_WRAPLAYOUT_LINE_HOMOGENEOUS :: "line-homogeneous"
PROP_WRAPLAYOUT_LINE_SPACING :: "line-spacing"
PROP_WRAPLAYOUT_LINE_SPACING_UNIT :: "line-spacing-unit"
PROP_WRAPLAYOUT_NATURAL_LINE_LENGTH :: "natural-line-length"
PROP_WRAPLAYOUT_NATURAL_LINE_LENGTH_UNIT :: "natural-line-length-unit"
PROP_WRAPLAYOUT_PACK_DIRECTION :: "pack-direction"
PROP_WRAPLAYOUT_WRAP_POLICY :: "wrap-policy"
PROP_WRAPLAYOUT_WRAP_REVERSE :: "wrap-reverse"
as_about_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^AboutDialog {return gobject.type_cast(AboutDialog, instance, about_dialog_get_type)}
as_about_window :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^AboutWindow {return gobject.type_cast(AboutWindow, instance, about_window_get_type)}
as_action_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ActionRow {return gobject.type_cast(ActionRow, instance, action_row_get_type)}
as_alert_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^AlertDialog {return gobject.type_cast(AlertDialog, instance, alert_dialog_get_type)}
as_animation :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Animation {return gobject.type_cast(Animation, instance, animation_get_type)}
as_animation_target :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^AnimationTarget {return gobject.type_cast(
		AnimationTarget,
		instance,
		animation_target_get_type,
	)}
as_application :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Application {return gobject.type_cast(Application, instance, application_get_type)}
as_application_window :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ApplicationWindow {return gobject.type_cast(
		ApplicationWindow,
		instance,
		application_window_get_type,
	)}
as_avatar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Avatar {return gobject.type_cast(Avatar, instance, avatar_get_type)}
as_banner :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Banner {return gobject.type_cast(Banner, instance, banner_get_type)}
as_bin :: #force_inline proc "contextless" (instance: rawptr) -> ^Bin {return gobject.type_cast(
		Bin,
		instance,
		bin_get_type,
	)}
as_bottom_sheet :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BottomSheet {return gobject.type_cast(BottomSheet, instance, bottom_sheet_get_type)}
as_breakpoint :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Breakpoint {return gobject.type_cast(Breakpoint, instance, breakpoint_get_type)}
as_breakpoint_bin :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^BreakpointBin {return gobject.type_cast(BreakpointBin, instance, breakpoint_bin_get_type)}
as_button_content :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ButtonContent {return gobject.type_cast(ButtonContent, instance, button_content_get_type)}
as_button_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ButtonRow {return gobject.type_cast(ButtonRow, instance, button_row_get_type)}
as_callback_animation_target :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CallbackAnimationTarget {return gobject.type_cast(
		CallbackAnimationTarget,
		instance,
		callback_animation_target_get_type,
	)}
as_carousel :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Carousel {return gobject.type_cast(Carousel, instance, carousel_get_type)}
as_carousel_indicator_dots :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CarouselIndicatorDots {return gobject.type_cast(
		CarouselIndicatorDots,
		instance,
		carousel_indicator_dots_get_type,
	)}
as_carousel_indicator_lines :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CarouselIndicatorLines {return gobject.type_cast(
		CarouselIndicatorLines,
		instance,
		carousel_indicator_lines_get_type,
	)}
as_clamp :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Clamp {return gobject.type_cast(Clamp, instance, clamp_get_type)}
as_clamp_layout :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ClampLayout {return gobject.type_cast(ClampLayout, instance, clamp_layout_get_type)}
as_clamp_scrollable :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ClampScrollable {return gobject.type_cast(
		ClampScrollable,
		instance,
		clamp_scrollable_get_type,
	)}
as_combo_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ComboRow {return gobject.type_cast(ComboRow, instance, combo_row_get_type)}
as_css_class_binding :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^CssClassBinding {return gobject.type_cast(
		CssClassBinding,
		instance,
		css_class_binding_get_type,
	)}
as_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Dialog {return gobject.type_cast(Dialog, instance, dialog_get_type)}
as_entry_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^EntryRow {return gobject.type_cast(EntryRow, instance, entry_row_get_type)}
as_enum_list_item :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^EnumListItem {return gobject.type_cast(EnumListItem, instance, enum_list_item_get_type)}
as_enum_list_model :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^EnumListModel {return gobject.type_cast(EnumListModel, instance, enum_list_model_get_type)}
as_expander_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ExpanderRow {return gobject.type_cast(ExpanderRow, instance, expander_row_get_type)}
as_flap :: #force_inline proc "contextless" (instance: rawptr) -> ^Flap {return gobject.type_cast(
		Flap,
		instance,
		flap_get_type,
	)}
as_header_bar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^HeaderBar {return gobject.type_cast(HeaderBar, instance, header_bar_get_type)}
as_inline_view_switcher :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^InlineViewSwitcher {return gobject.type_cast(
		InlineViewSwitcher,
		instance,
		inline_view_switcher_get_type,
	)}
as_layout :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Layout {return gobject.type_cast(Layout, instance, layout_get_type)}
as_layout_slot :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^LayoutSlot {return gobject.type_cast(LayoutSlot, instance, layout_slot_get_type)}
as_leaflet :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Leaflet {return gobject.type_cast(Leaflet, instance, leaflet_get_type)}
as_leaflet_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^LeafletPage {return gobject.type_cast(LeafletPage, instance, leaflet_page_get_type)}
as_message_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MessageDialog {return gobject.type_cast(MessageDialog, instance, message_dialog_get_type)}
as_multi_layout_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^MultiLayoutView {return gobject.type_cast(
		MultiLayoutView,
		instance,
		multi_layout_view_get_type,
	)}
as_navigation_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^NavigationPage {return gobject.type_cast(NavigationPage, instance, navigation_page_get_type)}
as_navigation_split_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^NavigationSplitView {return gobject.type_cast(
		NavigationSplitView,
		instance,
		navigation_split_view_get_type,
	)}
as_navigation_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^NavigationView {return gobject.type_cast(NavigationView, instance, navigation_view_get_type)}
as_none_animation_target :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^NoneAnimationTarget {return gobject.type_cast(
		NoneAnimationTarget,
		instance,
		none_animation_target_get_type,
	)}
as_overlay_split_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^OverlaySplitView {return gobject.type_cast(
		OverlaySplitView,
		instance,
		overlay_split_view_get_type,
	)}
as_password_entry_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PasswordEntryRow {return gobject.type_cast(
		PasswordEntryRow,
		instance,
		password_entry_row_get_type,
	)}
as_preferences_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PreferencesDialog {return gobject.type_cast(
		PreferencesDialog,
		instance,
		preferences_dialog_get_type,
	)}
as_preferences_group :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PreferencesGroup {return gobject.type_cast(
		PreferencesGroup,
		instance,
		preferences_group_get_type,
	)}
as_preferences_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PreferencesPage {return gobject.type_cast(
		PreferencesPage,
		instance,
		preferences_page_get_type,
	)}
as_preferences_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PreferencesRow {return gobject.type_cast(PreferencesRow, instance, preferences_row_get_type)}
as_preferences_window :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PreferencesWindow {return gobject.type_cast(
		PreferencesWindow,
		instance,
		preferences_window_get_type,
	)}
as_property_animation_target :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^PropertyAnimationTarget {return gobject.type_cast(
		PropertyAnimationTarget,
		instance,
		property_animation_target_get_type,
	)}
as_shortcut_label :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ShortcutLabel {return gobject.type_cast(ShortcutLabel, instance, shortcut_label_get_type)}
as_shortcuts_dialog :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ShortcutsDialog {return gobject.type_cast(
		ShortcutsDialog,
		instance,
		shortcuts_dialog_get_type,
	)}
as_shortcuts_item :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ShortcutsItem {return gobject.type_cast(ShortcutsItem, instance, shortcuts_item_get_type)}
as_shortcuts_section :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ShortcutsSection {return gobject.type_cast(
		ShortcutsSection,
		instance,
		shortcuts_section_get_type,
	)}
as_sidebar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Sidebar {return gobject.type_cast(Sidebar, instance, sidebar_get_type)}
as_sidebar_item :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SidebarItem {return gobject.type_cast(SidebarItem, instance, sidebar_item_get_type)}
as_sidebar_section :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SidebarSection {return gobject.type_cast(SidebarSection, instance, sidebar_section_get_type)}
as_spin_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SpinRow {return gobject.type_cast(SpinRow, instance, spin_row_get_type)}
as_spinner :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Spinner {return gobject.type_cast(Spinner, instance, spinner_get_type)}
as_spinner_paintable :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SpinnerPaintable {return gobject.type_cast(
		SpinnerPaintable,
		instance,
		spinner_paintable_get_type,
	)}
as_split_button :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SplitButton {return gobject.type_cast(SplitButton, instance, split_button_get_type)}
as_spring_animation :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SpringAnimation {return gobject.type_cast(
		SpringAnimation,
		instance,
		spring_animation_get_type,
	)}
as_squeezer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Squeezer {return gobject.type_cast(Squeezer, instance, squeezer_get_type)}
as_squeezer_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SqueezerPage {return gobject.type_cast(SqueezerPage, instance, squeezer_page_get_type)}
as_status_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^StatusPage {return gobject.type_cast(StatusPage, instance, status_page_get_type)}
as_style_manager :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^StyleManager {return gobject.type_cast(StyleManager, instance, style_manager_get_type)}
as_swipe_tracker :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SwipeTracker {return gobject.type_cast(SwipeTracker, instance, swipe_tracker_get_type)}
as_switch_row :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^SwitchRow {return gobject.type_cast(SwitchRow, instance, switch_row_get_type)}
as_tab_bar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TabBar {return gobject.type_cast(TabBar, instance, tab_bar_get_type)}
as_tab_button :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TabButton {return gobject.type_cast(TabButton, instance, tab_button_get_type)}
as_tab_overview :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TabOverview {return gobject.type_cast(TabOverview, instance, tab_overview_get_type)}
as_tab_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TabPage {return gobject.type_cast(TabPage, instance, tab_page_get_type)}
as_tab_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TabView {return gobject.type_cast(TabView, instance, tab_view_get_type)}
as_timed_animation :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^TimedAnimation {return gobject.type_cast(TimedAnimation, instance, timed_animation_get_type)}
as_toast :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Toast {return gobject.type_cast(Toast, instance, toast_get_type)}
as_toast_overlay :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ToastOverlay {return gobject.type_cast(ToastOverlay, instance, toast_overlay_get_type)}
as_toggle :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Toggle {return gobject.type_cast(Toggle, instance, toggle_get_type)}
as_toggle_group :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ToggleGroup {return gobject.type_cast(ToggleGroup, instance, toggle_group_get_type)}
as_toolbar_view :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ToolbarView {return gobject.type_cast(ToolbarView, instance, toolbar_view_get_type)}
as_view_stack :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewStack {return gobject.type_cast(ViewStack, instance, view_stack_get_type)}
as_view_stack_page :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewStackPage {return gobject.type_cast(ViewStackPage, instance, view_stack_page_get_type)}
as_view_stack_pages :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewStackPages {return gobject.type_cast(
		ViewStackPages,
		instance,
		view_stack_pages_get_type,
	)}
as_view_switcher :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewSwitcher {return gobject.type_cast(ViewSwitcher, instance, view_switcher_get_type)}
as_view_switcher_bar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewSwitcherBar {return gobject.type_cast(
		ViewSwitcherBar,
		instance,
		view_switcher_bar_get_type,
	)}
as_view_switcher_sidebar :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewSwitcherSidebar {return gobject.type_cast(
		ViewSwitcherSidebar,
		instance,
		view_switcher_sidebar_get_type,
	)}
as_view_switcher_title :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^ViewSwitcherTitle {return gobject.type_cast(
		ViewSwitcherTitle,
		instance,
		view_switcher_title_get_type,
	)}
as_window :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Window {return gobject.type_cast(Window, instance, window_get_type)}
as_window_title :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^WindowTitle {return gobject.type_cast(WindowTitle, instance, window_title_get_type)}
as_wrap_box :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^WrapBox {return gobject.type_cast(WrapBox, instance, wrap_box_get_type)}
as_wrap_layout :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^WrapLayout {return gobject.type_cast(WrapLayout, instance, wrap_layout_get_type)}
as_swipeable :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Swipeable {return gobject.type_cast(Swipeable, instance, swipeable_get_type)}
