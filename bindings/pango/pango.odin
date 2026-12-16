package pango

import glib "../glib"
import gobject "../gobject"
import harfbuzz "../harfbuzz"
import "core:c"

// A `PangoGlyph` represents a single glyph in the output form of a string.
Glyph :: u32

// The `PangoGlyphUnit` type is used to store dimensions within
// Pango.
//
// Dimensions are stored in 1/PANGO_SCALE of a device unit.
// (A device unit might be a pixel for screen display, or
// a point on a printer.) PANGO_SCALE is currently 1024, and
// may change in the future (unlikely though), but you should not
// depend on its exact value.
//
// The PANGO_PIXELS() macro can be used to convert from glyph units
// into device units with correct rounding.
GlyphUnit :: i32

// A `PangoLayoutRun` represents a single run within a `PangoLayoutLine`.
//
// It is simply an alternate name for [struct@Pango.GlyphItem].
// See the [struct@Pango.GlyphItem] docs for details on the fields.
LayoutRun :: GlyphItem

// `PangoAlignment` describes how to align the lines of a `PangoLayout`
// within the available space.
//
// If the `PangoLayout` is set to justify using [method@Pango.Layout.set_justify],
// this only affects partial lines.
//
// See [method@Pango.Layout.set_auto_dir] for how text direction affects
// the interpretation of `PangoAlignment` values.
Alignment :: enum c.int {
	// Put all available space on the right
	LEFT   = 0,
	// Center the line within the available space
	CENTER = 1,
	// Put all available space on the left
	RIGHT  = 2,
}

// The `PangoAttrType` distinguishes between different types of attributes.
//
// Along with the predefined values, it is possible to allocate additional
// values for custom attributes using [func@AttrType.register]. The predefined
// values are given below. The type of structure used to store the attribute is
// listed in parentheses after the description.
AttrType :: enum c.int {
	// does not happen
	INVALID              = 0,
	// language ([struct@Pango.AttrLanguage])
	LANGUAGE             = 1,
	// font family name list ([struct@Pango.AttrString])
	FAMILY               = 2,
	// font slant style ([struct@Pango.AttrInt])
	STYLE                = 3,
	// font weight ([struct@Pango.AttrInt])
	WEIGHT               = 4,
	// font variant (normal or small caps) ([struct@Pango.AttrInt])
	VARIANT              = 5,
	// font stretch ([struct@Pango.AttrInt])
	STRETCH              = 6,
	// font size in points scaled by %PANGO_SCALE ([struct@Pango.AttrInt])
	SIZE                 = 7,
	// font description ([struct@Pango.AttrFontDesc])
	FONT_DESC            = 8,
	// foreground color ([struct@Pango.AttrColor])
	FOREGROUND           = 9,
	// background color ([struct@Pango.AttrColor])
	BACKGROUND           = 10,
	// whether the text has an underline ([struct@Pango.AttrInt])
	UNDERLINE            = 11,
	// whether the text is struck-through ([struct@Pango.AttrInt])
	STRIKETHROUGH        = 12,
	// baseline displacement ([struct@Pango.AttrInt])
	RISE                 = 13,
	// shape ([struct@Pango.AttrShape])
	SHAPE                = 14,
	// font size scale factor ([struct@Pango.AttrFloat])
	SCALE                = 15,
	// whether fallback is enabled ([struct@Pango.AttrInt])
	FALLBACK             = 16,
	// letter spacing ([struct@PangoAttrInt])
	LETTER_SPACING       = 17,
	// underline color ([struct@Pango.AttrColor])
	UNDERLINE_COLOR      = 18,
	// strikethrough color ([struct@Pango.AttrColor])
	STRIKETHROUGH_COLOR  = 19,
	// font size in pixels scaled by %PANGO_SCALE ([struct@Pango.AttrInt])
	ABSOLUTE_SIZE        = 20,
	// base text gravity ([struct@Pango.AttrInt])
	GRAVITY              = 21,
	// gravity hint ([struct@Pango.AttrInt])
	GRAVITY_HINT         = 22,
	// OpenType font features ([struct@Pango.AttrFontFeatures]). Since 1.38
	FONT_FEATURES        = 23,
	// foreground alpha ([struct@Pango.AttrInt]). Since 1.38
	FOREGROUND_ALPHA     = 24,
	// background alpha ([struct@Pango.AttrInt]). Since 1.38
	BACKGROUND_ALPHA     = 25,
	// whether breaks are allowed ([struct@Pango.AttrInt]). Since 1.44
	ALLOW_BREAKS         = 26,
	// how to render invisible characters ([struct@Pango.AttrInt]). Since 1.44
	SHOW                 = 27,
	// whether to insert hyphens at intra-word line breaks ([struct@Pango.AttrInt]). Since 1.44
	INSERT_HYPHENS       = 28,
	// whether the text has an overline ([struct@Pango.AttrInt]). Since 1.46
	OVERLINE             = 29,
	// overline color ([struct@Pango.AttrColor]). Since 1.46
	OVERLINE_COLOR       = 30,
	// line height factor ([struct@Pango.AttrFloat]). Since: 1.50
	LINE_HEIGHT          = 31,
	// line height ([struct@Pango.AttrInt]). Since: 1.50
	ABSOLUTE_LINE_HEIGHT = 32,
	TEXT_TRANSFORM       = 33,
	// override segmentation to classify the range of the attribute as a single word ([struct@Pango.AttrInt]). Since 1.50
	WORD                 = 34,
	// override segmentation to classify the range of the attribute as a single sentence ([struct@Pango.AttrInt]). Since 1.50
	SENTENCE             = 35,
	// baseline displacement ([struct@Pango.AttrInt]). Since 1.50
	BASELINE_SHIFT       = 36,
	// font-relative size change ([struct@Pango.AttrInt]). Since 1.50
	FONT_SCALE           = 37,
	// font width ([struct@Pango.AttrInt]). Since: 1.58
	WIDTH                = 38,
}

// An enumeration that affects baseline shifts between runs.
BaselineShift :: enum c.int {
	// Leave the baseline unchanged
	NONE        = 0,
	// Shift the baseline to the superscript position,
	//   relative to the previous run
	SUPERSCRIPT = 1,
	// Shift the baseline to the subscript position,
	//   relative to the previous run
	SUBSCRIPT   = 2,
}

// `PangoBidiType` represents the bidirectional character
// type of a Unicode character.
//
// The values in this enumeration are specified by the
// [Unicode bidirectional algorithm](http://www.unicode.org/reports/tr9/).
BidiType :: enum c.int {
	// Left-to-Right
	L   = 0,
	// Left-to-Right Embedding
	LRE = 1,
	// Left-to-Right Override
	LRO = 2,
	// Right-to-Left
	R   = 3,
	// Right-to-Left Arabic
	AL  = 4,
	// Right-to-Left Embedding
	RLE = 5,
	// Right-to-Left Override
	RLO = 6,
	// Pop Directional Format
	PDF = 7,
	// European Number
	EN  = 8,
	// European Number Separator
	ES  = 9,
	// European Number Terminator
	ET  = 10,
	// Arabic Number
	AN  = 11,
	// Common Number Separator
	CS  = 12,
	// Nonspacing Mark
	NSM = 13,
	// Boundary Neutral
	BN  = 14,
	// Paragraph Separator
	B   = 15,
	// Segment Separator
	S   = 16,
	// Whitespace
	WS  = 17,
	// Other Neutrals
	ON  = 18,
	// Left-to-Right isolate. Since 1.48.6
	LRI = 19,
	// Right-to-Left isolate. Since 1.48.6
	RLI = 20,
	// First strong isolate. Since 1.48.6
	FSI = 21,
	// Pop directional isolate. Since 1.48.6
	PDI = 22,
}

// `PangoCoverageLevel` is used to indicate how well a font can
// represent a particular Unicode character for a particular script.
//
// Since 1.44, only %PANGO_COVERAGE_NONE and %PANGO_COVERAGE_EXACT
// will be returned.
CoverageLevel :: enum c.int {
	// The character is not representable with
	//   the font.
	NONE        = 0,
	// The character is represented in a
	//   way that may be comprehensible but is not the correct
	//   graphical form. For instance, a Hangul character represented
	//   as a a sequence of Jamos, or a Latin transliteration of a
	//   Cyrillic word.
	FALLBACK    = 1,
	// The character is represented as
	//   basically the correct graphical form, but with a stylistic
	//   variant inappropriate for the current script.
	APPROXIMATE = 2,
	// The character is represented as the
	//   correct graphical form.
	EXACT       = 3,
}

// `PangoDirection` represents a direction in the Unicode bidirectional
// algorithm.
//
// Not every value in this enumeration makes sense for every usage of
// `PangoDirection`; for example, the return value of [func@unichar_direction]
// and [func@find_base_dir] cannot be `PANGO_DIRECTION_WEAK_LTR` or
// `PANGO_DIRECTION_WEAK_RTL`, since every character is either neutral
// or has a strong direction; on the other hand `PANGO_DIRECTION_NEUTRAL`
// doesn't make sense to pass to [func@itemize_with_base_dir].
//
// The `PANGO_DIRECTION_TTB_LTR`, `PANGO_DIRECTION_TTB_RTL` values come from
// an earlier interpretation of this enumeration as the writing direction
// of a block of text and are no longer used. See `PangoGravity` for how
// vertical text is handled in Pango.
//
// If you are interested in text direction, you should really use fribidi
// directly. `PangoDirection` is only retained because it is used in some
// public apis.
Direction :: enum c.int {
	// A strong left-to-right direction
	LTR      = 0,
	// A strong right-to-left direction
	RTL      = 1,
	// Deprecated value; treated the
	//   same as `PANGO_DIRECTION_RTL`.
	TTB_LTR  = 2,
	// Deprecated value; treated the
	//   same as `PANGO_DIRECTION_LTR`
	TTB_RTL  = 3,
	// A weak left-to-right direction
	WEAK_LTR = 4,
	// A weak right-to-left direction
	WEAK_RTL = 5,
	// No direction specified
	NEUTRAL  = 6,
}

// `PangoEllipsizeMode` describes what sort of ellipsization
// should be applied to text.
//
// In the ellipsization process characters are removed from the
// text in order to make it fit to a given width and replaced
// with an ellipsis.
EllipsizeMode :: enum c.int {
	// No ellipsization
	NONE   = 0,
	// Omit characters at the start of the text
	START  = 1,
	// Omit characters in the middle of the text
	MIDDLE = 2,
	// Omit characters at the end of the text
	END    = 3,
}

// Specifies whether a font should or should not have color glyphs.
FontColor :: enum c.int {
	// The font should not have color glyphs
	FORBIDDEN = 0,
	// The font should have color glyphs
	REQUIRED  = 1,
	// The font may or may not use color
	DONT_CARE = 2,
}

// An enumeration that affects font sizes for superscript
// and subscript positioning and for (emulated) Small Caps.
FontScale :: enum c.int {
	// Leave the font size unchanged
	NONE        = 0,
	// Change the font to a size suitable for superscripts
	SUPERSCRIPT = 1,
	// Change the font to a size suitable for subscripts
	SUBSCRIPT   = 2,
	// Change the font to a size suitable for Small Caps
	SMALL_CAPS  = 3,
}

// `PangoGravity` represents the orientation of glyphs in a segment
// of text.
//
// This is useful when rendering vertical text layouts. In those situations,
// the layout is rotated using a non-identity [struct@Pango.Matrix], and then
// glyph orientation is controlled using `PangoGravity`.
//
// Not every value in this enumeration makes sense for every usage of
// `PangoGravity`; for example, %PANGO_GRAVITY_AUTO only can be passed to
// [method@Pango.Context.set_base_gravity] and can only be returned by
// [method@Pango.Context.get_base_gravity].
//
// See also: [enum@Pango.GravityHint]
Gravity :: enum c.int {
	// Glyphs stand upright (default) <img align="right" valign="center" src="m-south.png">
	SOUTH = 0,
	// Glyphs are rotated 90 degrees counter-clockwise. <img align="right" valign="center" src="m-east.png">
	EAST  = 1,
	// Glyphs are upside-down. <img align="right" valign="cener" src="m-north.png">
	NORTH = 2,
	// Glyphs are rotated 90 degrees clockwise. <img align="right" valign="center" src="m-west.png">
	WEST  = 3,
	// Gravity is resolved from the context matrix
	AUTO  = 4,
}

// `PangoGravityHint` defines how horizontal scripts should behave in a
// vertical context.
//
// That is, English excerpts in a vertical paragraph for example.
//
// See also [enum@Pango.Gravity]
GravityHint :: enum c.int {
	// scripts will take their natural gravity based
	//   on the base gravity and the script.  This is the default.
	NATURAL = 0,
	// always use the base gravity set, regardless of
	//   the script.
	STRONG  = 1,
	// for scripts not in their natural direction (eg.
	//   Latin in East gravity), choose per-script gravity such that every script
	//   respects the line progression. This means, Latin and Arabic will take
	//   opposite gravities and both flow top-to-bottom for example.
	LINE    = 2,
}

// Errors that can be returned by [func@Pango.Layout.deserialize].
LayoutDeserializeError :: enum c.int {
	// Unspecified error
	INVALID       = 0,
	// A JSon value could not be
	//   interpreted
	INVALID_VALUE = 1,
	// A required JSon member was
	//   not found
	MISSING_VALUE = 2,
}

// The `PangoOverline` enumeration is used to specify whether text
// should be overlined, and if so, the type of line.
Overline :: enum c.int {
	// no overline should be drawn
	NONE   = 0,
	// Draw a single line above the ink
	//   extents of the text being underlined.
	SINGLE = 1,
}

// `PangoRenderPart` defines different items to render for such
// purposes as setting colors.
RenderPart :: enum c.int {
	// the text itself
	FOREGROUND    = 0,
	// the area behind the text
	BACKGROUND    = 1,
	// underlines
	UNDERLINE     = 2,
	// strikethrough lines
	STRIKETHROUGH = 3,
	// overlines
	OVERLINE      = 4,
}

// The `PangoScript` enumeration identifies different writing
// systems.
//
// The values correspond to the names as defined in the Unicode standard. See
// [Unicode Standard Annex 24: Script names](http://www.unicode.org/reports/tr24/)
//
// Note that this enumeration is deprecated and will not be updated to include values
// in newer versions of the Unicode standard. Applications should use the
// [enum@GLib.UnicodeScript] enumeration instead,
// whose values are interchangeable with `PangoScript`.
Script :: enum c.int {
	// a value never returned from pango_script_for_unichar()
	INVALID_CODE          = -1,
	// a character used by multiple different scripts
	COMMON                = 0,
	// a mark glyph that takes its script from the
	// base glyph to which it is attached
	INHERITED             = 1,
	// Arabic
	ARABIC                = 2,
	// Armenian
	ARMENIAN              = 3,
	// Bengali
	BENGALI               = 4,
	// Bopomofo
	BOPOMOFO              = 5,
	// Cherokee
	CHEROKEE              = 6,
	// Coptic
	COPTIC                = 7,
	// Cyrillic
	CYRILLIC              = 8,
	// Deseret
	DESERET               = 9,
	// Devanagari
	DEVANAGARI            = 10,
	// Ethiopic
	ETHIOPIC              = 11,
	// Georgian
	GEORGIAN              = 12,
	// Gothic
	GOTHIC                = 13,
	// Greek
	GREEK                 = 14,
	// Gujarati
	GUJARATI              = 15,
	// Gurmukhi
	GURMUKHI              = 16,
	// Han
	HAN                   = 17,
	// Hangul
	HANGUL                = 18,
	// Hebrew
	HEBREW                = 19,
	// Hiragana
	HIRAGANA              = 20,
	// Kannada
	KANNADA               = 21,
	// Katakana
	KATAKANA              = 22,
	// Khmer
	KHMER                 = 23,
	// Lao
	LAO                   = 24,
	// Latin
	LATIN                 = 25,
	// Malayalam
	MALAYALAM             = 26,
	// Mongolian
	MONGOLIAN             = 27,
	// Myanmar
	MYANMAR               = 28,
	// Ogham
	OGHAM                 = 29,
	// Old Italic
	OLD_ITALIC            = 30,
	// Oriya
	ORIYA                 = 31,
	// Runic
	RUNIC                 = 32,
	// Sinhala
	SINHALA               = 33,
	// Syriac
	SYRIAC                = 34,
	// Tamil
	TAMIL                 = 35,
	// Telugu
	TELUGU                = 36,
	// Thaana
	THAANA                = 37,
	// Thai
	THAI                  = 38,
	// Tibetan
	TIBETAN               = 39,
	// Canadian Aboriginal
	CANADIAN_ABORIGINAL   = 40,
	// Yi
	YI                    = 41,
	// Tagalog
	TAGALOG               = 42,
	// Hanunoo
	HANUNOO               = 43,
	// Buhid
	BUHID                 = 44,
	// Tagbanwa
	TAGBANWA              = 45,
	// Braille
	BRAILLE               = 46,
	// Cypriot
	CYPRIOT               = 47,
	// Limbu
	LIMBU                 = 48,
	// Osmanya
	OSMANYA               = 49,
	// Shavian
	SHAVIAN               = 50,
	// Linear B
	LINEAR_B              = 51,
	// Tai Le
	TAI_LE                = 52,
	// Ugaritic
	UGARITIC              = 53,
	// New Tai Lue. Since 1.10
	NEW_TAI_LUE           = 54,
	// Buginese. Since 1.10
	BUGINESE              = 55,
	// Glagolitic. Since 1.10
	GLAGOLITIC            = 56,
	// Tifinagh. Since 1.10
	TIFINAGH              = 57,
	// Syloti Nagri. Since 1.10
	SYLOTI_NAGRI          = 58,
	// Old Persian. Since 1.10
	OLD_PERSIAN           = 59,
	// Kharoshthi. Since 1.10
	KHAROSHTHI            = 60,
	// an unassigned code point. Since 1.14
	UNKNOWN               = 61,
	// Balinese. Since 1.14
	BALINESE              = 62,
	// Cuneiform. Since 1.14
	CUNEIFORM             = 63,
	// Phoenician. Since 1.14
	PHOENICIAN            = 64,
	// Phags-pa. Since 1.14
	PHAGS_PA              = 65,
	// N'Ko. Since 1.14
	NKO                   = 66,
	// Kayah Li. Since 1.20.1
	KAYAH_LI              = 67,
	// Lepcha. Since 1.20.1
	LEPCHA                = 68,
	// Rejang. Since 1.20.1
	REJANG                = 69,
	// Sundanese. Since 1.20.1
	SUNDANESE             = 70,
	// Saurashtra. Since 1.20.1
	SAURASHTRA            = 71,
	// Cham. Since 1.20.1
	CHAM                  = 72,
	// Ol Chiki. Since 1.20.1
	OL_CHIKI              = 73,
	// Vai. Since 1.20.1
	VAI                   = 74,
	// Carian. Since 1.20.1
	CARIAN                = 75,
	// Lycian. Since 1.20.1
	LYCIAN                = 76,
	// Lydian. Since 1.20.1
	LYDIAN                = 77,
	// Batak. Since 1.32
	BATAK                 = 78,
	// Brahmi. Since 1.32
	BRAHMI                = 79,
	// Mandaic. Since 1.32
	MANDAIC               = 80,
	// Chakma. Since: 1.32
	CHAKMA                = 81,
	// Meroitic Cursive. Since: 1.32
	MEROITIC_CURSIVE      = 82,
	// Meroitic Hieroglyphs. Since: 1.32
	MEROITIC_HIEROGLYPHS  = 83,
	// Miao. Since: 1.32
	MIAO                  = 84,
	// Sharada. Since: 1.32
	SHARADA               = 85,
	// Sora Sompeng. Since: 1.32
	SORA_SOMPENG          = 86,
	// Takri. Since: 1.32
	TAKRI                 = 87,
	// Bassa. Since: 1.40
	BASSA_VAH             = 88,
	// Caucasian Albanian. Since: 1.40
	CAUCASIAN_ALBANIAN    = 89,
	// Duployan. Since: 1.40
	DUPLOYAN              = 90,
	// Elbasan. Since: 1.40
	ELBASAN               = 91,
	// Grantha. Since: 1.40
	GRANTHA               = 92,
	// Kjohki. Since: 1.40
	KHOJKI                = 93,
	// Khudawadi, Sindhi. Since: 1.40
	KHUDAWADI             = 94,
	// Linear A. Since: 1.40
	LINEAR_A              = 95,
	// Mahajani. Since: 1.40
	MAHAJANI              = 96,
	// Manichaean. Since: 1.40
	MANICHAEAN            = 97,
	// Mende Kikakui. Since: 1.40
	MENDE_KIKAKUI         = 98,
	// Modi. Since: 1.40
	MODI                  = 99,
	// Mro. Since: 1.40
	MRO                   = 100,
	// Nabataean. Since: 1.40
	NABATAEAN             = 101,
	// Old North Arabian. Since: 1.40
	OLD_NORTH_ARABIAN     = 102,
	// Old Permic. Since: 1.40
	OLD_PERMIC            = 103,
	// Pahawh Hmong. Since: 1.40
	PAHAWH_HMONG          = 104,
	// Palmyrene. Since: 1.40
	PALMYRENE             = 105,
	// Pau Cin Hau. Since: 1.40
	PAU_CIN_HAU           = 106,
	// Psalter Pahlavi. Since: 1.40
	PSALTER_PAHLAVI       = 107,
	// Siddham. Since: 1.40
	SIDDHAM               = 108,
	// Tirhuta. Since: 1.40
	TIRHUTA               = 109,
	// Warang Citi. Since: 1.40
	WARANG_CITI           = 110,
	// Ahom. Since: 1.40
	AHOM                  = 111,
	// Anatolian Hieroglyphs. Since: 1.40
	ANATOLIAN_HIEROGLYPHS = 112,
	// Hatran. Since: 1.40
	HATRAN                = 113,
	// Multani. Since: 1.40
	MULTANI               = 114,
	// Old Hungarian. Since: 1.40
	OLD_HUNGARIAN         = 115,
	// Signwriting. Since: 1.40
	SIGNWRITING           = 116,
}

// An enumeration specifying the width of the font relative to other designs
// within a family.
Stretch :: enum c.int {
	// ultra condensed width
	ULTRA_CONDENSED = 0,
	// extra condensed width
	EXTRA_CONDENSED = 1,
	// condensed width
	CONDENSED       = 2,
	// semi condensed width
	SEMI_CONDENSED  = 3,
	// the normal width
	NORMAL          = 4,
	// semi expanded width
	SEMI_EXPANDED   = 5,
	// expanded width
	EXPANDED        = 6,
	// extra expanded width
	EXTRA_EXPANDED  = 7,
	// ultra expanded width
	ULTRA_EXPANDED  = 8,
}

// An enumeration specifying the various slant styles possible for a font.
Style :: enum c.int {
	// the font is upright.
	NORMAL  = 0,
	// the font is slanted, but in a roman style.
	OBLIQUE = 1,
	// the font is slanted in an italic style.
	ITALIC  = 2,
}

// `PangoTabAlign` specifies where the text appears relative to the tab stop
// position.
TabAlign :: enum c.int {
	// the text appears to the right of the tab stop position
	LEFT    = 0,
	// the text appears to the left of the tab stop position
	//   until the available space is filled. Since: 1.50
	RIGHT   = 1,
	// the text is centered at the tab stop position
	//   until the available space is filled. Since: 1.50
	CENTER  = 2,
	// text before the first occurrence of the decimal point
	//   character appears to the left of the tab stop position (until the available
	//   space is filled), the rest to the right. Since: 1.50
	DECIMAL = 3,
}

// An enumeration that affects how Pango treats characters during shaping.
TextTransform :: enum c.int {
	// Leave text unchanged
	NONE       = 0,
	// Display letters and numbers as lowercase
	LOWERCASE  = 1,
	// Display letters and numbers as uppercase
	UPPERCASE  = 2,
	// Display the first character of a word
	//   in titlecase
	CAPITALIZE = 3,
}

// The `PangoUnderline` enumeration is used to specify whether text
// should be underlined, and if so, the type of underlining.
Underline :: enum c.int {
	// no underline should be drawn
	NONE        = 0,
	// a single underline should be drawn
	SINGLE      = 1,
	// a double underline should be drawn
	DOUBLE      = 2,
	// a single underline should be drawn at a
	//   position beneath the ink extents of the text being
	//   underlined. This should be used only for underlining
	//   single characters, such as for keyboard accelerators.
	//   %PANGO_UNDERLINE_SINGLE should be used for extended
	//   portions of text.
	LOW         = 3,
	// an underline indicating an error should
	//   be drawn below. The exact style of rendering is up to the
	//   `PangoRenderer` in use, but typical styles include wavy
	//   or dotted lines.
	//   This underline is typically used to indicate an error such
	//   as a possible mispelling; in some cases a contrasting color
	//   may automatically be used. This type of underlining is
	//   available since Pango 1.4.
	ERROR       = 4,
	// Like @PANGO_UNDERLINE_SINGLE, but
	//   drawn continuously across multiple runs. This type
	//   of underlining is available since Pango 1.46.
	SINGLE_LINE = 5,
	// Like @PANGO_UNDERLINE_DOUBLE, but
	//   drawn continuously across multiple runs. This type
	//   of underlining is available since Pango 1.46.
	DOUBLE_LINE = 6,
	// Like @PANGO_UNDERLINE_ERROR, but
	//   drawn continuously across multiple runs. This type
	//   of underlining is available since Pango 1.46.
	ERROR_LINE  = 7,
}

// An enumeration specifying capitalization variant of the font.
Variant :: enum c.int {
	// A normal font.
	NORMAL          = 0,
	// A font with the lower case characters
	//   replaced by smaller variants of the capital characters.
	SMALL_CAPS      = 1,
	// A font with all characters
	//   replaced by smaller variants of the capital characters. Since: 1.50
	ALL_SMALL_CAPS  = 2,
	// A font with the lower case characters
	//   replaced by smaller variants of the capital characters.
	//   Petite Caps can be even smaller than Small Caps. Since: 1.50
	PETITE_CAPS     = 3,
	// A font with all characters
	//   replaced by smaller variants of the capital characters.
	//   Petite Caps can be even smaller than Small Caps. Since: 1.50
	ALL_PETITE_CAPS = 4,
	// A font with the upper case characters
	//   replaced by smaller variants of the capital letters. Since: 1.50
	UNICASE         = 5,
	// A font with capital letters that
	//   are more suitable for all-uppercase titles. Since: 1.50
	TITLE_CAPS      = 6,
}

// An enumeration specifying the weight (boldness) of a font.
//
// Weight is specified as a numeric value ranging from 100 to 1000.
// This enumeration simply provides some common, predefined values.
Weight :: enum c.int {
	// the thin weight (= 100) Since: 1.24
	THIN       = 100,
	// the ultralight weight (= 200)
	ULTRALIGHT = 200,
	// the light weight (= 300)
	LIGHT      = 300,
	// the semilight weight (= 350) Since: 1.36.7
	SEMILIGHT  = 350,
	// the book weight (= 380) Since: 1.24)
	BOOK       = 380,
	// the default weight (= 400)
	NORMAL     = 400,
	// the medium weight (= 500) Since: 1.24
	MEDIUM     = 500,
	// the semibold weight (= 600)
	SEMIBOLD   = 600,
	// the bold weight (= 700)
	BOLD       = 700,
	// the ultrabold weight (= 800)
	ULTRABOLD  = 800,
	// the heavy weight (= 900)
	HEAVY      = 900,
	// the ultraheavy weight (= 1000) Since: 1.24
	ULTRAHEAVY = 1000,
}

// An enumeration specifying the width of the font relative to other designs
// within a family.
//
// The enumeration values match [enum@PangoStretch], but
// the numeric values are expanded to allow intermediate
// values.
Width :: enum c.int {
	// ultra condensed width
	ULTRA_CONDENSED = 500,
	// extra condensed width
	EXTRA_CONDENSED = 625,
	// condensed width
	CONDENSED       = 750,
	// semi condensed width
	SEMI_CONDENSED  = 875,
	// the normal width
	NORMAL          = 1000,
	// semi expanded width
	SEMI_EXPANDED   = 1125,
	// expanded width
	EXPANDED        = 1250,
	// extra expanded width
	EXTRA_EXPANDED  = 1500,
	// ultra expanded width
	ULTRA_EXPANDED  = 2000,
}

// `PangoWrapMode` describes how to wrap the lines of a `PangoLayout`
// to the desired width.
//
// For @PANGO_WRAP_WORD, Pango uses break opportunities that are determined
// by the Unicode line breaking algorithm. For @PANGO_WRAP_CHAR, Pango allows
// breaking at grapheme boundaries that are determined by the Unicode text
// segmentation algorithm.
WrapMode :: enum c.int {
	// wrap lines at word boundaries.
	WORD      = 0,
	// wrap lines at character boundaries.
	CHAR      = 1,
	// wrap lines at word boundaries, but fall back to
	//   character boundaries if there is not enough space for a full word.
	WORD_CHAR = 2,
	// do not wrap.
	NONE      = 3,
}

// The bits in a `PangoFontMask` correspond to the set fields in a
// `PangoFontDescription`.
FontMask_Flag :: enum c.int {
	// the font family is specified.
	FAMILY     = 0,
	// the font style is specified.
	STYLE      = 1,
	// the font variant is specified.
	VARIANT    = 2,
	// the font weight is specified.
	WEIGHT     = 3,
	// Font width is specified.
	//
	// This is an alias for [flags@Pango.FontMask.STRETCH].
	//
	// 1.58
	WIDTH      = 4,
	// the font size is specified.
	SIZE       = 5,
	// The font gravity is specified.
	GRAVITY    = 6,
	// OpenType font variations are specified.
	VARIATIONS = 7,
	// OpenType font features are specified.
	FEATURES   = 8,
	// Font color is specified.
	COLOR      = 9,
}
FontMask :: bit_set[FontMask_Flag;c.uint]

// Flags that influence the behavior of [func@Pango.Layout.deserialize].
//
// New members may be added to this enumeration over time.
LayoutDeserializeFlags_Flag :: enum c.int {
	// Apply context information
	//   from the serialization to the `PangoContext`
	CONTEXT = 0,
}
LayoutDeserializeFlags :: bit_set[LayoutDeserializeFlags_Flag;c.uint]
LayoutDeserializeFlags_DEFAULT :: LayoutDeserializeFlags{}

// Flags that influence the behavior of [method@Pango.Layout.serialize].
//
// New members may be added to this enumeration over time.
LayoutSerializeFlags_Flag :: enum c.int {
	// Include context information
	CONTEXT = 0,
	// Include information about the formatted output
	OUTPUT  = 1,
}
LayoutSerializeFlags :: bit_set[LayoutSerializeFlags_Flag;c.uint]
LayoutSerializeFlags_DEFAULT :: LayoutSerializeFlags{}

// Flags that specify which components of a layout to include
// in renderer output.
//
// This is more or less parallel to the [enum@Pango.RenderPart] enum,
// but allows separating plain and color glyphs, and specifying more
// than one component.
RenderComponent_Flag :: enum c.int {
	// The plain glyphs of the layout
	PLAIN_GLYPH   = 0,
	// The color glyphs of the layout
	COLOR_GLYPH   = 1,
	// Background of the layout
	BACKGROUND    = 2,
	// Underlines of the layout
	UNDERLINE     = 3,
	// Strikethrough lines of the layout
	STRIKETHROUGH = 4,
	// Overlines of the layout
	OVERLINE      = 5,
}
RenderComponent :: bit_set[RenderComponent_Flag;c.uint]
RenderComponent_NONE :: RenderComponent{}

// Flags influencing the shaping process.
//
// `PangoShapeFlags` can be passed to [func@Pango.shape_with_flags].
ShapeFlags_Flag :: enum c.int {
	// Round glyph positions and widths to whole device units
	//   This option should be set if the target renderer can't do subpixel positioning of glyphs
	ROUND_POSITIONS = 0,
}
ShapeFlags :: bit_set[ShapeFlags_Flag;c.uint]
ShapeFlags_NONE :: ShapeFlags{}

// These flags affect how Pango treats characters that are normally
// not visible in the output.
ShowFlags_Flag :: enum c.int {
	// Render spaces, tabs and newlines visibly
	SPACES      = 0,
	// Render line breaks visibly
	LINE_BREAKS = 1,
	// Render default-ignorable Unicode
	//   characters visibly
	IGNORABLES  = 2,
}
ShowFlags :: bit_set[ShowFlags_Flag;c.uint]
ShowFlags_NONE :: ShowFlags{}

// Type of a function that can duplicate user data for an attribute.
AttrDataCopyFunc :: #type proc "c" (user_data: rawptr) -> rawptr

// Type of a function filtering a list of attributes.
AttrFilterFunc :: #type proc "c" (attribute: ^Attribute, user_data: rawptr) -> b32

// Callback used when enumerating fonts in a fontset.
//
// See [method@Pango.Fontset.foreach].
FontsetForeachFunc :: #type proc "c" (fontset: ^Fontset, font: ^Font, user_data: rawptr) -> b32

// The `PangoAnalysis` structure stores information about
// the properties of a segment of text.
Analysis :: struct {
	// unused, reserved
	shape_engine: rawptr,
	// unused, reserved
	lang_engine:  rawptr,
	// the font for this segment.
	font:         ^Font,
	// the bidirectional level for this segment.
	level:        u8,
	// the glyph orientation for this segment (A `PangoGravity`).
	gravity:      u8,
	// boolean flags for this segment (Since: 1.16).
	flags:        u8,
	// the detected script for this segment (A `PangoScript`) (Since: 1.18).
	script:       u8,
	// the detected language for this segment.
	language:     ^Language,
	// extra attributes for this segment.
	extra_attrs:  ^glib.SList,
}

// The `PangoAttrClass` structure stores the type and operations for
// a particular type of attribute.
//
// The functions in this structure should not be called directly. Instead,
// one should use the wrapper functions provided for `PangoAttribute`.
AttrClass :: struct {
	// the type ID for this attribute
	type_:   AttrType,
	// function to duplicate an attribute of this type
	//   (see [method@Pango.Attribute.copy])
	copy_:   #type proc "c" (attr: ^Attribute) -> ^Attribute,
	// function to free an attribute of this type
	//   (see [method@Pango.Attribute.destroy])
	destroy: #type proc "c" (attr: ^Attribute),
	// function to check two attributes of this type for equality
	//   (see [method@Pango.Attribute.equal])
	equal:   #type proc "c" (attr1: ^Attribute, attr2: ^Attribute) -> b32,
}

// The `PangoAttrColor` structure is used to represent attributes that
// are colors.
AttrColor :: struct {
	// the common portion of the attribute
	attr:  Attribute,
	// the `PangoColor` which is the value of the attribute
	color: Color,
}

// The `PangoAttrFloat` structure is used to represent attributes with
// a float or double value.
AttrFloat :: struct {
	// the common portion of the attribute
	attr:  Attribute,
	// the value of the attribute
	value: c.double,
}

// The `PangoAttrFontDesc` structure is used to store an attribute that
// sets all aspects of the font description at once.
AttrFontDesc :: struct {
	// the common portion of the attribute
	attr: Attribute,
	// the font description which is the value of this attribute
	desc: ^FontDescription,
}

// The `PangoAttrFontFeatures` structure is used to represent OpenType
// font features as an attribute.
AttrFontFeatures :: struct {
	// the common portion of the attribute
	attr:     Attribute,
	// the features, as a string in CSS syntax
	features: cstring,
}

// The `PangoAttrInt` structure is used to represent attributes with
// an integer or enumeration value.
AttrInt :: struct {
	// the common portion of the attribute
	attr:  Attribute,
	// the value of the attribute
	value: c.int,
}

// A `PangoAttrIterator` is used to iterate through a `PangoAttrList`.
//
// A new iterator is created with [method@Pango.AttrList.get_iterator].
// Once the iterator is created, it can be advanced through the style
// changes in the text using [method@Pango.AttrIterator.next]. At each
// style change, the range of the current style segment and the attributes
// currently in effect can be queried.
AttrIterator :: struct {}

// The `PangoAttrLanguage` structure is used to represent attributes that
// are languages.
AttrLanguage :: struct {
	// the common portion of the attribute
	attr:  Attribute,
	// the `PangoLanguage` which is the value of the attribute
	value: ^Language,
}

// A `PangoAttrList` represents a list of attributes that apply to a section
// of text.
//
// The attributes in a `PangoAttrList` are, in general, allowed to overlap in
// an arbitrary fashion. However, if the attributes are manipulated only through
// [method@Pango.AttrList.change], the overlap between properties will meet
// stricter criteria.
//
// Since the `PangoAttrList` structure is stored as a linear list, it is not
// suitable for storing attributes for large amounts of text. In general, you
// should not use a single `PangoAttrList` for more than one paragraph of text.
AttrList :: struct {}

// The `PangoAttrShape` structure is used to represent attributes which
// impose shape restrictions.
AttrShape :: struct {
	// the common portion of the attribute
	attr:         Attribute,
	// the ink rectangle to restrict to
	ink_rect:     Rectangle,
	// the logical rectangle to restrict to
	logical_rect: Rectangle,
	// user data set (see [func@Pango.AttrShape.new_with_data])
	data:         rawptr,
	// copy function for the user data
	copy_func:    AttrDataCopyFunc,
	// destroy function for the user data
	destroy_func: glib.DestroyNotify,
}

// The `PangoAttrSize` structure is used to represent attributes which
// set font size.
AttrSize :: struct {
	// the common portion of the attribute
	attr:    Attribute,
	// size of font, in units of 1/%PANGO_SCALE of a point (for
	//   %PANGO_ATTR_SIZE) or of a device unit (for %PANGO_ATTR_ABSOLUTE_SIZE)
	size:    c.int,
	_bits_0: bit_field u32 {
		absolute: u32 | 1,
	},
}

// The `PangoAttrString` structure is used to represent attributes with
// a string value.
AttrString :: struct {
	// the common portion of the attribute
	attr:  Attribute,
	// the string which is the value of the attribute
	value: cstring,
}

// The `PangoAttribute` structure represents the common portions of all
// attributes.
//
// Particular types of attributes include this structure as their initial
// portion. The common portion of the attribute holds the range to which
// the value in the type-specific part of the attribute applies and should
// be initialized using [method@Pango.Attribute.init]. By default, an attribute
// will have an all-inclusive range of [0,%G_MAXUINT].
Attribute :: struct {
	// the class structure holding information about the type of the attribute
	klass:       ^AttrClass,
	// the start index of the range (in bytes).
	start_index: c.uint,
	// end index of the range (in bytes). The character at this index
	//   is not included in the range.
	end_index:   c.uint,
}

// The `PangoColor` structure is used to
// represent a color in an uncalibrated RGB color-space.
Color :: struct {
	// value of red component
	red:   u16,
	// value of green component
	green: u16,
	// value of blue component
	blue:  u16,
}

ContextClass :: struct {}

FontClass :: struct {
	parent_class:      gobject.ObjectClass,
	describe:          #type proc "c" (font: ^Font) -> ^FontDescription,
	get_coverage:      #type proc "c" (font: ^Font, language: ^Language) -> ^Coverage,
	get_glyph_extents: #type proc "c" (
		font: ^Font,
		glyph: Glyph,
		ink_rect: ^Rectangle,
		logical_rect: ^Rectangle,
	),
	get_metrics:       #type proc "c" (font: ^Font, language: ^Language) -> ^FontMetrics,
	get_font_map:      #type proc "c" (font: ^Font) -> ^FontMap,
	describe_absolute: #type proc "c" (font: ^Font) -> ^FontDescription,
	get_features:      #type proc "c" (
		font: ^Font,
		features: [^]harfbuzz.feature_t,
		len_: c.uint,
		num_features: ^c.uint,
	),
	create_hb_font:    #type proc "c" (font: ^Font) -> ^harfbuzz.font_t,
}

// A `PangoFontDescription` describes a font in an implementation-independent
// manner.
//
// `PangoFontDescription` structures are used both to list what fonts are
// available on the system and also for specifying the characteristics of
// a font to load.
FontDescription :: struct {}

FontFaceClass :: struct {
	parent_class:     gobject.ObjectClass,
	get_face_name:    #type proc "c" (face: ^FontFace) -> cstring,
	describe:         #type proc "c" (face: ^FontFace) -> ^FontDescription,
	list_sizes:       #type proc "c" (face: ^FontFace, sizes: [^]^c.int, n_sizes: ^c.int),
	is_synthesized:   #type proc "c" (face: ^FontFace) -> b32,
	get_family:       #type proc "c" (face: ^FontFace) -> ^FontFamily,
	_pango_reserved3: #type proc "c" (),
	_pango_reserved4: #type proc "c" (),
}

FontFamilyClass :: struct {
	parent_class:     gobject.ObjectClass,
	list_faces:       #type proc "c" (family: ^FontFamily, faces: [^]^^FontFace, n_faces: ^c.int),
	get_name:         #type proc "c" (family: ^FontFamily) -> cstring,
	is_monospace:     #type proc "c" (family: ^FontFamily) -> b32,
	is_variable:      #type proc "c" (family: ^FontFamily) -> b32,
	get_face:         #type proc "c" (family: ^FontFamily, name: cstring) -> ^FontFace,
	_pango_reserved2: #type proc "c" (),
}

// The `PangoFontMapClass` structure holds the virtual functions for
// a particular `PangoFontMap` implementation.
FontMapClass :: struct {
	// parent `GObjectClass`
	parent_class:      gobject.ObjectClass,
	// a function to load a font with a given description. See
	// pango_font_map_load_font().
	load_font:         #type proc "c" (
		fontmap: ^FontMap,
		context_: ^Context,
		desc: ^FontDescription,
	) -> ^Font,
	// A function to list available font families. See
	// pango_font_map_list_families().
	list_families:     #type proc "c" (
		fontmap: ^FontMap,
		families: [^]^^FontFamily,
		n_families: ^c.int,
	),
	// a function to load a fontset with a given given description
	// suitable for a particular language. See pango_font_map_load_fontset().
	load_fontset:      #type proc "c" (
		fontmap: ^FontMap,
		context_: ^Context,
		desc: ^FontDescription,
		language: ^Language,
	) -> ^Fontset,
	// the type of rendering-system-dependent engines that
	// can handle fonts of this fonts loaded with this fontmap.
	shape_engine_type: cstring,
	// a function to get the serial number of the fontmap.
	// See pango_font_map_get_serial().
	get_serial:        #type proc "c" (fontmap: ^FontMap) -> c.uint,
	// See pango_font_map_changed()
	changed:           #type proc "c" (fontmap: ^FontMap),
	get_family:        #type proc "c" (fontmap: ^FontMap, name: cstring) -> ^FontFamily,
	get_face:          #type proc "c" (fontmap: ^FontMap, font: ^Font) -> ^FontFace,
}

// A `PangoFontMetrics` structure holds the overall metric information
// for a font.
//
// The information in a `PangoFontMetrics` structure may be restricted
// to a script. The fields of this structure are private to implementations
// of a font backend. See the documentation of the corresponding getters
// for documentation of their meaning.
//
// For an overview of the most important metrics, see:
//
// <picture>
//   <source srcset="fontmetrics-dark.png" media="(prefers-color-scheme: dark)">
//   <img alt="Font metrics" src="fontmetrics-light.png">
// </picture>
FontMetrics :: struct {
	ref_count:               c.uint,
	ascent:                  c.int,
	descent:                 c.int,
	height:                  c.int,
	approximate_char_width:  c.int,
	approximate_digit_width: c.int,
	underline_position:      c.int,
	underline_thickness:     c.int,
	strikethrough_position:  c.int,
	strikethrough_thickness: c.int,
}

// The `PangoFontsetClass` structure holds the virtual functions for
// a particular `PangoFontset` implementation.
FontsetClass :: struct {
	// parent `GObjectClass`
	parent_class:     gobject.ObjectClass,
	// a function to get the font in the fontset that contains the
	//   best glyph for the given Unicode character; see [method@Pango.Fontset.get_font]
	get_font:         #type proc "c" (fontset: ^Fontset, wc: c.uint) -> ^Font,
	// a function to get overall metric information for the fonts
	//   in the fontset; see [method@Pango.Fontset.get_metrics]
	get_metrics:      #type proc "c" (fontset: ^Fontset) -> ^FontMetrics,
	// a function to get the language of the fontset.
	get_language:     #type proc "c" (fontset: ^Fontset) -> ^Language,
	// a function to loop over the fonts in the fontset. See
	//   [method@Pango.Fontset.foreach]
	foreach:          #type proc "c" (fontset: ^Fontset, func: FontsetForeachFunc, data: rawptr),
	_pango_reserved1: #type proc "c" (),
	_pango_reserved2: #type proc "c" (),
	_pango_reserved3: #type proc "c" (),
	_pango_reserved4: #type proc "c" (),
}

FontsetSimpleClass :: struct {}

// The `PangoGlyphGeometry` structure contains width and positioning
// information for a single glyph.
//
// Note that @width is not guaranteed to be the same as the glyph
// extents. Kerning and other positioning applied during shaping will
// affect both the @width and the @x_offset for the glyphs in the
// glyph string that results from shaping.
//
// The information in this struct is intended for rendering the glyphs,
// as follows:
//
// 1. Assume the current point is (x, y)
// 2. Render the current glyph at (x + x_offset, y + y_offset),
// 3. Advance the current point to (x + width, y)
// 4. Render the next glyph
GlyphGeometry :: struct {
	// the logical width to use for the the character.
	width:    GlyphUnit,
	// horizontal offset from nominal character position.
	x_offset: GlyphUnit,
	// vertical offset from nominal character position.
	y_offset: GlyphUnit,
}

// A `PangoGlyphInfo` structure represents a single glyph with
// positioning information and visual attributes.
GlyphInfo :: struct {
	// the glyph itself.
	glyph:    Glyph,
	// the positional information about the glyph.
	geometry: GlyphGeometry,
	// the visual attributes of the glyph.
	attr:     GlyphVisAttr,
}

// A `PangoGlyphItem` is a pair of a `PangoItem` and the glyphs
// resulting from shaping the items text.
//
// As an example of the usage of `PangoGlyphItem`, the results
// of shaping text with `PangoLayout` is a list of `PangoLayoutLine`,
// each of which contains a list of `PangoGlyphItem`.
GlyphItem :: struct {
	// corresponding `PangoItem`
	item:           ^Item,
	// corresponding `PangoGlyphString`
	glyphs:         ^GlyphString,
	// shift of the baseline, relative to the baseline
	//   of the containing line. Positive values shift upwards
	y_offset:       c.int,
	// horizontal displacement to apply before the
	//   glyph item. Positive values shift right
	start_x_offset: c.int,
	// horizontal displacement to apply after th
	//   glyph item. Positive values shift right
	end_x_offset:   c.int,
}

// A `PangoGlyphItemIter` is an iterator over the clusters in a
// `PangoGlyphItem`.
//
// The *forward direction* of the iterator is the logical direction of text.
// That is, with increasing @start_index and @start_char values. If @glyph_item
// is right-to-left (that is, if `glyph_item->item->analysis.level` is odd),
// then @start_glyph decreases as the iterator moves forward.  Moreover,
// in right-to-left cases, @start_glyph is greater than @end_glyph.
//
// An iterator should be initialized using either
// pango_glyph_item_iter_init_start() or
// pango_glyph_item_iter_init_end(), for forward and backward iteration
// respectively, and walked over using any desired mixture of
// pango_glyph_item_iter_next_cluster() and
// pango_glyph_item_iter_prev_cluster().
//
// A common idiom for doing a forward iteration over the clusters is:
//
// ```
// PangoGlyphItemIter cluster_iter;
// gboolean have_cluster;
//
// for (have_cluster = pango_glyph_item_iter_init_start (&cluster_iter,
//                                                       glyph_item, text);
//      have_cluster;
//      have_cluster = pango_glyph_item_iter_next_cluster (&cluster_iter))
// {
//   ...
// }
// ```
//
// Note that @text is the start of the text for layout, which is then
// indexed by `glyph_item->item->offset` to get to the text of @glyph_item.
// The @start_index and @end_index values can directly index into @text. The
// @start_glyph, @end_glyph, @start_char, and @end_char values however are
// zero-based for the @glyph_item.  For each cluster, the item pointed at by
// the start variables is included in the cluster while the one pointed at by
// end variables is not.
//
// None of the members of a `PangoGlyphItemIter` should be modified manually.
GlyphItemIter :: struct {
	glyph_item:  ^GlyphItem,
	text:        cstring,
	start_glyph: c.int,
	start_index: c.int,
	start_char:  c.int,
	end_glyph:   c.int,
	end_index:   c.int,
	end_char:    c.int,
}

// A `PangoGlyphString` is used to store strings of glyphs with geometry
// and visual attribute information.
//
// The storage for the glyph information is owned by the structure
// which simplifies memory management.
GlyphString :: struct {
	// number of glyphs in this glyph string
	num_glyphs:   c.int,
	// array of glyph information
	glyphs:       [^]GlyphInfo,
	// logical cluster info, indexed by the byte index
	//   within the text corresponding to the glyph string
	log_clusters: ^c.int,
	space:        c.int,
}

// A `PangoGlyphVisAttr` structure communicates information between
// the shaping and rendering phases.
//
// Currently, it contains cluster start and color information.
// More attributes may be added in the future.
//
// Clusters are stored in visual order, within the cluster, glyphs
// are always ordered in logical order, since visual order is meaningless;
// that is, in Arabic text, accent glyphs follow the glyphs for the
// base character.
GlyphVisAttr :: struct {
	_bits_0: bit_field u32 {
		is_cluster_start: u32 | 1,
		is_color:         u32 | 1,
	},
}

// The `PangoItem` structure stores information about a segment of text.
//
// You typically obtain `PangoItems` by itemizing a piece of text
// with [func@itemize].
Item :: struct {
	// byte offset of the start of this item in text.
	offset:    c.int,
	// length of this item in bytes.
	length:    c.int,
	// number of Unicode characters in the item.
	num_chars: c.int,
	// analysis results for the item.
	analysis:  Analysis,
}

// The `PangoLanguage` structure is used to
// represent a language.
//
// `PangoLanguage` pointers can be efficiently
// copied and compared with each other.
Language :: struct {}

LayoutClass :: struct {}

// A `PangoLayoutIter` can be used to iterate over the visual
// extents of a `PangoLayout`.
//
// To obtain a `PangoLayoutIter`, use [method@Pango.Layout.get_iter].
//
// The `PangoLayoutIter` structure is opaque, and has no user-visible fields.
LayoutIter :: struct {}

// A `PangoLayoutLine` represents one of the lines resulting from laying
// out a paragraph via `PangoLayout`.
//
// `PangoLayoutLine` structures are obtained by calling
// [method@Pango.Layout.get_line] and are only valid until the text,
// attributes, or settings of the parent `PangoLayout` are modified.
LayoutLine :: struct {
	// the layout this line belongs to, might be %NULL
	layout:      ^Layout,
	// start of line as byte index into layout->text
	start_index: c.int,
	// length of line in bytes
	length:      c.int,
	// list of runs in the
	//   line, from left to right
	runs:        ^glib.SList,
	_bits_0:     bit_field u32 {
		is_paragraph_start: u32 | 1,
		resolved_dir:       u32 | 3,
	},
}

// The `PangoLogAttr` structure stores information about the attributes of a
// single character.
LogAttr :: struct {
	_bits_0: bit_field u32 {
		is_line_break:               u32 | 1,
		is_mandatory_break:          u32 | 1,
		is_char_break:               u32 | 1,
		is_white:                    u32 | 1,
		is_cursor_position:          u32 | 1,
		is_word_start:               u32 | 1,
		is_word_end:                 u32 | 1,
		is_sentence_boundary:        u32 | 1,
		is_sentence_start:           u32 | 1,
		is_sentence_end:             u32 | 1,
		backspace_deletes_character: u32 | 1,
		is_expandable_space:         u32 | 1,
		is_word_boundary:            u32 | 1,
		break_inserts_hyphen:        u32 | 1,
		break_removes_preceding:     u32 | 1,
		reserved:                    u32 | 17,
	},
}

// A `PangoMatrix` specifies a transformation between user-space
// and device coordinates.
//
// The transformation is given by
//
// ```
// x_device = x_user * matrix->xx + y_user * matrix->xy + matrix->x0;
// y_device = x_user * matrix->yx + y_user * matrix->yy + matrix->y0;
// ```
Matrix :: struct {
	// 1st component of the transformation matrix
	xx: c.double,
	// 2nd component of the transformation matrix
	xy: c.double,
	// 3rd component of the transformation matrix
	yx: c.double,
	// 4th component of the transformation matrix
	yy: c.double,
	// x translation
	x0: c.double,
	// y translation
	y0: c.double,
}

// The `PangoRectangle` structure represents a rectangle.
//
// `PangoRectangle` is frequently used to represent the logical or ink
// extents of a single glyph or section of text. (See, for instance,
// [method@Pango.Font.get_glyph_extents].)
Rectangle :: struct {
	// X coordinate of the left side of the rectangle.
	x:      c.int,
	// Y coordinate of the the top side of the rectangle.
	y:      c.int,
	// width of the rectangle.
	width:  c.int,
	// height of the rectangle.
	height: c.int,
}

// Class structure for `PangoRenderer`.
//
// The following vfuncs take user space coordinates in Pango units
// and have default implementations:
// - draw_glyphs
// - draw_rectangle
// - draw_error_underline
// - draw_shape
// - draw_glyph_item
//
// The default draw_shape implementation draws nothing.
//
// The following vfuncs take device space coordinates as doubles
// and must be implemented:
// - draw_trapezoid
// - draw_glyph
//
// The following vfuncs should look at the components value and
// skip color or plain glyphs accordingly:
// - draw_glyphs
// - draw_glyph_item
// - draw_glyph
RendererClass :: struct {
	parent_class:         gobject.ObjectClass,
	// draws a `PangoGlyphString`
	draw_glyphs:          #type proc "c" (
		renderer: ^Renderer,
		font: ^Font,
		glyphs: ^GlyphString,
		x: c.int,
		y: c.int,
	),
	// draws a rectangle
	draw_rectangle:       #type proc "c" (
		renderer: ^Renderer,
		part: RenderPart,
		x: c.int,
		y: c.int,
		width: c.int,
		height: c.int,
	),
	// draws a squiggly line that approximately
	// covers the given rectangle in the style of an underline used to
	// indicate a spelling error.
	draw_error_underline: #type proc "c" (
		renderer: ^Renderer,
		x: c.int,
		y: c.int,
		width: c.int,
		height: c.int,
	),
	// draw content for a glyph shaped with `PangoAttrShape`
	//   @x, @y are the coordinates of the left edge of the baseline,
	//   in user coordinates.
	draw_shape:           #type proc "c" (
		renderer: ^Renderer,
		attr: ^AttrShape,
		x: c.int,
		y: c.int,
	),
	// draws a trapezoidal filled area
	draw_trapezoid:       #type proc "c" (
		renderer: ^Renderer,
		part: RenderPart,
		y1_: c.double,
		x11: c.double,
		x21: c.double,
		y2: c.double,
		x12: c.double,
		x22: c.double,
	),
	// draws a single glyph
	draw_glyph:           #type proc "c" (
		renderer: ^Renderer,
		font: ^Font,
		glyph: Glyph,
		x: c.double,
		y: c.double,
	),
	// do renderer specific processing when rendering
	//  attributes change
	part_changed:         #type proc "c" (renderer: ^Renderer, part: RenderPart),
	// Do renderer-specific initialization before drawing
	begin:                #type proc "c" (renderer: ^Renderer),
	// Do renderer-specific cleanup after drawing
	end:                  #type proc "c" (renderer: ^Renderer),
	// updates the renderer for a new run
	prepare_run:          #type proc "c" (renderer: ^Renderer, run: ^LayoutRun),
	// draws a `PangoGlyphItem`
	draw_glyph_item:      #type proc "c" (
		renderer: ^Renderer,
		text: cstring,
		glyph_item: ^GlyphItem,
		x: c.int,
		y: c.int,
	),
	_pango_reserved2:     #type proc "c" (),
	_pango_reserved3:     #type proc "c" (),
	_pango_reserved4:     #type proc "c" (),
}

RendererPrivate :: struct {}

// A `PangoScriptIter` is used to iterate through a string
// and identify ranges in different scripts.
ScriptIter :: struct {}

// A `PangoTabArray` contains an array of tab stops.
//
// `PangoTabArray` can be used to set tab stops in a `PangoLayout`.
// Each tab stop has an alignment, a position, and optionally
// a character to use as decimal point.
TabArray :: struct {}

// A `PangoContext` stores global information used to control the
// itemization process.
//
// The information stored by `PangoContext` includes the fontmap used
// to look up fonts, and default values such as the default language,
// default gravity, or default font.
//
// To obtain a `PangoContext`, use [method@Pango.FontMap.create_context].
// parent: GObject.Object
Context :: struct {
	using _: gobject.Object,
}

// A `PangoCoverage` structure is a map from Unicode characters
// to [enum@Pango.CoverageLevel] values.
//
// It is often necessary in Pango to determine if a particular
// font can represent a particular character, and also how well
// it can represent that character. The `PangoCoverage` is a data
// structure that is used to represent that information. It is an
// opaque structure with no public fields.
// parent: GObject.Object
Coverage :: struct {
	using _: gobject.Object,
}

// A `PangoFont` is used to represent a font in a
// rendering-system-independent manner.
// parent: GObject.Object
Font :: struct {
	using _: gobject.Object,
}

// A `PangoFontFace` is used to represent a group of fonts with
// the same family, slant, weight, and width, but varying sizes.
// parent: GObject.Object
FontFace :: struct {
	using _: gobject.Object,
}

// A `PangoFontFamily` is used to represent a family of related
// font faces.
//
// The font faces in a family share a common design, but differ in
// slant, weight, width or other aspects.
// parent: GObject.Object
FontFamily :: struct {
	using _: gobject.Object,
}

// A `PangoFontMap` represents the set of fonts available for a
// particular rendering system.
//
// This is a virtual object with implementations being specific to
// particular rendering systems.
// parent: GObject.Object
FontMap :: struct {
	using _: gobject.Object,
}

// A `PangoFontset` represents a set of `PangoFont` to use when rendering text.
//
// A `PangoFontset` is the result of resolving a `PangoFontDescription`
// against a particular `PangoContext`. It has operations for finding the
// component font for a particular Unicode character, and for finding a
// composite set of metrics for the entire fontset.
// parent: GObject.Object
Fontset :: struct {
	using _: gobject.Object,
}

// `PangoFontsetSimple` is a implementation of the abstract
// `PangoFontset` base class as an array of fonts.
//
// When creating a `PangoFontsetSimple`, you have to provide
// the array of fonts that make up the fontset.
// parent: Fontset
FontsetSimple :: struct {
	using _: Fontset,
}

// A `PangoLayout` structure represents an entire paragraph of text.
//
// While complete access to the layout capabilities of Pango is provided
// using the detailed interfaces for itemization and shaping, using
// that functionality directly involves writing a fairly large amount
// of code. `PangoLayout` provides a high-level driver for formatting
// entire paragraphs of text at once. This includes paragraph-level
// functionality such as line breaking, justification, alignment and
// ellipsization.
//
// A `PangoLayout` is initialized with a `PangoContext`, UTF-8 string
// and set of attributes for that string. Once that is done, the set of
// formatted lines can be extracted from the object, the layout can be
// rendered, and conversion between logical character positions within
// the layout's text, and the physical position of the resulting glyphs
// can be made.
//
// There are a number of parameters to adjust the formatting of a
// `PangoLayout`. The following image shows adjustable parameters
// (on the left) and font metrics (on the right):
//
// <picture>
//   <source srcset="layout-dark.png" media="(prefers-color-scheme: dark)">
//   <img alt="Pango Layout Parameters" src="layout-light.png">
// </picture>
//
// The following images demonstrate the effect of alignment and
// justification on the layout of text:
//
// | | |
// | --- | --- |
// | ![align=left](align-left.png) | ![align=left, justify](align-left-justify.png) |
// | ![align=center](align-center.png) | ![align=center, justify](align-center-justify.png) |
// | ![align=right](align-right.png) | ![align=right, justify](align-right-justify.png) |
//
//
// It is possible, as well, to ignore the 2-D setup,
// and simply treat the results of a `PangoLayout` as a list of lines.
// parent: GObject.Object
Layout :: struct {
	using _: gobject.Object,
}

// `PangoRenderer` is a base class for objects that can render text
// provided as `PangoGlyphString` or `PangoLayout`.
//
// By subclassing `PangoRenderer` and overriding operations such as
// @draw_glyphs and @draw_rectangle, renderers for particular font
// backends and destinations can be created.
// parent: GObject.Object
Renderer :: struct {
	using _:       gobject.Object,
	underline:     Underline,
	strikethrough: b32,
	active_count:  c.int,
	// the current transformation matrix for
	//   the Renderer; may be %NULL, which should be treated the
	//   same as the identity matrix.
	matrix_:       ^Matrix,
	priv:          ^RendererPrivate,
}

// Whether the segment should be shifted to center around the baseline.
//
// This is mainly used in vertical writing directions.
ANALYSIS_FLAG_CENTERED_BASELINE :: 1
// Whether this run holds ellipsized text.
ANALYSIS_FLAG_IS_ELLIPSIS :: 2
// Whether to add a hyphen at the end of the run during shaping.
ANALYSIS_FLAG_NEED_HYPHEN :: 4
// Value for @start_index in `PangoAttribute` that indicates
// the beginning of the text.
ATTR_INDEX_FROM_TEXT_BEGINNING :: 0
// Value for @end_index in `PangoAttribute` that indicates
// the end of the text.
ATTR_INDEX_TO_TEXT_END :: 4294967295
// A `PangoGlyph` value that indicates a zero-width empty glpyh.
//
// This is useful for example in shaper modules, to use as the glyph for
// various zero-width Unicode characters (those passing [func@is_zero_width]).
GLYPH_EMPTY :: 268435455
// A `PangoGlyph` value for invalid input.
//
// `PangoLayout` produces one such glyph per invalid input UTF-8 byte and such
// a glyph is rendered as a crossed box.
//
// Note that this value is defined such that it has the %PANGO_GLYPH_UNKNOWN_FLAG
// set.
GLYPH_INVALID_INPUT :: 4294967295
// Flag used in `PangoGlyph` to turn a `gunichar` value of a valid Unicode
// character into an unknown-character glyph for that `gunichar`.
//
// Such unknown-character glyphs may be rendered as a 'hex box'.
GLYPH_UNKNOWN_FLAG :: 268435456
RENDER_COMPONENT_ALL :: 63
// The scale between dimensions used for Pango distances and device units.
//
// The definition of device units is dependent on the output device; it will
// typically be pixels for a screen, and points for a printer. %PANGO_SCALE is
// currently 1024, but this may be changed in the future.
//
// When setting font sizes, device units are always considered to be
// points (as in "12 point font"), rather than pixels.
SCALE :: 1024
// The major component of the version of Pango available at compile-time.
VERSION_MAJOR :: 1
// The micro component of the version of Pango available at compile-time.
VERSION_MICRO :: 3
// The minor component of the version of Pango available at compile-time.
VERSION_MINOR :: 58
// A string literal containing the version of Pango available at compile-time.
VERSION_STRING :: "1.58.3"

foreign import lib "system:pango-1.0"

foreign lib {
	// Create a new allow-breaks attribute.
	//
	// If breaks are disabled, the range will be kept in a
	// single run, as far as possible.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_allow_breaks_new")
	attr_allow_breaks_new :: proc(allow_breaks: b32) -> ^Attribute ---
	// Create a new background alpha attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_background_alpha_new")
	attr_background_alpha_new :: proc(alpha: u16) -> ^Attribute ---
	// Create a new background color attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_background_new")
	attr_background_new :: proc(red: u16, green: u16, blue: u16) -> ^Attribute ---
	// Create a new baseline displacement attribute.
	//
	// The effect of this attribute is to shift the baseline of a run,
	// relative to the run of preceding run.
	//
	// <picture>
	//   <source srcset="baseline-shift-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Baseline Shift" src="baseline-shift-light.png">
	// </picture>
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_baseline_shift_new")
	attr_baseline_shift_new :: proc(shift: c.int) -> ^Attribute ---
	// Apply customization from attributes to the breaks in @attrs.
	//
	// The line breaks are assumed to have been produced
	// by [func@Pango.default_break] and [func@Pango.tailor_break].
	@(link_name = "pango_attr_break")
	attr_break :: proc(text: cstring, length: c.int, attr_list: ^AttrList, offset: c.int, attrs: [^]LogAttr, attrs_len: c.int) ---
	// Create a new font fallback attribute.
	//
	// If fallback is disabled, characters will only be
	// used from the closest matching font on the system.
	// No fallback will be done to other fonts on the system
	// that might contain the characters in the text.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_fallback_new")
	attr_fallback_new :: proc(enable_fallback: b32) -> ^Attribute ---
	// Create a new font family attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_family_new")
	attr_family_new :: proc(family: cstring) -> ^Attribute ---
	// Create a new font description attribute.
	//
	// This attribute allows setting family, style, weight, variant,
	// stretch, and size simultaneously.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_font_desc_new")
	attr_font_desc_new :: proc(desc: ^FontDescription) -> ^Attribute ---
	// Create a new font features tag attribute.
	//
	// You can use this attribute to select OpenType font features like small-caps,
	// alternative glyphs, ligatures, etc. for fonts that support them.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_font_features_new")
	attr_font_features_new :: proc(features: cstring) -> ^Attribute ---
	// Create a new font scale attribute.
	//
	// The effect of this attribute is to change the font size of a run,
	// relative to the size of preceding run.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_font_scale_new")
	attr_font_scale_new :: proc(scale: FontScale) -> ^Attribute ---
	// Create a new foreground alpha attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_foreground_alpha_new")
	attr_foreground_alpha_new :: proc(alpha: u16) -> ^Attribute ---
	// Create a new foreground color attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_foreground_new")
	attr_foreground_new :: proc(red: u16, green: u16, blue: u16) -> ^Attribute ---
	// Create a new gravity hint attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_gravity_hint_new")
	attr_gravity_hint_new :: proc(hint: GravityHint) -> ^Attribute ---
	// Create a new gravity attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_gravity_new")
	attr_gravity_new :: proc(gravity: Gravity) -> ^Attribute ---
	// Create a new insert-hyphens attribute.
	//
	// Pango will insert hyphens when breaking lines in
	// the middle of a word. This attribute can be used
	// to suppress the hyphen.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_insert_hyphens_new")
	attr_insert_hyphens_new :: proc(insert_hyphens: b32) -> ^Attribute ---
	// Create a new language tag attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_language_new")
	attr_language_new :: proc(language: ^Language) -> ^Attribute ---
	// Create a new letter-spacing attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_letter_spacing_new")
	attr_letter_spacing_new :: proc(letter_spacing: c.int) -> ^Attribute ---
	// Modify the height of logical line extents by a factor.
	//
	// This affects the values returned by
	// [method@Pango.LayoutLine.get_extents],
	// [method@Pango.LayoutLine.get_pixel_extents] and
	// [method@Pango.LayoutIter.get_line_extents].
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_line_height_new")
	attr_line_height_new :: proc(factor: c.double) -> ^Attribute ---
	// Override the height of logical line extents to be @height.
	//
	// This affects the values returned by
	// [method@Pango.LayoutLine.get_extents],
	// [method@Pango.LayoutLine.get_pixel_extents] and
	// [method@Pango.LayoutIter.get_line_extents].
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_line_height_new_absolute")
	attr_line_height_new_absolute :: proc(height: c.int) -> ^Attribute ---
	// Deserializes a `PangoAttrList` from a string.
	//
	// This is the counterpart to [method@Pango.AttrList.to_string].
	// See that functions for details about the format.
	// return transfer: full, nullable: true
	@(link_name = "pango_attr_list_from_string")
	attr_list_from_string :: proc(text: cstring) -> ^AttrList ---
	// Create a new overline color attribute.
	//
	// This attribute modifies the color of overlines.
	// If not set, overlines will use the foreground color.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_overline_color_new")
	attr_overline_color_new :: proc(red: u16, green: u16, blue: u16) -> ^Attribute ---
	// Create a new overline-style attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_overline_new")
	attr_overline_new :: proc(overline: Overline) -> ^Attribute ---
	// Create a new baseline displacement attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_rise_new")
	attr_rise_new :: proc(rise: c.int) -> ^Attribute ---
	// Create a new font size scale attribute.
	//
	// The base font for the affected text will have
	// its size multiplied by @scale_factor.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_scale_new")
	attr_scale_new :: proc(scale_factor: c.double) -> ^Attribute ---
	// Marks the range of the attribute as a single sentence.
	//
	// Note that this may require adjustments to word and
	// sentence classification around the range.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_sentence_new")
	attr_sentence_new :: proc() -> ^Attribute ---
	// Create a new shape attribute.
	//
	// A shape is used to impose a particular ink and logical
	// rectangle on the result of shaping a particular glyph.
	// This might be used, for instance, for embedding a picture
	// or a widget inside a `PangoLayout`.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_shape_new")
	attr_shape_new :: proc(ink_rect: ^Rectangle, logical_rect: ^Rectangle) -> ^Attribute ---
	// Creates a new shape attribute.
	//
	// Like [func@Pango.AttrShape.new], but a user data pointer
	// is also provided; this pointer can be accessed when later
	// rendering the glyph.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_shape_new_with_data")
	attr_shape_new_with_data :: proc(ink_rect: ^Rectangle, logical_rect: ^Rectangle, data: rawptr, copy_func: AttrDataCopyFunc, destroy_func: glib.DestroyNotify) -> ^Attribute ---
	// Create a new attribute that influences how invisible
	// characters are rendered.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_show_new")
	attr_show_new :: proc(flags: ShowFlags) -> ^Attribute ---
	// Create a new font-size attribute in fractional points.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_size_new")
	attr_size_new :: proc(size: c.int) -> ^Attribute ---
	// Create a new font-size attribute in device units.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_size_new_absolute")
	attr_size_new_absolute :: proc(size: c.int) -> ^Attribute ---
	// Create a new font stretch attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_stretch_new")
	attr_stretch_new :: proc(stretch: Stretch) -> ^Attribute ---
	// Create a new strikethrough color attribute.
	//
	// This attribute modifies the color of strikethrough lines.
	// If not set, strikethrough lines will use the foreground color.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_strikethrough_color_new")
	attr_strikethrough_color_new :: proc(red: u16, green: u16, blue: u16) -> ^Attribute ---
	// Create a new strike-through attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_strikethrough_new")
	attr_strikethrough_new :: proc(strikethrough: b32) -> ^Attribute ---
	// Create a new font slant style attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_style_new")
	attr_style_new :: proc(style: Style) -> ^Attribute ---
	// Create a new attribute that influences how characters
	// are transformed during shaping.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_text_transform_new")
	attr_text_transform_new :: proc(transform: TextTransform) -> ^Attribute ---
	// Fetches the attribute type name.
	//
	// The attribute type name is the string passed in
	// when registering the type using
	// [func@Pango.AttrType.register].
	//
	// The returned value is an interned string (see
	// g_intern_string() for what that means) that should
	// not be modified or freed.
	// return transfer: none, nullable: true
	@(link_name = "pango_attr_type_get_name")
	attr_type_get_name :: proc(type_: AttrType) -> cstring ---
	// Allocate a new attribute type ID.
	//
	// The attribute type name can be accessed later
	// by using [func@Pango.AttrType.get_name].
	@(link_name = "pango_attr_type_register")
	attr_type_register :: proc(name: cstring) -> AttrType ---
	// Create a new underline color attribute.
	//
	// This attribute modifies the color of underlines.
	// If not set, underlines will use the foreground color.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_underline_color_new")
	attr_underline_color_new :: proc(red: u16, green: u16, blue: u16) -> ^Attribute ---
	// Create a new underline-style attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_underline_new")
	attr_underline_new :: proc(underline: Underline) -> ^Attribute ---
	// Create a new font variant attribute (normal or small caps).
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_variant_new")
	attr_variant_new :: proc(variant: Variant) -> ^Attribute ---
	// Create a new font weight attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_weight_new")
	attr_weight_new :: proc(weight: Weight) -> ^Attribute ---
	// Create a new font width attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_width_new")
	attr_width_new :: proc(width: Width) -> ^Attribute ---
	// Marks the range of the attribute as a single word.
	//
	// Note that this may require adjustments to word and
	// sentence classification around the range.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_word_new")
	attr_word_new :: proc() -> ^Attribute ---
	// Determines the bidirectional type of a character.
	//
	// The bidirectional type is specified in the Unicode Character Database.
	//
	// A simplified version of this function is available as [func@unichar_direction].
	@(link_name = "pango_bidi_type_for_unichar")
	bidi_type_for_unichar :: proc(ch: rune) -> BidiType ---
	// Determines possible line, word, and character breaks
	// for a string of Unicode text with a single analysis.
	//
	// For most purposes you may want to use [func@Pango.get_log_attrs].
	@(link_name = "pango_break")
	break_ :: proc(text: cstring, length: c.int, analysis: ^Analysis, attrs: [^]LogAttr, attrs_len: c.int) ---
	// This is the default break algorithm.
	//
	// It applies rules from the [Unicode Line Breaking Algorithm](http://www.unicode.org/unicode/reports/tr14/)
	// without language-specific tailoring, therefore the @analyis argument is unused
	// and can be %NULL.
	//
	// See [func@Pango.tailor_break] for language-specific breaks.
	//
	// See [func@Pango.attr_break] for attribute-based customization.
	@(link_name = "pango_default_break")
	default_break :: proc(text: cstring, length: c.int, analysis: ^Analysis, attrs: [^]LogAttr, attrs_len: c.int) ---
	// Converts extents from Pango units to device units.
	//
	// The conversion is done by dividing by the %PANGO_SCALE factor and
	// performing rounding.
	//
	// The @inclusive rectangle is converted by flooring the x/y coordinates
	// and extending width/height, such that the final rectangle completely
	// includes the original rectangle.
	//
	// The @nearest rectangle is converted by rounding the coordinates
	// of the rectangle to the nearest device unit (pixel).
	//
	// The rule to which argument to use is: if you want the resulting device-space
	// rectangle to completely contain the original rectangle, pass it in as
	// @inclusive. If you want two touching-but-not-overlapping rectangles stay
	// touching-but-not-overlapping after rounding to device units, pass them in
	// as @nearest.
	@(link_name = "pango_extents_to_pixels")
	extents_to_pixels :: proc(inclusive: ^Rectangle, nearest: ^Rectangle) ---
	// Searches a string the first character that has a strong
	// direction, according to the Unicode bidirectional algorithm.
	@(link_name = "pango_find_base_dir")
	find_base_dir :: proc(text: cstring, length: c.int) -> Direction ---
	// Locates a paragraph boundary in @text.
	//
	// A boundary is caused by delimiter characters, such as
	// a newline, carriage return, carriage return-newline pair,
	// or Unicode paragraph separator character.
	//
	// The index of the run of delimiters is returned in
	// @paragraph_delimiter_index. The index of the start of the
	// next paragraph (index after all delimiters) is stored n
	// @next_paragraph_start.
	//
	// If no delimiters are found, both @paragraph_delimiter_index
	// and @next_paragraph_start are filled with the length of @text
	// (an index one off the end).
	@(link_name = "pango_find_paragraph_boundary")
	find_paragraph_boundary_c :: proc(text: cstring, length: c.int, paragraph_delimiter_index: ^c.int, next_paragraph_start: ^c.int) ---
	// Creates a new font description from a string representation.
	//
	// The string must have the form
	//
	//     [FAMILY-LIST] [STYLE-OPTIONS] [SIZE] [VARIATIONS] [FEATURES]
	//
	// where FAMILY-LIST is a comma-separated list of families optionally
	// terminated by a comma, STYLE_OPTIONS is a whitespace-separated list
	// of words where each word describes one of style, variant, weight,
	// stretch, or gravity, and SIZE is a decimal number (size in points)
	// or optionally followed by the unit modifier "px" for absolute size.
	//
	// The following words are understood as styles:
	// "Normal", "Roman", "Oblique", "Italic".
	//
	// The following words are understood as variants:
	// "Small-Caps", "All-Small-Caps", "Petite-Caps", "All-Petite-Caps",
	// "Unicase", "Title-Caps".
	//
	// The following words are understood as weights:
	// "Thin", "Ultra-Light", "Extra-Light", "Light", "Semi-Light",
	// "Demi-Light", "Book", "Regular", "Medium", "Semi-Bold", "Demi-Bold",
	// "Bold", "Ultra-Bold", "Extra-Bold", "Heavy", "Black", "Ultra-Black",
	// "Extra-Black".
	//
	// The following words are understood as stretch values:
	// "Ultra-Condensed", "Extra-Condensed", "Condensed", "Semi-Condensed",
	// "Semi-Expanded", "Expanded", "Extra-Expanded", "Ultra-Expanded".
	//
	// The following words are understood as gravity values:
	// "Not-Rotated", "South", "Upside-Down", "North", "Rotated-Left",
	// "East", "Rotated-Right", "West".
	//
	// The following words are understood as color values:
	// "With-Color", "Without-Color".
	//
	// VARIATIONS is a comma-separated list of font variations
	// of the form @‍axis1=value,axis2=value,...
	//
	// FEATURES is a comma-separated list of font features of the form
	// \#‍feature1=value,feature2=value,...
	// The =value part can be ommitted if the value is 1.
	//
	// Any one of the options may be absent. If FAMILY-LIST is absent, then
	// the family_name field of the resulting font description will be
	// initialized to %NULL. If STYLE-OPTIONS is missing, then all style
	// options will be set to the default values. If SIZE is missing, the
	// size in the resulting font description will be set to 0.
	//
	// A typical example:
	//
	//     Cantarell Italic Light 15 @‍wght=200 #‍tnum=1
	// return transfer: full, nullable: false
	@(link_name = "pango_font_description_from_string")
	font_description_from_string :: proc(str: cstring) -> ^FontDescription ---
	// Computes a `PangoLogAttr` for each character in @text.
	//
	// The @attrs array must have one `PangoLogAttr` for
	// each position in @text; if @text contains N characters,
	// it has N+1 positions, including the last position at the
	// end of the text. @text should be an entire paragraph;
	// logical attributes can't be computed without context
	// (for example you need to see spaces on either side of
	// a word to know the word is a word).
	@(link_name = "pango_get_log_attrs")
	get_log_attrs :: proc(text: cstring, length: c.int, level: c.int, language: ^Language, attrs: [^]LogAttr, attrs_len: c.int) ---
	// Returns the mirrored character of a Unicode character.
	//
	// Mirror characters are determined by the Unicode mirrored property.
	@(link_name = "pango_get_mirror_char")
	get_mirror_char_c :: proc(ch: rune, mirrored_ch: ^rune) -> b32 ---
	// Finds the gravity that best matches the rotation component
	// in a `PangoMatrix`.
	@(link_name = "pango_gravity_get_for_matrix")
	gravity_get_for_matrix :: proc(matrix_: ^Matrix) -> Gravity ---
	// Returns the gravity to use in laying out a `PangoItem`.
	//
	// The gravity is determined based on the script, base gravity, and hint.
	//
	// If @base_gravity is %PANGO_GRAVITY_AUTO, it is first replaced with the
	// preferred gravity of @script.  To get the preferred gravity of a script,
	// pass %PANGO_GRAVITY_AUTO and %PANGO_GRAVITY_HINT_STRONG in.
	@(link_name = "pango_gravity_get_for_script")
	gravity_get_for_script :: proc(script: Script, base_gravity: Gravity, hint: GravityHint) -> Gravity ---
	// Returns the gravity to use in laying out a single character
	// or `PangoItem`.
	//
	// The gravity is determined based on the script, East Asian width,
	// base gravity, and hint,
	//
	// This function is similar to [func@Pango.Gravity.get_for_script] except
	// that this function makes a distinction between narrow/half-width and
	// wide/full-width characters also. Wide/full-width characters always
	// stand *upright*, that is, they always take the base gravity,
	// whereas narrow/full-width characters are always rotated in vertical
	// context.
	//
	// If @base_gravity is %PANGO_GRAVITY_AUTO, it is first replaced with the
	// preferred gravity of @script.
	@(link_name = "pango_gravity_get_for_script_and_width")
	gravity_get_for_script_and_width :: proc(script: Script, wide: b32, base_gravity: Gravity, hint: GravityHint) -> Gravity ---
	// Converts a `PangoGravity` value to its natural rotation in radians.
	//
	// Note that [method@Pango.Matrix.rotate] takes angle in degrees, not radians.
	// So, to call [method@Pango.Matrix,rotate] with the output of this function
	// you should multiply it by (180. / G_PI).
	@(link_name = "pango_gravity_to_rotation")
	gravity_to_rotation :: proc(gravity: Gravity) -> c.double ---
	// Checks if a character that should not be normally rendered.
	//
	// This includes all Unicode characters with "ZERO WIDTH" in their name,
	// as well as *bidi* formatting characters, and a few other ones.
	//
	// This is totally different from [func@GLib.unichar_iszerowidth] and is at best misnamed.
	@(link_name = "pango_is_zero_width")
	is_zero_width :: proc(ch: rune) -> b32 ---
	// Breaks a piece of text into segments with consistent directional
	// level and font.
	//
	// Each byte of @text will be contained in exactly one of the items in the
	// returned list; the generated list of items will be in logical order (the
	// start offsets of the items are ascending).
	//
	// @cached_iter should be an iterator over @attrs currently positioned
	// at a range before or containing @start_index; @cached_iter will be
	// advanced to the range covering the position just after
	// @start_index + @length. (i.e. if itemizing in a loop, just keep passing
	// in the same @cached_iter).
	// return transfer: full, nullable: false
	@(link_name = "pango_itemize")
	itemize :: proc(context_: ^Context, text: cstring, start_index: c.int, length: c.int, attrs: ^AttrList, cached_iter: ^AttrIterator) -> ^glib.List ---
	// Like `pango_itemize()`, but with an explicitly specified base direction.
	//
	// The base direction is used when computing bidirectional levels.
	// [func@itemize] gets the base direction from the `PangoContext`
	// (see [method@Pango.Context.set_base_dir]).
	// return transfer: full, nullable: false
	@(link_name = "pango_itemize_with_base_dir")
	itemize_with_base_dir :: proc(context_: ^Context, base_dir: Direction, text: cstring, start_index: c.int, length: c.int, attrs: ^AttrList, cached_iter: ^AttrIterator) -> ^glib.List ---
	// Convert a language tag to a `PangoLanguage`.
	//
	// The language tag must be in a RFC-3066 format. `PangoLanguage` pointers
	// can be efficiently copied (copy the pointer) and compared with other
	// language tags (compare the pointer.)
	//
	// This function first canonicalizes the string by converting it to
	// lowercase, mapping '_' to '-', and stripping all characters other
	// than letters and '-'.
	//
	// Use [func@Pango.Language.get_default] if you want to get the
	// `PangoLanguage` for the current locale of the process.
	// return transfer: none, nullable: true
	@(link_name = "pango_language_from_string")
	language_from_string :: proc(language: cstring) -> ^Language ---
	// Returns the `PangoLanguage` for the current locale of the process.
	//
	// On Unix systems, this is the return value is derived from
	// `setlocale (LC_CTYPE, NULL)`, and the user can
	// affect this through the environment variables LC_ALL, LC_CTYPE or
	// LANG (checked in that order). The locale string typically is in
	// the form lang_COUNTRY, where lang is an ISO-639 language code, and
	// COUNTRY is an ISO-3166 country code. For instance, sv_FI for
	// Swedish as written in Finland or pt_BR for Portuguese as written in
	// Brazil.
	//
	// On Windows, the C library does not use any such environment
	// variables, and setting them won't affect the behavior of functions
	// like ctime(). The user sets the locale through the Regional Options
	// in the Control Panel. The C library (in the setlocale() function)
	// does not use country and language codes, but country and language
	// names spelled out in English.
	// However, this function does check the above environment
	// variables, and does return a Unix-style locale string based on
	// either said environment variables or the thread's current locale.
	//
	// Your application should call `setlocale(LC_ALL, "")` for the user
	// settings to take effect. GTK does this in its initialization
	// functions automatically (by calling gtk_set_locale()).
	// See the setlocale() manpage for more details.
	//
	// Note that the default language can change over the life of an application.
	//
	// Also note that this function will not do the right thing if you
	// use per-thread locales with uselocale(). In that case, you should
	// just call pango_language_from_string() yourself.
	@(link_name = "pango_language_get_default")
	language_get_default :: proc() -> ^Language ---
	// Returns the list of languages that the user prefers.
	//
	// The list is specified by the `PANGO_LANGUAGE` or `LANGUAGE`
	// environment variables, in order of preference. Note that this
	// list does not necessarily include the language returned by
	// [func@Pango.Language.get_default].
	//
	// When choosing language-specific resources, such as the sample
	// text returned by [method@Pango.Language.get_sample_string],
	// you should first try the default language, followed by the
	// languages returned by this function.
	// return transfer: none, nullable: true
	@(link_name = "pango_language_get_preferred")
	language_get_preferred :: proc() -> [^]^Language ---
	@(link_name = "pango_layout_deserialize_error_quark")
	layout_deserialize_error_quark :: proc() -> glib.Quark ---
	// Return the bidirectional embedding levels of the input paragraph.
	//
	// The bidirectional embedding levels are defined by the [Unicode Bidirectional
	// Algorithm](http://www.unicode.org/reports/tr9/).
	//
	// If the input base direction is a weak direction, the direction of the
	// characters in the text will determine the final resolved direction.
	// return transfer: full, nullable: false
	@(link_name = "pango_log2vis_get_embedding_levels")
	log2vis_get_embedding_levels :: proc(text: cstring, length: c.int, pbase_dir: ^Direction) -> [^]u8 ---
	// Finishes parsing markup.
	//
	// After feeding a Pango markup parser some data with [method@GLib.MarkupParseContext.parse],
	// use this function to get the list of attributes and text out of the
	// markup. This function will not free @context, use [method@GLib.MarkupParseContext.free]
	// to do so.
	@(link_name = "pango_markup_parser_finish")
	markup_parser_finish_c :: proc(context_: ^glib.MarkupParseContext, attr_list: ^^AttrList, text: ^cstring, accel_char: ^rune, error_: ^^glib.Error) -> b32 ---
	// Incrementally parses marked-up text to create a plain-text string
	// and an attribute list.
	//
	// See the [Pango Markup](pango_markup.html) docs for details about the
	// supported markup.
	//
	// If @accel_marker is nonzero, the given character will mark the
	// character following it as an accelerator. For example, @accel_marker
	// might be an ampersand or underscore. All characters marked
	// as an accelerator will receive a %PANGO_UNDERLINE_LOW attribute,
	// and the first character so marked will be returned in @accel_char,
	// when calling [func@markup_parser_finish]. Two @accel_marker characters
	// following each other produce a single literal @accel_marker character.
	//
	// To feed markup to the parser, use [method@GLib.MarkupParseContext.parse]
	// on the returned [struct@GLib.MarkupParseContext]. When done with feeding markup
	// to the parser, use [func@markup_parser_finish] to get the data out
	// of it, and then use [method@GLib.MarkupParseContext.free] to free it.
	//
	// This function is designed for applications that read Pango markup
	// from streams. To simply parse a string containing Pango markup,
	// the [func@Pango.parse_markup] API is recommended instead.
	@(link_name = "pango_markup_parser_new")
	markup_parser_new :: proc(accel_marker: rune) -> ^glib.MarkupParseContext ---
	// Parses an enum type and stores the result in @value.
	//
	// If @str does not match the nick name of any of the possible values
	// for the enum and is not an integer, %FALSE is returned, a warning
	// is issued if @warn is %TRUE, and a string representing the list of
	// possible values is stored in @possible_values. The list is
	// slash-separated, eg. "none/start/middle/end".
	//
	// If failed and @possible_values is not %NULL, returned string should
	// be freed using g_free().
	@(link_name = "pango_parse_enum")
	parse_enum_c :: proc(type_: c.size_t, str: cstring, value: ^c.int, warn: b32, possible_values: ^cstring) -> b32 ---
	// Parses marked-up text to create a plain-text string and an attribute list.
	//
	// See the [Pango Markup](pango_markup.html) docs for details about the
	// supported markup.
	//
	// If @accel_marker is nonzero, the given character will mark the
	// character following it as an accelerator. For example, @accel_marker
	// might be an ampersand or underscore. All characters marked
	// as an accelerator will receive a %PANGO_UNDERLINE_LOW attribute,
	// and the first character so marked will be returned in @accel_char.
	// Two @accel_marker characters following each other produce a single
	// literal @accel_marker character.
	//
	// To parse a stream of pango markup incrementally, use [func@markup_parser_new].
	//
	// If any error happens, none of the output arguments are touched except
	// for @error.
	@(link_name = "pango_parse_markup")
	parse_markup_c :: proc(markup_text: cstring, length: c.int, accel_marker: rune, attr_list: ^^AttrList, text: ^cstring, accel_char: ^rune, error_: ^^glib.Error) -> b32 ---
	// Parses a font stretch.
	//
	// The allowed values are
	// "ultra_condensed", "extra_condensed", "condensed",
	// "semi_condensed", "normal", "semi_expanded", "expanded",
	// "extra_expanded" and "ultra_expanded". Case variations are
	// ignored and the '_' characters may be omitted.
	@(link_name = "pango_parse_stretch")
	parse_stretch_c :: proc(str: cstring, stretch: ^Stretch, warn: b32) -> b32 ---
	// Parses a font style.
	//
	// The allowed values are "normal", "italic" and "oblique", case
	// variations being
	// ignored.
	@(link_name = "pango_parse_style")
	parse_style_c :: proc(str: cstring, style: ^Style, warn: b32) -> b32 ---
	// Parses a font variant.
	//
	// The allowed values are "normal", "small-caps", "all-small-caps",
	// "petite-caps", "all-petite-caps", "unicase" and "title-caps",
	// case variations being ignored.
	@(link_name = "pango_parse_variant")
	parse_variant_c :: proc(str: cstring, variant: ^Variant, warn: b32) -> b32 ---
	// Parses a font weight.
	//
	// The allowed values are "heavy",
	// "ultrabold", "bold", "normal", "light", "ultraleight"
	// and integers. Case variations are ignored.
	@(link_name = "pango_parse_weight")
	parse_weight_c :: proc(str: cstring, weight: ^Weight, warn: b32) -> b32 ---
	// Quantizes the thickness and position of a line to whole device pixels.
	//
	// This is typically used for underline or strikethrough. The purpose of
	// this function is to avoid such lines looking blurry.
	//
	// Care is taken to make sure @thickness is at least one pixel when this
	// function returns, but returned @position may become zero as a result
	// of rounding.
	@(link_name = "pango_quantize_line_geometry")
	quantize_line_geometry :: proc(thickness: ^c.int, position: ^c.int) ---
	// Reads an entire line from a file into a buffer.
	//
	// Lines may be delimited with '\n', '\r', '\n\r', or '\r\n'. The delimiter
	// is not written into the buffer. Text after a '#' character is treated as
	// a comment and skipped. '\' can be used to escape a # character.
	// '\' proceeding a line delimiter combines adjacent lines. A '\' proceeding
	// any other character is ignored and written into the output buffer
	// unmodified.
	@(link_name = "pango_read_line")
	read_line :: proc(stream: ^rawptr, str: ^glib.String) -> c.int ---
	// Reorder items from logical order to visual order.
	//
	// The visual order is determined from the associated directional
	// levels of the items. The original list is unmodified.
	//
	// (Please open a bug if you use this function.
	//  It is not a particularly convenient interface, and the code
	//  is duplicated elsewhere in Pango for that reason.)
	// return transfer: full, nullable: false
	@(link_name = "pango_reorder_items")
	reorder_items :: proc(items: ^glib.List) -> ^glib.List ---
	// Scans an integer.
	//
	// Leading white space is skipped.
	@(link_name = "pango_scan_int")
	scan_int :: proc(pos: ^cstring, out: ^c.int) -> b32 ---
	// Scans a string into a `GString` buffer.
	//
	// The string may either be a sequence of non-white-space characters,
	// or a quoted string with '"'. Instead a quoted string, '\"' represents
	// a literal quote. Leading white space outside of quotes is skipped.
	@(link_name = "pango_scan_string")
	scan_string :: proc(pos: ^cstring, out: ^glib.String) -> b32 ---
	// Scans a word into a `GString` buffer.
	//
	// A word consists of [A-Za-z_] followed by zero or more
	// [A-Za-z_0-9]. Leading white space is skipped.
	@(link_name = "pango_scan_word")
	scan_word :: proc(pos: ^cstring, out: ^glib.String) -> b32 ---
	// Looks up the script for a particular character.
	//
	// The script of a character is defined by
	// [Unicode Standard Annex 24: Script names](http://www.unicode.org/reports/tr24/).
	//
	// No check is made for @ch being a valid Unicode character; if you pass
	// in invalid character, the result is undefined.
	//
	// Note that while the return type of this function is declared
	// as `PangoScript`, as of Pango 1.18, this function simply returns
	// the return value of [func@GLib.unichar_get_script]. Callers must be
	// prepared to handle unknown values.
	@(link_name = "pango_script_for_unichar")
	script_for_unichar :: proc(ch: rune) -> Script ---
	// Finds a language tag that is reasonably representative of @script.
	//
	// The language will usually be the most widely spoken or used language
	// written in that script: for instance, the sample language for
	// %PANGO_SCRIPT_CYRILLIC is ru (Russian), the sample language for
	// %PANGO_SCRIPT_ARABIC is ar.
	//
	// For some scripts, no sample language will be returned because
	// there is no language that is sufficiently representative. The
	// best example of this is %PANGO_SCRIPT_HAN, where various different
	// variants of written Chinese, Japanese, and Korean all use
	// significantly different sets of Han characters and forms
	// of shared characters. No sample language can be provided
	// for many historical scripts as well.
	//
	// As of 1.18, this function checks the environment variables
	// `PANGO_LANGUAGE` and `LANGUAGE` (checked in that order) first.
	// If one of them is set, it is parsed as a list of language tags
	// separated by colons or other separators. This function
	// will return the first language in the parsed list that Pango
	// believes may use @script for writing. This last predicate
	// is tested using [method@Pango.Language.includes_script]. This can
	// be used to control Pango's font selection for non-primary
	// languages. For example, a `PANGO_LANGUAGE` enviroment variable
	// set to "en:fa" makes Pango choose fonts suitable for Persian (fa)
	// instead of Arabic (ar) when a segment of Arabic text is found
	// in an otherwise non-Arabic text. The same trick can be used to
	// choose a default language for %PANGO_SCRIPT_HAN when setting
	// context language is not feasible.
	// return transfer: full, nullable: true
	@(link_name = "pango_script_get_sample_language")
	script_get_sample_language :: proc(script: Script) -> ^Language ---
	// Convert the characters in @text into glyphs.
	//
	// Given a segment of text and the corresponding `PangoAnalysis` structure
	// returned from [func@Pango.itemize], convert the characters into glyphs. You
	// may also pass in only a substring of the item from [func@Pango.itemize].
	//
	// It is recommended that you use [func@Pango.shape_full] instead, since
	// that API allows for shaping interaction happening across text item
	// boundaries.
	//
	// Some aspects of hyphen insertion and text transformation (in particular,
	// capitalization) require log attrs, and thus can only be handled by
	// [func@Pango.shape_item].
	//
	// Note that the extra attributes in the @analyis that is returned from
	// [func@Pango.itemize] have indices that are relative to the entire paragraph,
	// so you need to subtract the item offset from their indices before
	// calling [func@Pango.shape].
	@(link_name = "pango_shape")
	shape_c :: proc(text: cstring, length: c.int, analysis: ^Analysis, glyphs: ^GlyphString) ---
	// Convert the characters in @text into glyphs.
	//
	// Given a segment of text and the corresponding `PangoAnalysis` structure
	// returned from [func@Pango.itemize], convert the characters into glyphs.
	// You may also pass in only a substring of the item from [func@Pango.itemize].
	//
	// This is similar to [func@Pango.shape], except it also can optionally take
	// the full paragraph text as input, which will then be used to perform
	// certain cross-item shaping interactions. If you have access to the broader
	// text of which @item_text is part of, provide the broader text as
	// @paragraph_text. If @paragraph_text is %NULL, item text is used instead.
	//
	// Some aspects of hyphen insertion and text transformation (in particular,
	// capitalization) require log attrs, and thus can only be handled by
	// [func@Pango.shape_item].
	//
	// Note that the extra attributes in the @analyis that is returned from
	// [func@Pango.itemize] have indices that are relative to the entire paragraph,
	// so you do not pass the full paragraph text as @paragraph_text, you need
	// to subtract the item offset from their indices before calling
	// [func@Pango.shape_full].
	@(link_name = "pango_shape_full")
	shape_full_c :: proc(item_text: cstring, item_length: c.int, paragraph_text: cstring, paragraph_length: c.int, analysis: ^Analysis, glyphs: ^GlyphString) ---
	// Convert the characters in @item into glyphs.
	//
	// This is similar to [func@Pango.shape_with_flags], except it takes a
	// `PangoItem` instead of separate @item_text and @analysis arguments.
	//
	// It also takes @log_attrs, which are needed for implementing some aspects
	// of hyphen insertion and text transforms (in particular, capitalization).
	//
	// Note that the extra attributes in the @analyis that is returned from
	// [func@Pango.itemize] have indices that are relative to the entire paragraph,
	// so you do not pass the full paragraph text as @paragraph_text, you need
	// to subtract the item offset from their indices before calling
	// [func@Pango.shape_with_flags].
	@(link_name = "pango_shape_item")
	shape_item_c :: proc(item: ^Item, paragraph_text: cstring, paragraph_length: c.int, log_attrs: ^LogAttr, glyphs: ^GlyphString, flags: ShapeFlags) ---
	// Convert the characters in @text into glyphs.
	//
	// Given a segment of text and the corresponding `PangoAnalysis` structure
	// returned from [func@Pango.itemize], convert the characters into glyphs.
	// You may also pass in only a substring of the item from [func@Pango.itemize].
	//
	// This is similar to [func@Pango.shape_full], except it also takes flags
	// that can influence the shaping process.
	//
	// Some aspects of hyphen insertion and text transformation (in particular,
	// capitalization) require log attrs, and thus can only be handled by
	// [func@Pango.shape_item].
	//
	// Note that the extra attributes in the @analyis that is returned from
	// [func@Pango.itemize] have indices that are relative to the entire paragraph,
	// so you do not pass the full paragraph text as @paragraph_text, you need
	// to subtract the item offset from their indices before calling
	// [func@Pango.shape_with_flags].
	@(link_name = "pango_shape_with_flags")
	shape_with_flags_c :: proc(item_text: cstring, item_length: c.int, paragraph_text: cstring, paragraph_length: c.int, analysis: ^Analysis, glyphs: ^GlyphString, flags: ShapeFlags) ---
	// Skips 0 or more characters of white space.
	@(link_name = "pango_skip_space")
	skip_space :: proc(pos: ^cstring) -> b32 ---
	// Splits a %G_SEARCHPATH_SEPARATOR-separated list of files, stripping
	// white space and substituting ~/ with $HOME/.
	// return transfer: full, nullable: false
	@(link_name = "pango_split_file_list")
	split_file_list :: proc(str: cstring) -> [^]cstring ---
	// Deserializes a `PangoTabArray` from a string.
	//
	// This is the counterpart to [method@Pango.TabArray.to_string].
	// See that functions for details about the format.
	// return transfer: full, nullable: true
	@(link_name = "pango_tab_array_from_string")
	tab_array_from_string :: proc(text: cstring) -> ^TabArray ---
	// Apply language-specific tailoring to the breaks in @attrs.
	//
	// The line breaks are assumed to have been produced by [func@Pango.default_break].
	//
	// If @offset is not -1, it is used to apply attributes from @analysis that are
	// relevant to line breaking.
	//
	// Note that it is better to pass -1 for @offset and use [func@Pango.attr_break]
	// to apply attributes to the whole paragraph.
	@(link_name = "pango_tailor_break")
	tailor_break :: proc(text: cstring, length: c.int, analysis: ^Analysis, offset: c.int, attrs: [^]LogAttr, attrs_len: c.int) ---
	// Trims leading and trailing whitespace from a string.
	// return transfer: full, nullable: false
	@(link_name = "pango_trim_string")
	trim_string :: proc(str: cstring) -> cstring ---
	// Determines the inherent direction of a character.
	//
	// The inherent direction is either `PANGO_DIRECTION_LTR`, `PANGO_DIRECTION_RTL`,
	// or `PANGO_DIRECTION_NEUTRAL`.
	//
	// This function is useful to categorize characters into left-to-right
	// letters, right-to-left letters, and everything else. If full Unicode
	// bidirectional type of a character is needed, [func@Pango.BidiType.for_unichar]
	// can be used instead.
	@(link_name = "pango_unichar_direction")
	unichar_direction :: proc(ch: rune) -> Direction ---
	// Converts a floating-point number to Pango units.
	//
	// The conversion is done by multiplying @d by %PANGO_SCALE and
	// rounding the result to nearest integer.
	@(link_name = "pango_units_from_double")
	units_from_double :: proc(d: c.double) -> c.int ---
	// Converts a number in Pango units to floating-point.
	//
	// The conversion is done by dividing @i by %PANGO_SCALE.
	@(link_name = "pango_units_to_double")
	units_to_double :: proc(i: c.int) -> c.double ---
	// Returns the encoded version of Pango available at run-time.
	//
	// This is similar to the macro %PANGO_VERSION except that the macro
	// returns the encoded version available at compile-time. A version
	// number can be encoded into an integer using PANGO_VERSION_ENCODE().
	@(link_name = "pango_version")
	version :: proc() -> c.int ---
	// Checks that the Pango library in use is compatible with the
	// given version.
	//
	// Generally you would pass in the constants %PANGO_VERSION_MAJOR,
	// %PANGO_VERSION_MINOR, %PANGO_VERSION_MICRO as the three arguments
	// to this function; that produces a check that the library in use at
	// run-time is compatible with the version of Pango the application or
	// module was compiled against.
	//
	// Compatibility is defined by two things: first the version
	// of the running library is newer than the version
	// @required_major.required_minor.@required_micro. Second
	// the running library must be binary compatible with the
	// version @required_major.required_minor.@required_micro
	// (same major version.)
	//
	// For compile-time version checking use PANGO_VERSION_CHECK().
	// return transfer: none, nullable: true
	@(link_name = "pango_version_check")
	version_check :: proc(required_major: c.int, required_minor: c.int, required_micro: c.int) -> cstring ---
	// Returns the version of Pango available at run-time.
	//
	// This is similar to the macro %PANGO_VERSION_STRING except that the
	// macro returns the version available at compile-time.
	@(link_name = "pango_version_string")
	version_string :: proc() -> cstring ---
	@(link_name = "pango_alignment_get_type")
	alignment_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_attr_type_get_type")
	attr_type_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_baseline_shift_get_type")
	baseline_shift_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_bidi_type_get_type")
	bidi_type_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_coverage_level_get_type")
	coverage_level_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_direction_get_type")
	direction_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_ellipsize_mode_get_type")
	ellipsize_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_font_color_get_type")
	font_color_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_font_scale_get_type")
	font_scale_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_gravity_get_type")
	gravity_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_gravity_hint_get_type")
	gravity_hint_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_layout_deserialize_error_get_type")
	layout_deserialize_error_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_overline_get_type")
	overline_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_render_part_get_type")
	render_part_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_script_get_type")
	script_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_stretch_get_type")
	stretch_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_style_get_type")
	style_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_tab_align_get_type")
	tab_align_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_text_transform_get_type")
	text_transform_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_underline_get_type")
	underline_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_variant_get_type")
	variant_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_weight_get_type")
	weight_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_width_get_type")
	width_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_wrap_mode_get_type")
	wrap_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_font_mask_get_type")
	font_mask_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_layout_deserialize_flags_get_type")
	layout_deserialize_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_layout_serialize_flags_get_type")
	layout_serialize_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_render_component_get_type")
	render_component_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_shape_flags_get_type")
	shape_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_show_flags_get_type")
	show_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "pango_attr_iterator_get_type")
	attr_iterator_get_type :: proc() -> c.size_t ---
	// Copy a `PangoAttrIterator`.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_iterator_copy")
	attr_iterator_copy :: proc(iterator: ^AttrIterator) -> ^AttrIterator ---
	// Destroy a `PangoAttrIterator` and free all associated memory.
	@(link_name = "pango_attr_iterator_destroy")
	attr_iterator_destroy :: proc(iterator: ^AttrIterator) ---
	// Find the current attribute of a particular type
	// at the iterator location.
	//
	// When multiple attributes of the same type overlap,
	// the attribute whose range starts closest to the
	// current location is used.
	// return transfer: none, nullable: true
	@(link_name = "pango_attr_iterator_get")
	attr_iterator_get :: proc(iterator: ^AttrIterator, type_: AttrType) -> ^Attribute ---
	// Gets a list of all attributes at the current position of the
	// iterator.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_iterator_get_attrs")
	attr_iterator_get_attrs :: proc(iterator: ^AttrIterator) -> ^glib.SList ---
	// Get the font and other attributes at the current
	// iterator position.
	@(link_name = "pango_attr_iterator_get_font")
	attr_iterator_get_font_c :: proc(iterator: ^AttrIterator, desc: ^FontDescription, language: ^^Language, extra_attrs: ^^glib.SList) ---
	// Advance the iterator until the next change of style.
	@(link_name = "pango_attr_iterator_next")
	attr_iterator_next :: proc(iterator: ^AttrIterator) -> b32 ---
	// Get the range of the current segment.
	//
	// Note that the stored return values are signed, not unsigned
	// like the values in `PangoAttribute`. To deal with this API
	// oversight, stored return values that wouldn't fit into
	// a signed integer are clamped to %G_MAXINT.
	@(link_name = "pango_attr_iterator_range")
	attr_iterator_range_c :: proc(iterator: ^AttrIterator, start: ^c.int, end: ^c.int) ---
	@(link_name = "pango_attr_list_get_type")
	attr_list_get_type :: proc() -> c.size_t ---
	// Create a new empty attribute list with a reference
	// count of one.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_list_new")
	attr_list_new :: proc() -> ^AttrList ---
	// Insert the given attribute into the `PangoAttrList`.
	//
	// It will replace any attributes of the same type
	// on that segment and be merged with any adjoining
	// attributes that are identical.
	//
	// This function is slower than [method@Pango.AttrList.insert]
	// for creating an attribute list in order (potentially
	// much slower for large lists). However,
	// [method@Pango.AttrList.insert] is not suitable for
	// continually changing a set of attributes since it
	// never removes or combines existing attributes.
	@(link_name = "pango_attr_list_change")
	attr_list_change :: proc(list: ^AttrList, attr: ^Attribute) ---
	// Copy @list and return an identical new list.
	// return transfer: full, nullable: true
	@(link_name = "pango_attr_list_copy")
	attr_list_copy :: proc(list: ^AttrList) -> ^AttrList ---
	// Checks whether @list and @other_list contain the same
	// attributes and whether those attributes apply to the
	// same ranges.
	//
	// Beware that this will return wrong values if any list
	// contains duplicates.
	@(link_name = "pango_attr_list_equal")
	attr_list_equal :: proc(list: ^AttrList, other_list: ^AttrList) -> b32 ---
	// Given a `PangoAttrList` and callback function, removes
	// any elements of @list for which @func returns %TRUE and
	// inserts them into a new list.
	// return transfer: full, nullable: true
	@(link_name = "pango_attr_list_filter")
	attr_list_filter :: proc(list: ^AttrList, func: AttrFilterFunc, data: rawptr) -> ^AttrList ---
	// Gets a list of all attributes in @list.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_list_get_attributes")
	attr_list_get_attributes :: proc(list: ^AttrList) -> ^glib.SList ---
	// Create a iterator initialized to the beginning of the list.
	//
	// @list must not be modified until this iterator is freed.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_list_get_iterator")
	attr_list_get_iterator :: proc(list: ^AttrList) -> ^AttrIterator ---
	// Insert the given attribute into the `PangoAttrList`.
	//
	// It will be inserted after all other attributes with a
	// matching @start_index.
	@(link_name = "pango_attr_list_insert")
	attr_list_insert :: proc(list: ^AttrList, attr: ^Attribute) ---
	// Insert the given attribute into the `PangoAttrList`.
	//
	// It will be inserted before all other attributes with a
	// matching @start_index.
	@(link_name = "pango_attr_list_insert_before")
	attr_list_insert_before :: proc(list: ^AttrList, attr: ^Attribute) ---
	// Increase the reference count of the given attribute
	// list by one.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_list_ref")
	attr_list_ref :: proc(list: ^AttrList) -> ^AttrList ---
	// This function opens up a hole in @list, fills it
	// in with attributes from the left, and then merges
	// @other on top of the hole.
	//
	// This operation is equivalent to stretching every attribute
	// that applies at position @pos in @list by an amount @len,
	// and then calling [method@Pango.AttrList.change] with a copy
	// of each attribute in @other in sequence (offset in position
	// by @pos, and limited in length to @len).
	//
	// This operation proves useful for, for instance, inserting
	// a pre-edit string in the middle of an edit buffer.
	//
	// For backwards compatibility, the function behaves differently
	// when @len is 0. In this case, the attributes from @other are
	// not imited to @len, and are just overlayed on top of @list.
	//
	// This mode is useful for merging two lists of attributes together.
	@(link_name = "pango_attr_list_splice")
	attr_list_splice :: proc(list: ^AttrList, other: ^AttrList, pos: c.int, len_: c.int) ---
	// Serializes a `PangoAttrList` to a string.
	//
	// In the resulting string, serialized attributes are separated by newlines or commas.
	// Individual attributes are serialized to a string of the form
	//
	//     [START END] TYPE VALUE
	//
	// Where START and END are the indices (with -1 being accepted in place
	// of MAXUINT), TYPE is the nickname of the attribute value type, e.g.
	// _weight_ or _stretch_, and the value is serialized according to its type:
	//
	// Optionally, START and END can be omitted to indicate unlimited extent.
	//
	// - enum values as nick or numeric value
	// - boolean values as _true_ or _false_
	// - integers and floats as numbers
	// - strings as string, optionally quoted
	// - font features as quoted string
	// - PangoLanguage as string
	// - PangoFontDescription as serialized by [method@Pango.FontDescription.to_string], quoted
	// - PangoColor as serialized by [method@Pango.Color.to_string]
	//
	// Examples:
	//
	//     0 10 foreground red, 5 15 weight bold, 0 200 font-desc "Sans 10"
	//
	//     0 -1 weight 700
	//     0 100 family Times
	//
	//     weight bold
	//
	// To parse the returned value, use [func@Pango.AttrList.from_string].
	//
	// Note that shape attributes can not be serialized.
	// return transfer: full, nullable: false
	@(link_name = "pango_attr_list_to_string")
	attr_list_to_string :: proc(list: ^AttrList) -> cstring ---
	// Decrease the reference count of the given attribute
	// list by one.
	//
	// If the result is zero, free the attribute list
	// and the attributes it contains.
	@(link_name = "pango_attr_list_unref")
	attr_list_unref :: proc(list: ^AttrList) ---
	// Update indices of attributes in @list for a change in the
	// text they refer to.
	//
	// The change that this function applies is removing @remove
	// bytes at position @pos and inserting @add bytes instead.
	//
	// Attributes that fall entirely in the (@pos, @pos + @remove)
	// range are removed.
	//
	// Attributes that start or end inside the (@pos, @pos + @remove)
	// range are shortened to reflect the removal.
	//
	// Attributes start and end positions are updated if they are
	// behind @pos + @remove.
	@(link_name = "pango_attr_list_update")
	attr_list_update :: proc(list: ^AttrList, pos: c.int, remove: c.int, add: c.int) ---
	@(link_name = "pango_attribute_get_type")
	attribute_get_type :: proc() -> c.size_t ---
	// Returns the attribute cast to `PangoAttrColor`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_color")
	attribute_as_color :: proc(attr: ^Attribute) -> ^AttrColor ---
	// Returns the attribute cast to `PangoAttrFloat`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_float")
	attribute_as_float :: proc(attr: ^Attribute) -> ^AttrFloat ---
	// Returns the attribute cast to `PangoAttrFontDesc`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_font_desc")
	attribute_as_font_desc :: proc(attr: ^Attribute) -> ^AttrFontDesc ---
	// Returns the attribute cast to `PangoAttrFontFeatures`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_font_features")
	attribute_as_font_features :: proc(attr: ^Attribute) -> ^AttrFontFeatures ---
	// Returns the attribute cast to `PangoAttrInt`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_int")
	attribute_as_int :: proc(attr: ^Attribute) -> ^AttrInt ---
	// Returns the attribute cast to `PangoAttrLanguage`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_language")
	attribute_as_language :: proc(attr: ^Attribute) -> ^AttrLanguage ---
	// Returns the attribute cast to `PangoAttrShape`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_shape")
	attribute_as_shape :: proc(attr: ^Attribute) -> ^AttrShape ---
	// Returns the attribute cast to `PangoAttrSize`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_size")
	attribute_as_size :: proc(attr: ^Attribute) -> ^AttrSize ---
	// Returns the attribute cast to `PangoAttrString`.
	//
	// This is mainly useful for language bindings.
	// return transfer: none, nullable: true
	@(link_name = "pango_attribute_as_string")
	attribute_as_string :: proc(attr: ^Attribute) -> ^AttrString ---
	// Make a copy of an attribute.
	// return transfer: full, nullable: false
	@(link_name = "pango_attribute_copy")
	attribute_copy :: proc(attr: ^Attribute) -> ^Attribute ---
	// Destroy a `PangoAttribute` and free all associated memory.
	@(link_name = "pango_attribute_destroy")
	attribute_destroy :: proc(attr: ^Attribute) ---
	// Compare two attributes for equality.
	//
	// This compares only the actual value of the two
	// attributes and not the ranges that the attributes
	// apply to.
	@(link_name = "pango_attribute_equal")
	attribute_equal :: proc(attr1: ^Attribute, attr2: ^Attribute) -> b32 ---
	// Initializes @attr's klass to @klass, it's start_index to
	// %PANGO_ATTR_INDEX_FROM_TEXT_BEGINNING and end_index to
	// %PANGO_ATTR_INDEX_TO_TEXT_END such that the attribute applies
	// to the entire text by default.
	@(link_name = "pango_attribute_init")
	attribute_init :: proc(attr: ^Attribute, klass: ^AttrClass) ---
	@(link_name = "pango_color_get_type")
	color_get_type :: proc() -> c.size_t ---
	// Creates a copy of @src.
	//
	// The copy should be freed with [method@Pango.Color.free].
	// Primarily used by language bindings, not that useful
	// otherwise (since colors can just be copied by assignment
	// in C).
	// return transfer: full, nullable: true
	@(link_name = "pango_color_copy")
	color_copy :: proc(src: ^Color) -> ^Color ---
	// Frees a color allocated by [method@Pango.Color.copy].
	@(link_name = "pango_color_free")
	color_free :: proc(color: ^Color) ---
	// Fill in the fields of a color from a string specification.
	//
	// The string can either one of a large set of standard names.
	// (Taken from the CSS Color [specification](https://www.w3.org/TR/css-color-4/#named-colors),
	// or it can be a value in the form `#rgb`, `#rrggbb`,
	// `#rrrgggbbb` or `#rrrrggggbbbb`, where `r`, `g` and `b`
	// are hex digits of the red, green, and blue components
	// of the color, respectively. (White in the four forms is
	// `#fff`, `#ffffff`, `#fffffffff` and `#ffffffffffff`.)
	@(link_name = "pango_color_parse")
	color_parse :: proc(color: ^Color, spec: cstring) -> b32 ---
	// Fill in the fields of a color from a string specification.
	//
	// The string can either one of a large set of standard names.
	// (Taken from the CSS Color [specification](https://www.w3.org/TR/css-color-4/#named-colors),
	// or it can be a hexadecimal value in the form `#rgb`,
	// `#rrggbb`, `#rrrgggbbb` or `#rrrrggggbbbb` where `r`, `g`
	// and `b` are hex digits of the red, green, and blue components
	// of the color, respectively. (White in the four forms is
	// `#fff`, `#ffffff`, `#fffffffff` and `#ffffffffffff`.)
	//
	// Additionally, parse strings of the form `#rgba`, `#rrggbbaa`,
	// `#rrrrggggbbbbaaaa`, if @alpha is not %NULL, and set @alpha
	// to the value specified by the hex digits for `a`. If no alpha
	// component is found in @spec, @alpha is set to 0xffff (for a
	// solid color).
	@(link_name = "pango_color_parse_with_alpha")
	color_parse_with_alpha_c :: proc(color: ^Color, alpha: ^u16, spec: cstring) -> b32 ---
	// Returns a textual specification of @color.
	//
	// The string is in the hexadecimal form `#rrrrggggbbbb`,
	// where `r`, `g` and `b` are hex digits representing the
	// red, green, and blue components respectively.
	// return transfer: full, nullable: false
	@(link_name = "pango_color_to_string")
	color_to_string :: proc(color: ^Color) -> cstring ---
	@(link_name = "pango_font_description_get_type")
	font_description_get_type :: proc() -> c.size_t ---
	// Creates a new font description structure with all fields unset.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_description_new")
	font_description_new :: proc() -> ^FontDescription ---
	// Determines if the style attributes of @new_match are a closer match
	// for @desc than those of @old_match are, or if @old_match is %NULL,
	// determines if @new_match is a match at all.
	//
	// Approximate matching is done for weight, width and style; other style attributes
	// must match exactly. Style attributes are all attributes other than family
	// and size-related attributes. Approximate matching for style considers
	// %PANGO_STYLE_OBLIQUE and %PANGO_STYLE_ITALIC as matches, but not as good
	// a match as when the styles are equal.
	//
	// Note that @old_match must match @desc.
	@(link_name = "pango_font_description_better_match")
	font_description_better_match :: proc(desc: ^FontDescription, old_match: ^FontDescription, new_match: ^FontDescription) -> b32 ---
	// Make a copy of a `PangoFontDescription`.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_description_copy")
	font_description_copy :: proc(desc: ^FontDescription) -> ^FontDescription ---
	// Make a copy of a `PangoFontDescription`, but don't duplicate
	// allocated fields.
	//
	// This is like [method@Pango.FontDescription.copy], but only a shallow
	// copy is made of the family name and other allocated fields. The result
	// can only be used until @desc is modified or freed. This is meant
	// to be used when the copy is only needed temporarily.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_description_copy_static")
	font_description_copy_static :: proc(desc: ^FontDescription) -> ^FontDescription ---
	// Compares two font descriptions for equality.
	//
	// Two font descriptions are considered equal if the fonts they describe
	// are provably identical. This means that their masks do not have to match,
	// as long as other fields are all the same. (Two font descriptions may
	// result in identical fonts being loaded, but still compare %FALSE.)
	@(link_name = "pango_font_description_equal")
	font_description_equal :: proc(desc1: ^FontDescription, desc2: ^FontDescription) -> b32 ---
	// Frees a font description.
	@(link_name = "pango_font_description_free")
	font_description_free :: proc(desc: ^FontDescription) ---
	// Returns the color field of the font description.
	//
	// This field determines whether the font description should
	// match fonts that have color glyphs, or fonts that don't.
	@(link_name = "pango_font_description_get_color")
	font_description_get_color :: proc(desc: ^FontDescription) -> FontColor ---
	// Gets the family name field of a font description.
	//
	// See [method@Pango.FontDescription.set_family].
	// return transfer: none, nullable: true
	@(link_name = "pango_font_description_get_family")
	font_description_get_family :: proc(desc: ^FontDescription) -> cstring ---
	// Gets the features field of a font description.
	//
	// See [method@Pango.FontDescription.set_features].
	// return transfer: none, nullable: true
	@(link_name = "pango_font_description_get_features")
	font_description_get_features :: proc(desc: ^FontDescription) -> cstring ---
	// Gets the gravity field of a font description.
	//
	// See [method@Pango.FontDescription.set_gravity].
	@(link_name = "pango_font_description_get_gravity")
	font_description_get_gravity :: proc(desc: ^FontDescription) -> Gravity ---
	// Determines which fields in a font description have been set.
	@(link_name = "pango_font_description_get_set_fields")
	font_description_get_set_fields :: proc(desc: ^FontDescription) -> FontMask ---
	// Gets the size field of a font description.
	//
	// See [method@Pango.FontDescription.set_size].
	@(link_name = "pango_font_description_get_size")
	font_description_get_size :: proc(desc: ^FontDescription) -> c.int ---
	// Determines whether the size of the font is in points (not absolute)
	// or device units (absolute).
	//
	// See [method@Pango.FontDescription.set_size]
	// and [method@Pango.FontDescription.set_absolute_size].
	@(link_name = "pango_font_description_get_size_is_absolute")
	font_description_get_size_is_absolute :: proc(desc: ^FontDescription) -> b32 ---
	// Gets the stretch field of a font description.
	//
	// See [method@Pango.FontDescription.set_stretch].
	@(link_name = "pango_font_description_get_stretch")
	font_description_get_stretch :: proc(desc: ^FontDescription) -> Stretch ---
	// Gets the style field of a `PangoFontDescription`.
	//
	// See [method@Pango.FontDescription.set_style].
	@(link_name = "pango_font_description_get_style")
	font_description_get_style :: proc(desc: ^FontDescription) -> Style ---
	// Gets the variant field of a `PangoFontDescription`.
	//
	// See [method@Pango.FontDescription.set_variant].
	@(link_name = "pango_font_description_get_variant")
	font_description_get_variant :: proc(desc: ^FontDescription) -> Variant ---
	// Gets the variations field of a font description.
	//
	// See [method@Pango.FontDescription.set_variations].
	// return transfer: none, nullable: true
	@(link_name = "pango_font_description_get_variations")
	font_description_get_variations :: proc(desc: ^FontDescription) -> cstring ---
	// Gets the weight field of a font description.
	//
	// See [method@Pango.FontDescription.set_weight].
	@(link_name = "pango_font_description_get_weight")
	font_description_get_weight :: proc(desc: ^FontDescription) -> Weight ---
	// Gets the width field of a font description.
	//
	// See [method@Pango.FontDescription.set_width].
	@(link_name = "pango_font_description_get_width")
	font_description_get_width :: proc(desc: ^FontDescription) -> Width ---
	// Computes a hash of a `PangoFontDescription` structure.
	//
	// This is suitable to be used, for example, as an argument
	// to g_hash_table_new(). The hash value is independent of @desc->mask.
	@(link_name = "pango_font_description_hash")
	font_description_hash :: proc(desc: ^FontDescription) -> c.uint ---
	// Merges the fields that are set in @desc_to_merge into the fields in
	// @desc.
	//
	// If @replace_existing is %FALSE, only fields in @desc that
	// are not already set are affected. If %TRUE, then fields that are
	// already set will be replaced as well.
	//
	// If @desc_to_merge is %NULL, this function performs nothing.
	@(link_name = "pango_font_description_merge")
	font_description_merge :: proc(desc: ^FontDescription, desc_to_merge: ^FontDescription, replace_existing: b32) ---
	// Merges the fields that are set in @desc_to_merge into the fields in
	// @desc, without copying allocated fields.
	//
	// This is like [method@Pango.FontDescription.merge], but only a shallow copy
	// is made of the family name and other allocated fields. @desc can only
	// be used until @desc_to_merge is modified or freed. This is meant to
	// be used when the merged font description is only needed temporarily.
	@(link_name = "pango_font_description_merge_static")
	font_description_merge_static :: proc(desc: ^FontDescription, desc_to_merge: ^FontDescription, replace_existing: b32) ---
	// Sets the size field of a font description, in device units.
	//
	// This is mutually exclusive with [method@Pango.FontDescription.set_size]
	// which sets the font size in points.
	@(link_name = "pango_font_description_set_absolute_size")
	font_description_set_absolute_size :: proc(desc: ^FontDescription, size: c.double) ---
	// Sets the color field of a font description.
	//
	// This field determines whether the font description should
	// match fonts that have color glyphs, or fonts that don't.
	@(link_name = "pango_font_description_set_color")
	font_description_set_color :: proc(desc: ^FontDescription, color: FontColor) ---
	// Sets the family name field of a font description.
	//
	// The family
	// name represents a family of related font styles, and will
	// resolve to a particular `PangoFontFamily`. In some uses of
	// `PangoFontDescription`, it is also possible to use a comma
	// separated list of family names for this field.
	@(link_name = "pango_font_description_set_family")
	font_description_set_family :: proc(desc: ^FontDescription, family: cstring) ---
	// Sets the family name field of a font description, without copying the string.
	//
	// This is like [method@Pango.FontDescription.set_family], except that no
	// copy of @family is made. The caller must make sure that the
	// string passed in stays around until @desc has been freed or the
	// name is set again. This function can be used if @family is a static
	// string such as a C string literal, or if @desc is only needed temporarily.
	@(link_name = "pango_font_description_set_family_static")
	font_description_set_family_static :: proc(desc: ^FontDescription, family: cstring) ---
	// Sets the features field of a font description.
	//
	// OpenType font features allow to enable or disable certain optional
	// features of a font, such as tabular numbers.
	//
	// The format of the features string is comma-separated list of
	// feature assignments, with each assignment being one of these forms:
	//
	//     FEATURE=n
	//
	// where FEATURE must be a 4 character tag that identifies and OpenType
	// feature, and n an integer (depending on the feature, the allowed
	// values may be 0, 1 or bigger numbers). Unknown features are ignored.
	//
	// Note that font features set in this way are enabled for the entire text
	// that is using the font, which is not appropriate for all OpenType features.
	// The intended use case is to select character variations (features cv01 - c99),
	// style sets (ss01 - ss20) and the like.
	//
	// Pango does not currently have a way to find supported OpenType features
	// of a font. Both harfbuzz and freetype have API for this. See for example
	// [hb_ot_layout_table_get_feature_tags](https://harfbuzz.github.io/harfbuzz-hb-ot-layout.html#hb-ot-layout-table-get-feature-tags).
	//
	// Features that are not supported by the font are silently ignored.
	@(link_name = "pango_font_description_set_features")
	font_description_set_features :: proc(desc: ^FontDescription, features: cstring) ---
	// Sets the features field of a font description.
	//
	// This is like [method@Pango.FontDescription.set_features], except
	// that no copy of @featuresis made. The caller must make sure that
	// the string passed in stays around until @desc has been freed
	// or the name is set again. This function can be used if
	// @features is a static string such as a C string literal,
	// or if @desc is only needed temporarily.
	@(link_name = "pango_font_description_set_features_static")
	font_description_set_features_static :: proc(desc: ^FontDescription, features: cstring) ---
	// Sets the gravity field of a font description.
	//
	// The gravity field
	// specifies how the glyphs should be rotated. If @gravity is
	// %PANGO_GRAVITY_AUTO, this actually unsets the gravity mask on
	// the font description.
	//
	// This function is seldom useful to the user. Gravity should normally
	// be set on a `PangoContext`.
	@(link_name = "pango_font_description_set_gravity")
	font_description_set_gravity :: proc(desc: ^FontDescription, gravity: Gravity) ---
	// Sets the size field of a font description in fractional points.
	//
	// This is mutually exclusive with
	// [method@Pango.FontDescription.set_absolute_size].
	@(link_name = "pango_font_description_set_size")
	font_description_set_size :: proc(desc: ^FontDescription, size: c.int) ---
	// Sets the stretch field of a font description.
	//
	// The [enum@Pango.Stretch] field specifies how narrow or
	// wide the font should be.
	@(link_name = "pango_font_description_set_stretch")
	font_description_set_stretch :: proc(desc: ^FontDescription, stretch: Stretch) ---
	// Sets the style field of a `PangoFontDescription`.
	//
	// The [enum@Pango.Style] enumeration describes whether the font is
	// slanted and the manner in which it is slanted; it can be either
	// %PANGO_STYLE_NORMAL, %PANGO_STYLE_ITALIC, or %PANGO_STYLE_OBLIQUE.
	//
	// Most fonts will either have a italic style or an oblique style,
	// but not both, and font matching in Pango will match italic
	// specifications with oblique fonts and vice-versa if an exact
	// match is not found.
	@(link_name = "pango_font_description_set_style")
	font_description_set_style :: proc(desc: ^FontDescription, style: Style) ---
	// Sets the variant field of a font description.
	//
	// The [enum@Pango.Variant] can either be %PANGO_VARIANT_NORMAL
	// or %PANGO_VARIANT_SMALL_CAPS.
	@(link_name = "pango_font_description_set_variant")
	font_description_set_variant :: proc(desc: ^FontDescription, variant: Variant) ---
	// Sets the variations field of a font description.
	//
	// OpenType font variations allow to select a font instance by
	// specifying values for a number of axes, such as width or weight.
	//
	// The format of the variations string is
	//
	//     AXIS1=VALUE,AXIS2=VALUE...
	//
	// with each AXIS a 4 character tag that identifies a font axis,
	// and each VALUE a floating point number. Unknown axes are ignored,
	// and values are clamped to their allowed range.
	//
	// Pango does not currently have a way to find supported axes of
	// a font. Both harfbuzz and freetype have API for this. See
	// for example [hb_ot_var_get_axis_infos](https://harfbuzz.github.io/harfbuzz-hb-ot-var.html#hb-ot-var-get-axis-infos).
	@(link_name = "pango_font_description_set_variations")
	font_description_set_variations :: proc(desc: ^FontDescription, variations: cstring) ---
	// Sets the variations field of a font description.
	//
	// This is like [method@Pango.FontDescription.set_variations], except
	// that no copy of @variations is made. The caller must make sure that
	// the string passed in stays around until @desc has been freed
	// or the name is set again. This function can be used if
	// @variations is a static string such as a C string literal,
	// or if @desc is only needed temporarily.
	@(link_name = "pango_font_description_set_variations_static")
	font_description_set_variations_static :: proc(desc: ^FontDescription, variations: cstring) ---
	// Sets the weight field of a font description.
	//
	// The weight field
	// specifies how bold or light the font should be. In addition
	// to the values of the [enum@Pango.Weight] enumeration, other
	// intermediate numeric values are possible.
	@(link_name = "pango_font_description_set_weight")
	font_description_set_weight :: proc(desc: ^FontDescription, weight: Weight) ---
	// Sets the width field of a font description.
	//
	// The width field specifies how narrow or wide the
	// font should be. In addition to the values of the
	// [enum@Pango.Width] enumeration, other
	// intermediate numeric values are possible.
	@(link_name = "pango_font_description_set_width")
	font_description_set_width :: proc(desc: ^FontDescription, width: Width) ---
	// Creates a filename representation of a font description.
	//
	// The filename is identical to the result from calling
	// [method@Pango.FontDescription.to_string], but with underscores
	// instead of characters that are untypical in filenames, and in
	// lower case only.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_description_to_filename")
	font_description_to_filename :: proc(desc: ^FontDescription) -> cstring ---
	// Creates a string representation of a font description.
	//
	// See [func@Pango.FontDescription.from_string] for a description
	// of the format of the string representation. The family list in
	// the string description will only have a terminating comma if
	// the last word of the list is a valid style option.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_description_to_string")
	font_description_to_string :: proc(desc: ^FontDescription) -> cstring ---
	// Unsets some of the fields in a `PangoFontDescription`.
	//
	// The unset fields will get back to their default values.
	@(link_name = "pango_font_description_unset_fields")
	font_description_unset_fields :: proc(desc: ^FontDescription, to_unset: FontMask) ---
	@(link_name = "pango_font_metrics_get_type")
	font_metrics_get_type :: proc() -> c.size_t ---
	// Gets the approximate character width for a font metrics structure.
	//
	// This is merely a representative value useful, for example, for
	// determining the initial size for a window. Actual characters in
	// text will be wider and narrower than this.
	@(link_name = "pango_font_metrics_get_approximate_char_width")
	font_metrics_get_approximate_char_width :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the approximate digit width for a font metrics structure.
	//
	// This is merely a representative value useful, for example, for
	// determining the initial size for a window. Actual digits in
	// text can be wider or narrower than this, though this value
	// is generally somewhat more accurate than the result of
	// pango_font_metrics_get_approximate_char_width() for digits.
	@(link_name = "pango_font_metrics_get_approximate_digit_width")
	font_metrics_get_approximate_digit_width :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the ascent from a font metrics structure.
	//
	// The ascent is the distance from the baseline to the logical top
	// of a line of text. (The logical top may be above or below the top
	// of the actual drawn ink. It is necessary to lay out the text to
	// figure where the ink will be.)
	@(link_name = "pango_font_metrics_get_ascent")
	font_metrics_get_ascent :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the descent from a font metrics structure.
	//
	// The descent is the distance from the baseline to the logical bottom
	// of a line of text. (The logical bottom may be above or below the
	// bottom of the actual drawn ink. It is necessary to lay out the text
	// to figure where the ink will be.)
	@(link_name = "pango_font_metrics_get_descent")
	font_metrics_get_descent :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the line height from a font metrics structure.
	//
	// The line height is the recommended distance between successive
	// baselines in wrapped text using this font.
	//
	// If the line height is not available, 0 is returned.
	@(link_name = "pango_font_metrics_get_height")
	font_metrics_get_height :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the suggested position to draw the strikethrough.
	//
	// The value returned is the distance *above* the
	// baseline of the top of the strikethrough.
	@(link_name = "pango_font_metrics_get_strikethrough_position")
	font_metrics_get_strikethrough_position :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the suggested thickness to draw for the strikethrough.
	@(link_name = "pango_font_metrics_get_strikethrough_thickness")
	font_metrics_get_strikethrough_thickness :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the suggested position to draw the underline.
	//
	// The value returned is the distance *above* the baseline of the top
	// of the underline. Since most fonts have underline positions beneath
	// the baseline, this value is typically negative.
	@(link_name = "pango_font_metrics_get_underline_position")
	font_metrics_get_underline_position :: proc(metrics: ^FontMetrics) -> c.int ---
	// Gets the suggested thickness to draw for the underline.
	@(link_name = "pango_font_metrics_get_underline_thickness")
	font_metrics_get_underline_thickness :: proc(metrics: ^FontMetrics) -> c.int ---
	// Increase the reference count of a font metrics structure by one.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_metrics_ref")
	font_metrics_ref :: proc(metrics: ^FontMetrics) -> ^FontMetrics ---
	// Decrease the reference count of a font metrics structure by one.
	//
	// If the result is zero, frees the structure and any associated memory.
	@(link_name = "pango_font_metrics_unref")
	font_metrics_unref :: proc(metrics: ^FontMetrics) ---
	@(link_name = "pango_glyph_item_get_type")
	glyph_item_get_type :: proc() -> c.size_t ---
	// Splits a shaped item (`PangoGlyphItem`) into multiple items based
	// on an attribute list.
	//
	// The idea is that if you have attributes that don't affect shaping,
	// such as color or underline, to avoid affecting shaping, you filter
	// them out ([method@Pango.AttrList.filter]), apply the shaping process
	// and then reapply them to the result using this function.
	//
	// All attributes that start or end inside a cluster are applied
	// to that cluster; for instance, if half of a cluster is underlined
	// and the other-half strikethrough, then the cluster will end
	// up with both underline and strikethrough attributes. In these
	// cases, it may happen that @item->extra_attrs for some of the
	// result items can have multiple attributes of the same type.
	//
	// This function takes ownership of @glyph_item; it will be reused
	// as one of the elements in the list.
	// return transfer: full, nullable: false
	@(link_name = "pango_glyph_item_apply_attrs")
	glyph_item_apply_attrs :: proc(glyph_item: ^GlyphItem, text: cstring, list: ^AttrList) -> ^glib.SList ---
	// Make a deep copy of an existing `PangoGlyphItem` structure.
	// return transfer: full, nullable: true
	@(link_name = "pango_glyph_item_copy")
	glyph_item_copy :: proc(orig: ^GlyphItem) -> ^GlyphItem ---
	// Frees a `PangoGlyphItem` and resources to which it points.
	@(link_name = "pango_glyph_item_free")
	glyph_item_free :: proc(glyph_item: ^GlyphItem) ---
	// Given a `PangoGlyphItem` and the corresponding text, determine the
	// width corresponding to each character.
	//
	// When multiple characters compose a single cluster, the width of the
	// entire cluster is divided equally among the characters.
	//
	// See also [method@Pango.GlyphString.get_logical_widths].
	@(link_name = "pango_glyph_item_get_logical_widths")
	glyph_item_get_logical_widths :: proc(glyph_item: ^GlyphItem, text: cstring, logical_widths: [^]c.int) ---
	// Adds spacing between the graphemes of @glyph_item to
	// give the effect of typographic letter spacing.
	@(link_name = "pango_glyph_item_letter_space")
	glyph_item_letter_space :: proc(glyph_item: ^GlyphItem, text: cstring, log_attrs: [^]LogAttr, letter_spacing: c.int) ---
	// Modifies @orig to cover only the text after @split_index, and
	// returns a new item that covers the text before @split_index that
	// used to be in @orig.
	//
	// You can think of @split_index as the length of the returned item.
	// @split_index may not be 0, and it may not be greater than or equal
	// to the length of @orig (that is, there must be at least one byte
	// assigned to each item, you can't create a zero-length item).
	//
	// This function is similar in function to pango_item_split() (and uses
	// it internally.)
	// return transfer: full, nullable: true
	@(link_name = "pango_glyph_item_split")
	glyph_item_split :: proc(orig: ^GlyphItem, text: cstring, split_index: c.int) -> ^GlyphItem ---
	@(link_name = "pango_glyph_item_iter_get_type")
	glyph_item_iter_get_type :: proc() -> c.size_t ---
	// Make a shallow copy of an existing `PangoGlyphItemIter` structure.
	// return transfer: full, nullable: true
	@(link_name = "pango_glyph_item_iter_copy")
	glyph_item_iter_copy :: proc(orig: ^GlyphItemIter) -> ^GlyphItemIter ---
	// Frees a `PangoGlyphItem`Iter.
	@(link_name = "pango_glyph_item_iter_free")
	glyph_item_iter_free :: proc(iter: ^GlyphItemIter) ---
	// Initializes a `PangoGlyphItemIter` structure to point to the
	// last cluster in a glyph item.
	//
	// See `PangoGlyphItemIter` for details of cluster orders.
	@(link_name = "pango_glyph_item_iter_init_end")
	glyph_item_iter_init_end :: proc(iter: ^GlyphItemIter, glyph_item: ^GlyphItem, text: cstring) -> b32 ---
	// Initializes a `PangoGlyphItemIter` structure to point to the
	// first cluster in a glyph item.
	//
	// See `PangoGlyphItemIter` for details of cluster orders.
	@(link_name = "pango_glyph_item_iter_init_start")
	glyph_item_iter_init_start :: proc(iter: ^GlyphItemIter, glyph_item: ^GlyphItem, text: cstring) -> b32 ---
	// Advances the iterator to the next cluster in the glyph item.
	//
	// See `PangoGlyphItemIter` for details of cluster orders.
	@(link_name = "pango_glyph_item_iter_next_cluster")
	glyph_item_iter_next_cluster :: proc(iter: ^GlyphItemIter) -> b32 ---
	// Moves the iterator to the preceding cluster in the glyph item.
	// See `PangoGlyphItemIter` for details of cluster orders.
	@(link_name = "pango_glyph_item_iter_prev_cluster")
	glyph_item_iter_prev_cluster :: proc(iter: ^GlyphItemIter) -> b32 ---
	@(link_name = "pango_glyph_string_get_type")
	glyph_string_get_type :: proc() -> c.size_t ---
	// Create a new `PangoGlyphString`.
	// return transfer: full, nullable: false
	@(link_name = "pango_glyph_string_new")
	glyph_string_new :: proc() -> ^GlyphString ---
	// Copy a glyph string and associated storage.
	// return transfer: full, nullable: true
	@(link_name = "pango_glyph_string_copy")
	glyph_string_copy :: proc(string_: ^GlyphString) -> ^GlyphString ---
	// Compute the logical and ink extents of a glyph string.
	//
	// See the documentation for [method@Pango.Font.get_glyph_extents] for details
	// about the interpretation of the rectangles.
	//
	// Examples of logical (red) and ink (green) rects:
	//
	// ![](rects1.png) ![](rects2.png)
	@(link_name = "pango_glyph_string_extents")
	glyph_string_extents_c :: proc(glyphs: ^GlyphString, font: ^Font, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Computes the extents of a sub-portion of a glyph string.
	//
	// The extents are relative to the start of the glyph string range
	// (the origin of their coordinate system is at the start of the range,
	// not at the start of the entire glyph string).
	@(link_name = "pango_glyph_string_extents_range")
	glyph_string_extents_range_c :: proc(glyphs: ^GlyphString, start: c.int, end: c.int, font: ^Font, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Free a glyph string and associated storage.
	@(link_name = "pango_glyph_string_free")
	glyph_string_free :: proc(string_: ^GlyphString) ---
	// Given a `PangoGlyphString` and corresponding text, determine the width
	// corresponding to each character.
	//
	// When multiple characters compose a single cluster, the width of the
	// entire cluster is divided equally among the characters.
	//
	// See also [method@Pango.GlyphItem.get_logical_widths].
	@(link_name = "pango_glyph_string_get_logical_widths")
	glyph_string_get_logical_widths :: proc(glyphs: ^GlyphString, text: cstring, length: c.int, embedding_level: c.int, logical_widths: [^]c.int) ---
	// Computes the logical width of the glyph string.
	//
	// This can also be computed using [method@Pango.GlyphString.extents].
	// However, since this only computes the width, it's much faster. This
	// is in fact only a convenience function that computes the sum of
	// @geometry.width for each glyph in the @glyphs.
	@(link_name = "pango_glyph_string_get_width")
	glyph_string_get_width :: proc(glyphs: ^GlyphString) -> c.int ---
	// Converts from character position to x position.
	//
	// The X position is measured from the left edge of the run.
	// Character positions are obtained using font metrics for ligatures
	// where available, and computed by dividing up each cluster
	// into equal portions, otherwise.
	//
	// <picture>
	//   <source srcset="glyphstring-positions-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Glyph positions" src="glyphstring-positions-light.png">
	// </picture>
	@(link_name = "pango_glyph_string_index_to_x")
	glyph_string_index_to_x_c :: proc(glyphs: ^GlyphString, text: cstring, length: c.int, analysis: ^Analysis, index_: c.int, trailing: b32, x_pos: ^c.int) ---
	// Converts from character position to x position.
	//
	// This variant of [method@Pango.GlyphString.index_to_x] additionally
	// accepts a `PangoLogAttr` array. The grapheme boundary information
	// in it can be used to disambiguate positioning inside some complex
	// clusters.
	@(link_name = "pango_glyph_string_index_to_x_full")
	glyph_string_index_to_x_full_c :: proc(glyphs: ^GlyphString, text: cstring, length: c.int, analysis: ^Analysis, attrs: ^LogAttr, index_: c.int, trailing: b32, x_pos: ^c.int) ---
	// Resize a glyph string to the given length.
	@(link_name = "pango_glyph_string_set_size")
	glyph_string_set_size :: proc(string_: ^GlyphString, new_len: c.int) ---
	// Convert from x offset to character position.
	//
	// Character positions are computed by dividing up each cluster into
	// equal portions. In scripts where positioning within a cluster is
	// not allowed (such as Thai), the returned value may not be a valid
	// cursor position; the caller must combine the result with the logical
	// attributes for the text to compute the valid cursor position.
	@(link_name = "pango_glyph_string_x_to_index")
	glyph_string_x_to_index_c :: proc(glyphs: ^GlyphString, text: cstring, length: c.int, analysis: ^Analysis, x_pos: c.int, index_: ^c.int, trailing: ^c.int) ---
	@(link_name = "pango_item_get_type")
	item_get_type :: proc() -> c.size_t ---
	// Creates a new `PangoItem` structure initialized to default values.
	// return transfer: full, nullable: false
	@(link_name = "pango_item_new")
	item_new :: proc() -> ^Item ---
	// Add attributes to a `PangoItem`.
	//
	// The idea is that you have attributes that don't affect itemization,
	// such as font features, so you filter them out using
	// [method@Pango.AttrList.filter], itemize your text, then reapply the
	// attributes to the resulting items using this function.
	//
	// The @iter should be positioned before the range of the item,
	// and will be advanced past it. This function is meant to be called
	// in a loop over the items resulting from itemization, while passing
	// the iter to each call.
	@(link_name = "pango_item_apply_attrs")
	item_apply_attrs :: proc(item: ^Item, iter: ^AttrIterator) ---
	// Copy an existing `PangoItem` structure.
	// return transfer: full, nullable: true
	@(link_name = "pango_item_copy")
	item_copy :: proc(item: ^Item) -> ^Item ---
	// Free a `PangoItem` and all associated memory.
	@(link_name = "pango_item_free")
	item_free :: proc(item: ^Item) ---
	// Returns the character offset of the item from the beginning
	// of the itemized text.
	//
	// If the item has not been obtained from Pango's itemization
	// machinery, then the character offset is not available. In
	// that case, this function returns -1.
	@(link_name = "pango_item_get_char_offset")
	item_get_char_offset :: proc(item: ^Item) -> c.int ---
	// Modifies @orig to cover only the text after @split_index, and
	// returns a new item that covers the text before @split_index that
	// used to be in @orig.
	//
	// You can think of @split_index as the length of the returned item.
	// @split_index may not be 0, and it may not be greater than or equal
	// to the length of @orig (that is, there must be at least one byte
	// assigned to each item, you can't create a zero-length item).
	// @split_offset is the length of the first item in chars, and must be
	// provided because the text used to generate the item isn't available,
	// so `pango_item_split()` can't count the char length of the split items
	// itself.
	// return transfer: full, nullable: false
	@(link_name = "pango_item_split")
	item_split :: proc(orig: ^Item, split_index: c.int, split_offset: c.int) -> ^Item ---
	@(link_name = "pango_language_get_type")
	language_get_type :: proc() -> c.size_t ---
	// Get a string that is representative of the characters needed to
	// render a particular language.
	//
	// The sample text may be a pangram, but is not necessarily. It is chosen
	// to be demonstrative of normal text in the language, as well as exposing
	// font feature requirements unique to the language. It is suitable for use
	// as sample text in a font selection dialog.
	//
	// If @language is %NULL, the default language as found by
	// [func@Pango.Language.get_default] is used.
	//
	// If Pango does not have a sample string for @language, the classic
	// "The quick brown fox..." is returned.  This can be detected by
	// comparing the returned pointer value to that returned for (non-existent)
	// language code "xx".  That is, compare to:
	//
	// ```
	// pango_language_get_sample_string (pango_language_from_string ("xx"))
	// ```
	@(link_name = "pango_language_get_sample_string")
	language_get_sample_string :: proc(language: ^Language) -> cstring ---
	// Determines the scripts used to to write @language.
	//
	// If nothing is known about the language tag @language,
	// or if @language is %NULL, then %NULL is returned.
	// The list of scripts returned starts with the script that the
	// language uses most and continues to the one it uses least.
	//
	// The value @num_script points at will be set to the number
	// of scripts in the returned array (or zero if %NULL is returned).
	//
	// Most languages use only one script for writing, but there are
	// some that use two (Latin and Cyrillic for example), and a few
	// use three (Japanese for example). Applications should not make
	// any assumptions on the maximum number of scripts returned
	// though, except that it is positive if the return value is not
	// %NULL, and it is a small number.
	//
	// The [method@Pango.Language.includes_script] function uses this
	// function internally.
	//
	// Note: while the return value is declared as `PangoScript`, the
	// returned values are from the `GUnicodeScript` enumeration, which
	// may have more values. Callers need to handle unknown values.
	// return transfer: none, nullable: true
	@(link_name = "pango_language_get_scripts")
	language_get_scripts_c :: proc(language: ^Language, num_scripts: ^c.int) -> [^]Script ---
	// Determines if @script is one of the scripts used to
	// write @language.
	//
	// The returned value is conservative; if nothing is known about
	// the language tag @language, %TRUE will be returned, since, as
	// far as Pango knows, @script might be used to write @language.
	//
	// This routine is used in Pango's itemization process when
	// determining if a supplied language tag is relevant to
	// a particular section of text. It probably is not useful
	// for applications in most circumstances.
	//
	// This function uses [method@Pango.Language.get_scripts] internally.
	@(link_name = "pango_language_includes_script")
	language_includes_script :: proc(language: ^Language, script: Script) -> b32 ---
	// Checks if a language tag matches one of the elements in a list of
	// language ranges.
	//
	// A language tag is considered to match a range in the list if the
	// range is '*', the range is exactly the tag, or the range is a prefix
	// of the tag, and the character after it in the tag is '-'.
	@(link_name = "pango_language_matches")
	language_matches :: proc(language: ^Language, range_list: cstring) -> b32 ---
	// Gets the RFC-3066 format string representing the given language tag.
	//
	// Returns (transfer none): a string representing the language tag
	@(link_name = "pango_language_to_string")
	language_to_string :: proc(language: ^Language) -> cstring ---
	@(link_name = "pango_layout_iter_get_type")
	layout_iter_get_type :: proc() -> c.size_t ---
	// Determines whether @iter is on the last line of the layout.
	@(link_name = "pango_layout_iter_at_last_line")
	layout_iter_at_last_line :: proc(iter: ^LayoutIter) -> b32 ---
	// Copies a `PangoLayoutIter`.
	// return transfer: full, nullable: true
	@(link_name = "pango_layout_iter_copy")
	layout_iter_copy :: proc(iter: ^LayoutIter) -> ^LayoutIter ---
	// Frees an iterator that's no longer in use.
	@(link_name = "pango_layout_iter_free")
	layout_iter_free :: proc(iter: ^LayoutIter) ---
	// Gets the Y position of the current line's baseline, in layout
	// coordinates.
	//
	// Layout coordinates have the origin at the top left of the entire layout.
	@(link_name = "pango_layout_iter_get_baseline")
	layout_iter_get_baseline :: proc(iter: ^LayoutIter) -> c.int ---
	// Gets the extents of the current character, in layout coordinates.
	//
	// Layout coordinates have the origin at the top left of the entire layout.
	//
	// Only logical extents can sensibly be obtained for characters;
	// ink extents make sense only down to the level of clusters.
	@(link_name = "pango_layout_iter_get_char_extents")
	layout_iter_get_char_extents_c :: proc(iter: ^LayoutIter, logical_rect: ^Rectangle) ---
	// Gets the extents of the current cluster, in layout coordinates.
	//
	// Layout coordinates have the origin at the top left of the entire layout.
	@(link_name = "pango_layout_iter_get_cluster_extents")
	layout_iter_get_cluster_extents_c :: proc(iter: ^LayoutIter, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Gets the current byte index.
	//
	// Note that iterating forward by char moves in visual order,
	// not logical order, so indexes may not be sequential. Also,
	// the index may be equal to the length of the text in the
	// layout, if on the %NULL run (see [method@Pango.LayoutIter.get_run]).
	@(link_name = "pango_layout_iter_get_index")
	layout_iter_get_index :: proc(iter: ^LayoutIter) -> c.int ---
	// Gets the layout associated with a `PangoLayoutIter`.
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_iter_get_layout")
	layout_iter_get_layout :: proc(iter: ^LayoutIter) -> ^Layout ---
	// Obtains the extents of the `PangoLayout` being iterated over.
	@(link_name = "pango_layout_iter_get_layout_extents")
	layout_iter_get_layout_extents_c :: proc(iter: ^LayoutIter, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Gets the current line.
	//
	// Use the faster [method@Pango.LayoutIter.get_line_readonly] if
	// you do not plan to modify the contents of the line (glyphs,
	// glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_iter_get_line")
	layout_iter_get_line :: proc(iter: ^LayoutIter) -> ^LayoutLine ---
	// Obtains the extents of the current line.
	//
	// Extents are in layout coordinates (origin is the top-left corner
	// of the entire `PangoLayout`). Thus the extents returned by this
	// function will be the same width/height but not at the same x/y
	// as the extents returned from [method@Pango.LayoutLine.get_extents].
	@(link_name = "pango_layout_iter_get_line_extents")
	layout_iter_get_line_extents_c :: proc(iter: ^LayoutIter, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Gets the current line for read-only access.
	//
	// This is a faster alternative to [method@Pango.LayoutIter.get_line],
	// but the user is not expected to modify the contents of the line
	// (glyphs, glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_iter_get_line_readonly")
	layout_iter_get_line_readonly :: proc(iter: ^LayoutIter) -> ^LayoutLine ---
	// Divides the vertical space in the `PangoLayout` being iterated over
	// between the lines in the layout, and returns the space belonging to
	// the current line.
	//
	// A line's range includes the line's logical extents. plus half of the
	// spacing above and below the line, if [method@Pango.Layout.set_spacing]
	// has been called to set layout spacing. The Y positions are in layout
	// coordinates (origin at top left of the entire layout).
	//
	// Note: Since 1.44, Pango uses line heights for placing lines, and there
	// may be gaps between the ranges returned by this function.
	@(link_name = "pango_layout_iter_get_line_yrange")
	layout_iter_get_line_yrange_c :: proc(iter: ^LayoutIter, y0_: ^c.int, y1_: ^c.int) ---
	// Gets the current run.
	//
	// When iterating by run, at the end of each line, there's a position
	// with a %NULL run, so this function can return %NULL. The %NULL run
	// at the end of each line ensures that all lines have at least one run,
	// even lines consisting of only a newline.
	//
	// Use the faster [method@Pango.LayoutIter.get_run_readonly] if you do not
	// plan to modify the contents of the run (glyphs, glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_iter_get_run")
	layout_iter_get_run :: proc(iter: ^LayoutIter) -> ^LayoutRun ---
	// Gets the Y position of the current run's baseline, in layout
	// coordinates.
	//
	// Layout coordinates have the origin at the top left of the entire layout.
	//
	// The run baseline can be different from the line baseline, for
	// example due to superscript or subscript positioning.
	@(link_name = "pango_layout_iter_get_run_baseline")
	layout_iter_get_run_baseline :: proc(iter: ^LayoutIter) -> c.int ---
	// Gets the extents of the current run in layout coordinates.
	//
	// Layout coordinates have the origin at the top left of the entire layout.
	@(link_name = "pango_layout_iter_get_run_extents")
	layout_iter_get_run_extents_c :: proc(iter: ^LayoutIter, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Gets the current run for read-only access.
	//
	// When iterating by run, at the end of each line, there's a position
	// with a %NULL run, so this function can return %NULL. The %NULL run
	// at the end of each line ensures that all lines have at least one run,
	// even lines consisting of only a newline.
	//
	// This is a faster alternative to [method@Pango.LayoutIter.get_run],
	// but the user is not expected to modify the contents of the run (glyphs,
	// glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_iter_get_run_readonly")
	layout_iter_get_run_readonly :: proc(iter: ^LayoutIter) -> ^LayoutRun ---
	// Moves @iter forward to the next character in visual order.
	//
	// If @iter was already at the end of the layout, returns %FALSE.
	@(link_name = "pango_layout_iter_next_char")
	layout_iter_next_char :: proc(iter: ^LayoutIter) -> b32 ---
	// Moves @iter forward to the next cluster in visual order.
	//
	// If @iter was already at the end of the layout, returns %FALSE.
	@(link_name = "pango_layout_iter_next_cluster")
	layout_iter_next_cluster :: proc(iter: ^LayoutIter) -> b32 ---
	// Moves @iter forward to the start of the next line.
	//
	// If @iter is already on the last line, returns %FALSE.
	@(link_name = "pango_layout_iter_next_line")
	layout_iter_next_line :: proc(iter: ^LayoutIter) -> b32 ---
	// Moves @iter forward to the next run in visual order.
	//
	// If @iter was already at the end of the layout, returns %FALSE.
	@(link_name = "pango_layout_iter_next_run")
	layout_iter_next_run :: proc(iter: ^LayoutIter) -> b32 ---
	@(link_name = "pango_layout_line_get_type")
	layout_line_get_type :: proc() -> c.size_t ---
	// Computes the logical and ink extents of a layout line.
	//
	// See [method@Pango.Font.get_glyph_extents] for details
	// about the interpretation of the rectangles.
	@(link_name = "pango_layout_line_get_extents")
	layout_line_get_extents_c :: proc(line: ^LayoutLine, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Computes the height of the line, as the maximum of the heights
	// of fonts used in this line.
	//
	// Note that the actual baseline-to-baseline distance between lines
	// of text is influenced by other factors, such as
	// [method@Pango.Layout.set_spacing] and
	// [method@Pango.Layout.set_line_spacing].
	@(link_name = "pango_layout_line_get_height")
	layout_line_get_height_c :: proc(line: ^LayoutLine, height: ^c.int) ---
	// Returns the length of the line, in bytes.
	@(link_name = "pango_layout_line_get_length")
	layout_line_get_length :: proc(line: ^LayoutLine) -> c.int ---
	// Computes the logical and ink extents of @layout_line in device units.
	//
	// This function just calls [method@Pango.LayoutLine.get_extents] followed by
	// two [func@extents_to_pixels] calls, rounding @ink_rect and @logical_rect
	// such that the rounded rectangles fully contain the unrounded one (that is,
	// passes them as first argument to [func@extents_to_pixels]).
	@(link_name = "pango_layout_line_get_pixel_extents")
	layout_line_get_pixel_extents_c :: proc(layout_line: ^LayoutLine, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Returns the resolved direction of the line.
	@(link_name = "pango_layout_line_get_resolved_direction")
	layout_line_get_resolved_direction :: proc(line: ^LayoutLine) -> Direction ---
	// Returns the start index of the line, as byte index
	// into the text of the layout.
	@(link_name = "pango_layout_line_get_start_index")
	layout_line_get_start_index :: proc(line: ^LayoutLine) -> c.int ---
	// Gets a list of visual ranges corresponding to a given logical range.
	//
	// This list is not necessarily minimal - there may be consecutive
	// ranges which are adjacent. The ranges will be sorted from left to
	// right. The ranges are with respect to the left edge of the entire
	// layout, not with respect to the line.
	@(link_name = "pango_layout_line_get_x_ranges")
	layout_line_get_x_ranges :: proc(line: ^LayoutLine, start_index: c.int, end_index: c.int, ranges: [^]^c.int, n_ranges: ^c.int) ---
	// Converts an index within a line to a X position.
	@(link_name = "pango_layout_line_index_to_x")
	layout_line_index_to_x_c :: proc(line: ^LayoutLine, index_: c.int, trailing: b32, x_pos: ^c.int) ---
	// Returns whether this is the first line of the paragraph.
	@(link_name = "pango_layout_line_is_paragraph_start")
	layout_line_is_paragraph_start :: proc(line: ^LayoutLine) -> b32 ---
	// Increase the reference count of a `PangoLayoutLine` by one.
	// return transfer: full, nullable: true
	@(link_name = "pango_layout_line_ref")
	layout_line_ref :: proc(line: ^LayoutLine) -> ^LayoutLine ---
	// Decrease the reference count of a `PangoLayoutLine` by one.
	//
	// If the result is zero, the line and all associated memory
	// will be freed.
	@(link_name = "pango_layout_line_unref")
	layout_line_unref :: proc(line: ^LayoutLine) ---
	// Converts from x offset to the byte index of the corresponding character
	// within the text of the layout.
	//
	// If @x_pos is outside the line, @index_ and @trailing will point to the very
	// first or very last position in the line. This determination is based on the
	// resolved direction of the paragraph; for example, if the resolved direction
	// is right-to-left, then an X position to the right of the line (after it)
	// results in 0 being stored in @index_ and @trailing. An X position to the
	// left of the line results in @index_ pointing to the (logical) last grapheme
	// in the line and @trailing being set to the number of characters in that
	// grapheme. The reverse is true for a left-to-right line.
	@(link_name = "pango_layout_line_x_to_index")
	layout_line_x_to_index_c :: proc(line: ^LayoutLine, x_pos: c.int, index_: ^c.int, trailing: ^c.int) -> b32 ---
	@(link_name = "pango_matrix_get_type")
	matrix_get_type :: proc() -> c.size_t ---
	// Changes the transformation represented by @matrix to be the
	// transformation given by first applying transformation
	// given by @new_matrix then applying the original transformation.
	@(link_name = "pango_matrix_concat")
	matrix_concat :: proc(matrix_: ^Matrix, new_matrix: ^Matrix) ---
	// Copies a `PangoMatrix`.
	// return transfer: full, nullable: true
	@(link_name = "pango_matrix_copy")
	matrix_copy :: proc(matrix_: ^Matrix) -> ^Matrix ---
	// Free a `PangoMatrix`.
	@(link_name = "pango_matrix_free")
	matrix_free :: proc(matrix_: ^Matrix) ---
	// Returns the scale factor of a matrix on the height of the font.
	//
	// That is, the scale factor in the direction perpendicular to the
	// vector that the X coordinate is mapped to.  If the scale in the X
	// coordinate is needed as well, use [method@Pango.Matrix.get_font_scale_factors].
	@(link_name = "pango_matrix_get_font_scale_factor")
	matrix_get_font_scale_factor :: proc(matrix_: ^Matrix) -> c.double ---
	// Calculates the scale factor of a matrix on the width and height of the font.
	//
	// That is, @xscale is the scale factor in the direction of the X coordinate,
	// and @yscale is the scale factor in the direction perpendicular to the
	// vector that the X coordinate is mapped to.
	//
	// Note that output numbers will always be non-negative.
	@(link_name = "pango_matrix_get_font_scale_factors")
	matrix_get_font_scale_factors_c :: proc(matrix_: ^Matrix, xscale: ^c.double, yscale: ^c.double) ---
	// Gets the slant ratio of a matrix.
	//
	// For a simple shear matrix in the form:
	//
	//     1 λ
	//     0 1
	//
	// this is simply λ.
	@(link_name = "pango_matrix_get_slant_ratio")
	matrix_get_slant_ratio :: proc(matrix_: ^Matrix) -> c.double ---
	// Changes the transformation represented by @matrix to be the
	// transformation given by first rotating by @degrees degrees
	// counter-clockwise then applying the original transformation.
	@(link_name = "pango_matrix_rotate")
	matrix_rotate :: proc(matrix_: ^Matrix, degrees: c.double) ---
	// Changes the transformation represented by @matrix to be the
	// transformation given by first scaling by @sx in the X direction
	// and @sy in the Y direction then applying the original
	// transformation.
	@(link_name = "pango_matrix_scale")
	matrix_scale :: proc(matrix_: ^Matrix, scale_x: c.double, scale_y: c.double) ---
	// Transforms the distance vector (@dx,@dy) by @matrix.
	//
	// This is similar to [method@Pango.Matrix.transform_point],
	// except that the translation components of the transformation
	// are ignored. The calculation of the returned vector is as follows:
	//
	// ```
	// dx2 = dx1 * xx + dy1 * xy;
	// dy2 = dx1 * yx + dy1 * yy;
	// ```
	//
	// Affine transformations are position invariant, so the same vector
	// always transforms to the same vector. If (@x1,@y1) transforms
	// to (@x2,@y2) then (@x1+@dx1,@y1+@dy1) will transform to
	// (@x1+@dx2,@y1+@dy2) for all values of @x1 and @x2.
	@(link_name = "pango_matrix_transform_distance")
	matrix_transform_distance :: proc(matrix_: ^Matrix, dx: ^c.double, dy: ^c.double) ---
	// First transforms the @rect using @matrix, then calculates the bounding box
	// of the transformed rectangle.
	//
	// This function is useful for example when you want to draw a rotated
	// @PangoLayout to an image buffer, and want to know how large the image
	// should be and how much you should shift the layout when rendering.
	//
	// For better accuracy, you should use [method@Pango.Matrix.transform_rectangle]
	// on original rectangle in Pango units and convert to pixels afterward
	// using [func@extents_to_pixels]'s first argument.
	@(link_name = "pango_matrix_transform_pixel_rectangle")
	matrix_transform_pixel_rectangle :: proc(matrix_: ^Matrix, rect: ^Rectangle) ---
	// Transforms the point (@x, @y) by @matrix.
	@(link_name = "pango_matrix_transform_point")
	matrix_transform_point :: proc(matrix_: ^Matrix, x: ^c.double, y: ^c.double) ---
	// First transforms @rect using @matrix, then calculates the bounding box
	// of the transformed rectangle.
	//
	// This function is useful for example when you want to draw a rotated
	// @PangoLayout to an image buffer, and want to know how large the image
	// should be and how much you should shift the layout when rendering.
	//
	// If you have a rectangle in device units (pixels), use
	// [method@Pango.Matrix.transform_pixel_rectangle].
	//
	// If you have the rectangle in Pango units and want to convert to
	// transformed pixel bounding box, it is more accurate to transform it first
	// (using this function) and pass the result to pango_extents_to_pixels(),
	// first argument, for an inclusive rounded rectangle.
	// However, there are valid reasons that you may want to convert
	// to pixels first and then transform, for example when the transformed
	// coordinates may overflow in Pango units (large matrix translation for
	// example).
	@(link_name = "pango_matrix_transform_rectangle")
	matrix_transform_rectangle :: proc(matrix_: ^Matrix, rect: ^Rectangle) ---
	// Changes the transformation represented by @matrix to be the
	// transformation given by first translating by (@tx, @ty)
	// then applying the original transformation.
	@(link_name = "pango_matrix_translate")
	matrix_translate :: proc(matrix_: ^Matrix, tx: c.double, ty: c.double) ---
	@(link_name = "pango_script_iter_get_type")
	script_iter_get_type :: proc() -> c.size_t ---
	// Create a new `PangoScriptIter`, used to break a string of
	// Unicode text into runs by Unicode script.
	//
	// No copy is made of @text, so the caller needs to make
	// sure it remains valid until the iterator is freed with
	// [method@Pango.ScriptIter.free].
	// return transfer: full, nullable: false
	@(link_name = "pango_script_iter_new")
	script_iter_new :: proc(text: cstring, length: c.int) -> ^ScriptIter ---
	// Frees a `PangoScriptIter`.
	@(link_name = "pango_script_iter_free")
	script_iter_free :: proc(iter: ^ScriptIter) ---
	// Gets information about the range to which @iter currently points.
	//
	// The range is the set of locations p where *start <= p < *end.
	// (That is, it doesn't include the character stored at *end)
	//
	// Note that while the type of the @script argument is declared
	// as `PangoScript`, as of Pango 1.18, this function simply returns
	// `GUnicodeScript` values. Callers must be prepared to handle unknown
	// values.
	@(link_name = "pango_script_iter_get_range")
	script_iter_get_range_c :: proc(iter: ^ScriptIter, start: ^cstring, end: ^cstring, script: ^Script) ---
	// Advances a `PangoScriptIter` to the next range.
	//
	// If @iter is already at the end, it is left unchanged
	// and %FALSE is returned.
	@(link_name = "pango_script_iter_next")
	script_iter_next :: proc(iter: ^ScriptIter) -> b32 ---
	@(link_name = "pango_tab_array_get_type")
	tab_array_get_type :: proc() -> c.size_t ---
	// Creates an array of @initial_size tab stops.
	//
	// Tab stops are specified in pixel units if @positions_in_pixels is %TRUE,
	// otherwise in Pango units. All stops are initially at position 0.
	// return transfer: full, nullable: false
	@(link_name = "pango_tab_array_new")
	tab_array_new :: proc(initial_size: c.int, positions_in_pixels: b32) -> ^TabArray ---
	// Copies a `PangoTabArray`.
	// return transfer: full, nullable: false
	@(link_name = "pango_tab_array_copy")
	tab_array_copy :: proc(src: ^TabArray) -> ^TabArray ---
	// Frees a tab array and associated resources.
	@(link_name = "pango_tab_array_free")
	tab_array_free :: proc(tab_array: ^TabArray) ---
	// Gets the Unicode character to use as decimal point.
	//
	// This is only relevant for tabs with %PANGO_TAB_DECIMAL alignment,
	// which align content at the first occurrence of the decimal point
	// character.
	//
	// The default value of 0 means that Pango will use the
	// decimal point according to the current locale.
	@(link_name = "pango_tab_array_get_decimal_point")
	tab_array_get_decimal_point :: proc(tab_array: ^TabArray, tab_index: c.int) -> rune ---
	// Returns %TRUE if the tab positions are in pixels,
	// %FALSE if they are in Pango units.
	@(link_name = "pango_tab_array_get_positions_in_pixels")
	tab_array_get_positions_in_pixels :: proc(tab_array: ^TabArray) -> b32 ---
	// Gets the number of tab stops in @tab_array.
	@(link_name = "pango_tab_array_get_size")
	tab_array_get_size :: proc(tab_array: ^TabArray) -> c.int ---
	// Gets the alignment and position of a tab stop.
	@(link_name = "pango_tab_array_get_tab")
	tab_array_get_tab_c :: proc(tab_array: ^TabArray, tab_index: c.int, alignment: ^TabAlign, location: ^c.int) ---
	// If non-%NULL, @alignments and @locations are filled with allocated
	// arrays.
	//
	// The arrays are of length [method@Pango.TabArray.get_size].
	// You must free the returned array.
	@(link_name = "pango_tab_array_get_tabs")
	tab_array_get_tabs :: proc(tab_array: ^TabArray, alignments: ^^TabAlign, locations: [^]^c.int) ---
	// Resizes a tab array.
	//
	// You must subsequently initialize any tabs
	// that were added as a result of growing the array.
	@(link_name = "pango_tab_array_resize")
	tab_array_resize :: proc(tab_array: ^TabArray, new_size: c.int) ---
	// Sets the Unicode character to use as decimal point.
	//
	// This is only relevant for tabs with %PANGO_TAB_DECIMAL alignment,
	// which align content at the first occurrence of the decimal point
	// character.
	//
	// By default, Pango uses the decimal point according
	// to the current locale.
	@(link_name = "pango_tab_array_set_decimal_point")
	tab_array_set_decimal_point :: proc(tab_array: ^TabArray, tab_index: c.int, decimal_point: rune) ---
	// Sets whether positions in this array are specified in
	// pixels.
	@(link_name = "pango_tab_array_set_positions_in_pixels")
	tab_array_set_positions_in_pixels :: proc(tab_array: ^TabArray, positions_in_pixels: b32) ---
	// Sets the alignment and location of a tab stop.
	@(link_name = "pango_tab_array_set_tab")
	tab_array_set_tab :: proc(tab_array: ^TabArray, tab_index: c.int, alignment: TabAlign, location: c.int) ---
	// Utility function to ensure that the tab stops are in increasing order.
	@(link_name = "pango_tab_array_sort")
	tab_array_sort :: proc(tab_array: ^TabArray) ---
	// Serializes a `PangoTabArray` to a string.
	//
	// In the resulting string, serialized tabs are separated by newlines or commas.
	//
	// Individual tabs are serialized to a string of the form
	//
	//     [ALIGNMENT:]POSITION[:DECIMAL_POINT]
	//
	// Where ALIGNMENT is one of _left_, _right_, _center_ or _decimal_, and
	// POSITION is the position of the tab, optionally followed by the unit _px_.
	// If ALIGNMENT is omitted, it defaults to _left_. If ALIGNMENT is _decimal_,
	// the DECIMAL_POINT character may be specified as a Unicode codepoint.
	//
	// Note that all tabs in the array must use the same unit.
	//
	// A typical example:
	//
	//     100px 200px center:300px right:400px
	// return transfer: full, nullable: false
	@(link_name = "pango_tab_array_to_string")
	tab_array_to_string :: proc(tab_array: ^TabArray) -> cstring ---
	@(link_name = "pango_context_get_type")
	context_get_type :: proc() -> c.size_t ---
	// Creates a new `PangoContext` initialized to default values.
	//
	// This function is not particularly useful as it should always
	// be followed by a [method@Pango.Context.set_font_map] call, and the
	// function [method@Pango.FontMap.create_context] does these two steps
	// together and hence users are recommended to use that.
	//
	// If you are using Pango as part of a higher-level system,
	// that system may have it's own way of create a `PangoContext`.
	// For instance, the GTK toolkit has, among others,
	// `gtk_widget_get_pango_context()`. Use those instead.
	// return transfer: full, nullable: false
	@(link_name = "pango_context_new")
	context_new :: proc() -> ^Context ---
	// Forces a change in the context, which will cause any `PangoLayout`
	// using this context to re-layout.
	//
	// This function is only useful when implementing a new backend
	// for Pango, something applications won't do. Backends should
	// call this function if they have attached extra data to the context
	// and such data is changed.
	@(link_name = "pango_context_changed")
	context_changed :: proc(context_: ^Context) ---
	// Retrieves the base direction for the context.
	//
	// See [method@Pango.Context.set_base_dir].
	@(link_name = "pango_context_get_base_dir")
	context_get_base_dir :: proc(context_: ^Context) -> Direction ---
	// Retrieves the base gravity for the context.
	//
	// See [method@Pango.Context.set_base_gravity].
	@(link_name = "pango_context_get_base_gravity")
	context_get_base_gravity :: proc(context_: ^Context) -> Gravity ---
	// Retrieve the default font description for the context.
	// return transfer: none, nullable: true
	@(link_name = "pango_context_get_font_description")
	context_get_font_description :: proc(context_: ^Context) -> ^FontDescription ---
	// Gets the `PangoFontMap` used to look up fonts for this context.
	// return transfer: none, nullable: true
	@(link_name = "pango_context_get_font_map")
	context_get_font_map :: proc(context_: ^Context) -> ^FontMap ---
	// Retrieves the gravity for the context.
	//
	// This is similar to [method@Pango.Context.get_base_gravity],
	// except for when the base gravity is %PANGO_GRAVITY_AUTO for
	// which [func@Pango.Gravity.get_for_matrix] is used to return the
	// gravity from the current context matrix.
	@(link_name = "pango_context_get_gravity")
	context_get_gravity :: proc(context_: ^Context) -> Gravity ---
	// Retrieves the gravity hint for the context.
	//
	// See [method@Pango.Context.set_gravity_hint] for details.
	@(link_name = "pango_context_get_gravity_hint")
	context_get_gravity_hint :: proc(context_: ^Context) -> GravityHint ---
	// Retrieves the global language tag for the context.
	@(link_name = "pango_context_get_language")
	context_get_language :: proc(context_: ^Context) -> ^Language ---
	// Gets the transformation matrix that will be applied when
	// rendering with this context.
	//
	// See [method@Pango.Context.set_matrix].
	// return transfer: none, nullable: true
	@(link_name = "pango_context_get_matrix")
	context_get_matrix :: proc(context_: ^Context) -> ^Matrix ---
	// Get overall metric information for a particular font description.
	//
	// Since the metrics may be substantially different for different scripts,
	// a language tag can be provided to indicate that the metrics should be
	// retrieved that correspond to the script(s) used by that language.
	//
	// The `PangoFontDescription` is interpreted in the same way as by [func@itemize],
	// and the family name may be a comma separated list of names. If characters
	// from multiple of these families would be used to render the string, then
	// the returned fonts would be a composite of the metrics for the fonts loaded
	// for the individual families.
	// return transfer: full, nullable: false
	@(link_name = "pango_context_get_metrics")
	context_get_metrics :: proc(context_: ^Context, desc: ^FontDescription, language: ^Language) -> ^FontMetrics ---
	// Returns whether font rendering with this context should
	// round glyph positions and widths.
	@(link_name = "pango_context_get_round_glyph_positions")
	context_get_round_glyph_positions :: proc(context_: ^Context) -> b32 ---
	// Returns the current serial number of @context.
	//
	// The serial number is initialized to an small number larger than zero
	// when a new context is created and is increased whenever the context
	// is changed using any of the setter functions, or the `PangoFontMap` it
	// uses to find fonts has changed. The serial may wrap, but will never
	// have the value 0. Since it can wrap, never compare it with "less than",
	// always use "not equals".
	//
	// This can be used to automatically detect changes to a `PangoContext`,
	// and is only useful when implementing objects that need update when their
	// `PangoContext` changes, like `PangoLayout`.
	@(link_name = "pango_context_get_serial")
	context_get_serial :: proc(context_: ^Context) -> c.uint ---
	// List all families for a context.
	@(link_name = "pango_context_list_families")
	context_list_families :: proc(context_: ^Context, families: [^]^^FontFamily, n_families: ^c.int) ---
	// Loads the font in one of the fontmaps in the context
	// that is the closest match for @desc.
	// return transfer: full, nullable: true
	@(link_name = "pango_context_load_font")
	context_load_font :: proc(context_: ^Context, desc: ^FontDescription) -> ^Font ---
	// Load a set of fonts in the context that can be used to render
	// a font matching @desc.
	// return transfer: full, nullable: true
	@(link_name = "pango_context_load_fontset")
	context_load_fontset :: proc(context_: ^Context, desc: ^FontDescription, language: ^Language) -> ^Fontset ---
	// Sets the base direction for the context.
	//
	// The base direction is used in applying the Unicode bidirectional
	// algorithm; if the @direction is %PANGO_DIRECTION_LTR or
	// %PANGO_DIRECTION_RTL, then the value will be used as the paragraph
	// direction in the Unicode bidirectional algorithm. A value of
	// %PANGO_DIRECTION_WEAK_LTR or %PANGO_DIRECTION_WEAK_RTL is used only
	// for paragraphs that do not contain any strong characters themselves.
	@(link_name = "pango_context_set_base_dir")
	context_set_base_dir :: proc(context_: ^Context, direction: Direction) ---
	// Sets the base gravity for the context.
	//
	// The base gravity is used in laying vertical text out.
	@(link_name = "pango_context_set_base_gravity")
	context_set_base_gravity :: proc(context_: ^Context, gravity: Gravity) ---
	// Set the default font description for the context
	@(link_name = "pango_context_set_font_description")
	context_set_font_description :: proc(context_: ^Context, desc: ^FontDescription) ---
	// Sets the font map to be searched when fonts are looked-up
	// in this context.
	//
	// This is only for internal use by Pango backends, a `PangoContext`
	// obtained via one of the recommended methods should already have a
	// suitable font map.
	@(link_name = "pango_context_set_font_map")
	context_set_font_map :: proc(context_: ^Context, font_map: ^FontMap) ---
	// Sets the gravity hint for the context.
	//
	// The gravity hint is used in laying vertical text out, and
	// is only relevant if gravity of the context as returned by
	// [method@Pango.Context.get_gravity] is set to %PANGO_GRAVITY_EAST
	// or %PANGO_GRAVITY_WEST.
	@(link_name = "pango_context_set_gravity_hint")
	context_set_gravity_hint :: proc(context_: ^Context, hint: GravityHint) ---
	// Sets the global language tag for the context.
	//
	// The default language for the locale of the running process
	// can be found using [func@Pango.Language.get_default].
	@(link_name = "pango_context_set_language")
	context_set_language :: proc(context_: ^Context, language: ^Language) ---
	// Sets the transformation matrix that will be applied when rendering
	// with this context.
	//
	// Note that reported metrics are in the user space coordinates before
	// the application of the matrix, not device-space coordinates after the
	// application of the matrix. So, they don't scale with the matrix, though
	// they may change slightly for different matrices, depending on how the
	// text is fit to the pixel grid.
	@(link_name = "pango_context_set_matrix")
	context_set_matrix :: proc(context_: ^Context, matrix_: ^Matrix) ---
	// Sets whether font rendering with this context should
	// round glyph positions and widths to integral positions,
	// in device units.
	//
	// This is useful when the renderer can't handle subpixel
	// positioning of glyphs.
	//
	// The default value is to round glyph positions, to remain
	// compatible with previous Pango behavior.
	@(link_name = "pango_context_set_round_glyph_positions")
	context_set_round_glyph_positions :: proc(context_: ^Context, round_positions: b32) ---
	@(link_name = "pango_coverage_get_type")
	coverage_get_type :: proc() -> c.size_t ---
	// Create a new `PangoCoverage`
	// return transfer: full, nullable: false
	@(link_name = "pango_coverage_new")
	coverage_new :: proc() -> ^Coverage ---
	// Copy an existing `PangoCoverage`.
	// return transfer: full, nullable: false
	@(link_name = "pango_coverage_copy")
	coverage_copy :: proc(coverage: ^Coverage) -> ^Coverage ---
	// Determine whether a particular index is covered by @coverage.
	@(link_name = "pango_coverage_get")
	coverage_get :: proc(coverage: ^Coverage, index_: c.int) -> CoverageLevel ---
	// Set the coverage for each index in @coverage to be the max (better)
	// value of the current coverage for the index and the coverage for
	// the corresponding index in @other.
	@(link_name = "pango_coverage_max")
	coverage_max :: proc(coverage: ^Coverage, other: ^Coverage) ---
	// Increase the reference count on the `PangoCoverage` by one.
	// return transfer: full, nullable: false
	@(link_name = "pango_coverage_ref")
	coverage_ref :: proc(coverage: ^Coverage) -> ^Coverage ---
	// Modify a particular index within @coverage
	@(link_name = "pango_coverage_set")
	coverage_set :: proc(coverage: ^Coverage, index_: c.int, level: CoverageLevel) ---
	// Convert a `PangoCoverage` structure into a flat binary format.
	@(link_name = "pango_coverage_to_bytes")
	coverage_to_bytes :: proc(coverage: ^Coverage, bytes: ^[^]u8, n_bytes: ^c.int) ---
	// Decrease the reference count on the `PangoCoverage` by one.
	//
	// If the result is zero, free the coverage and all associated memory.
	@(link_name = "pango_coverage_unref")
	coverage_unref :: proc(coverage: ^Coverage) ---
	// Convert data generated from [method@Pango.Coverage.to_bytes]
	// back to a `PangoCoverage`.
	// return transfer: full, nullable: true
	@(link_name = "pango_coverage_from_bytes")
	coverage_from_bytes_c :: proc(bytes: [^]u8, n_bytes: c.int) -> ^Coverage ---
	@(link_name = "pango_font_get_type")
	font_get_type :: proc() -> c.size_t ---
	// Returns a description of the font, with font size set in points.
	//
	// Use [method@Pango.Font.describe_with_absolute_size] if you want
	// the font size in device units.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_describe")
	font_describe :: proc(font: ^Font) -> ^FontDescription ---
	// Returns a description of the font, with absolute font size set
	// in device units.
	//
	// Use [method@Pango.Font.describe] if you want the font size in points.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_describe_with_absolute_size")
	font_describe_with_absolute_size :: proc(font: ^Font) -> ^FontDescription ---
	// Computes the coverage map for a given font and language tag.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_get_coverage")
	font_get_coverage :: proc(font: ^Font, language: ^Language) -> ^Coverage ---
	// Gets the `PangoFontFace` to which @font belongs.
	//
	// Note that this function can return `NULL` in cases
	// where the font outlives its font map.
	// return transfer: none, nullable: true
	@(link_name = "pango_font_get_face")
	font_get_face :: proc(font: ^Font) -> ^FontFace ---
	// Obtain the OpenType features that are provided by the font.
	//
	// These are passed to the rendering system, together with features
	// that have been explicitly set via attributes.
	//
	// Note that this does not include OpenType features which the
	// rendering system enables by default.
	@(link_name = "pango_font_get_features")
	font_get_features :: proc(font: ^Font, features: [^]harfbuzz.feature_t, len_: c.uint, num_features: ^c.uint) ---
	// Gets the font map for which the font was created.
	//
	// Note that the font maintains a *weak* reference to
	// the font map, so if all references to font map are
	// dropped, the font map will be finalized even if there
	// are fonts created with the font map that are still alive.
	// In that case this function will return %NULL.
	//
	// It is the responsibility of the user to ensure that the
	// font map is kept alive. In most uses this is not an issue
	// as a `PangoContext` holds a reference to the font map.
	// return transfer: none, nullable: true
	@(link_name = "pango_font_get_font_map")
	font_get_font_map :: proc(font: ^Font) -> ^FontMap ---
	// Gets the logical and ink extents of a glyph within a font.
	//
	// The coordinate system for each rectangle has its origin at the
	// base line and horizontal origin of the character with increasing
	// coordinates extending to the right and down. The macros PANGO_ASCENT(),
	// PANGO_DESCENT(), PANGO_LBEARING(), and PANGO_RBEARING() can be used to convert
	// from the extents rectangle to more traditional font metrics. The units
	// of the rectangles are in 1/PANGO_SCALE of a device unit.
	//
	// If @font is %NULL, this function gracefully sets some sane values in the
	// output variables and returns.
	@(link_name = "pango_font_get_glyph_extents")
	font_get_glyph_extents_c :: proc(font: ^Font, glyph: Glyph, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Returns the languages that are supported by @font.
	//
	// If the font backend does not provide this information,
	// %NULL is returned. For the fontconfig backend, this
	// corresponds to the FC_LANG member of the FcPattern.
	//
	// The returned array is only valid as long as the font
	// and its fontmap are valid.
	// return transfer: none, nullable: true
	@(link_name = "pango_font_get_languages")
	font_get_languages :: proc(font: ^Font) -> [^]^Language ---
	// Gets overall metric information for a font.
	//
	// Since the metrics may be substantially different for different scripts,
	// a language tag can be provided to indicate that the metrics should be
	// retrieved that correspond to the script(s) used by that language.
	//
	// If @font is %NULL, this function gracefully sets some sane values in the
	// output variables and returns.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_get_metrics")
	font_get_metrics :: proc(font: ^Font, language: ^Language) -> ^FontMetrics ---
	// Returns whether the font provides a glyph for this character.
	@(link_name = "pango_font_has_char")
	font_has_char :: proc(font: ^Font, wc: rune) -> b32 ---
	// Serializes the @font in a way that can be uniquely identified.
	//
	// There are no guarantees about the format of the output across different
	// versions of Pango.
	//
	// The intended use of this function is testing, benchmarking and debugging.
	// The format is not meant as a permanent storage format.
	//
	// To recreate a font from its serialized form, use [func@Pango.Font.deserialize].
	// return transfer: full, nullable: false
	@(link_name = "pango_font_serialize")
	font_serialize :: proc(font: ^Font) -> ^glib.Bytes ---
	// Frees an array of font descriptions.
	@(link_name = "pango_font_descriptions_free")
	font_descriptions_free_c :: proc(descs: [^]^FontDescription, n_descs: c.int) ---
	// Loads data previously created via [method@Pango.Font.serialize].
	//
	// For a discussion of the supported format, see that function.
	//
	// Note: to verify that the returned font is identical to
	// the one that was serialized, you can compare @bytes to the
	// result of serializing the font again.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_deserialize")
	font_deserialize_c :: proc(context_: ^Context, bytes: ^glib.Bytes, error_: ^^glib.Error) -> ^Font ---
	@(link_name = "pango_font_face_get_type")
	font_face_get_type :: proc() -> c.size_t ---
	// Returns a font description that matches the face.
	//
	// The resulting font description will have the family, style,
	// variant, weight and stretch of the face, but its size field
	// will be unset.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_face_describe")
	font_face_describe :: proc(face: ^FontFace) -> ^FontDescription ---
	// Gets a name representing the style of this face.
	//
	// Note that a font family may contain multiple faces
	// with the same name (e.g. a variable and a non-variable
	// face for the same style).
	@(link_name = "pango_font_face_get_face_name")
	font_face_get_face_name :: proc(face: ^FontFace) -> cstring ---
	// Gets the `PangoFontFamily` that @face belongs to.
	@(link_name = "pango_font_face_get_family")
	font_face_get_family :: proc(face: ^FontFace) -> ^FontFamily ---
	// Returns whether a `PangoFontFace` is synthesized.
	//
	// This will be the case if the underlying font rendering engine
	// creates this face from another face, by shearing, emboldening,
	// lightening or modifying it in some other way.
	@(link_name = "pango_font_face_is_synthesized")
	font_face_is_synthesized :: proc(face: ^FontFace) -> b32 ---
	// List the available sizes for a font.
	//
	// This is only applicable to bitmap fonts. For scalable fonts, stores
	// %NULL at the location pointed to by @sizes and 0 at the location pointed
	// to by @n_sizes. The sizes returned are in Pango units and are sorted
	// in ascending order.
	@(link_name = "pango_font_face_list_sizes")
	font_face_list_sizes :: proc(face: ^FontFace, sizes: [^]^c.int, n_sizes: ^c.int) ---
	@(link_name = "pango_font_family_get_type")
	font_family_get_type :: proc() -> c.size_t ---
	// Gets the `PangoFontFace` of @family with the given name.
	// return transfer: none, nullable: true
	@(link_name = "pango_font_family_get_face")
	font_family_get_face :: proc(family: ^FontFamily, name: cstring) -> ^FontFace ---
	// Gets the name of the family.
	//
	// The name is unique among all fonts for the font backend and can
	// be used in a `PangoFontDescription` to specify that a face from
	// this family is desired.
	@(link_name = "pango_font_family_get_name")
	font_family_get_name :: proc(family: ^FontFamily) -> cstring ---
	// A monospace font is a font designed for text display where the the
	// characters form a regular grid.
	//
	// For Western languages this would
	// mean that the advance width of all characters are the same, but
	// this categorization also includes Asian fonts which include
	// double-width characters: characters that occupy two grid cells.
	// g_unichar_iswide() returns a result that indicates whether a
	// character is typically double-width in a monospace font.
	//
	// The best way to find out the grid-cell size is to call
	// [method@Pango.FontMetrics.get_approximate_digit_width], since the
	// results of [method@Pango.FontMetrics.get_approximate_char_width] may
	// be affected by double-width characters.
	@(link_name = "pango_font_family_is_monospace")
	font_family_is_monospace :: proc(family: ^FontFamily) -> b32 ---
	// A variable font is a font which has axes that can be modified to
	// produce different faces.
	//
	// Such axes are also known as _variations_; see
	// [method@Pango.FontDescription.set_variations] for more information.
	@(link_name = "pango_font_family_is_variable")
	font_family_is_variable :: proc(family: ^FontFamily) -> b32 ---
	// Lists the different font faces that make up @family.
	//
	// The faces in a family share a common design, but differ in slant, weight,
	// width and other aspects.
	//
	// Note that the returned faces are not in any particular order, and
	// multiple faces may have the same name or characteristics.
	//
	// `PangoFontFamily` also implemented the [iface@Gio.ListModel] interface
	// for enumerating faces.
	@(link_name = "pango_font_family_list_faces")
	font_family_list_faces :: proc(family: ^FontFamily, faces: [^]^^FontFace, n_faces: ^c.int) ---
	@(link_name = "pango_font_map_get_type")
	font_map_get_type :: proc() -> c.size_t ---
	// Loads a font file with one or more fonts into the `PangoFontMap`.
	//
	// The added fonts will take precedence over preexisting
	// fonts with the same name.
	@(link_name = "pango_font_map_add_font_file")
	font_map_add_font_file_c :: proc(fontmap: ^FontMap, filename: cstring, error_: ^^glib.Error) -> b32 ---
	// Forces a change in the fontmap, which will cause any `PangoContext`
	// using this fontmap to change.
	//
	// This function is only useful when implementing a new backend
	// for Pango, something applications won't do. Backends should
	// call this function if they have attached extra data to the
	// fontmap and such data is changed.
	@(link_name = "pango_font_map_changed")
	font_map_changed :: proc(fontmap: ^FontMap) ---
	// Creates a `PangoContext` connected to @fontmap.
	//
	// This is equivalent to [ctor@Pango.Context.new] followed by
	// [method@Pango.Context.set_font_map].
	//
	// If you are using Pango as part of a higher-level system,
	// that system may have it's own way of create a `PangoContext`.
	// For instance, the GTK toolkit has, among others,
	// gtk_widget_get_pango_context(). Use those instead.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_map_create_context")
	font_map_create_context :: proc(fontmap: ^FontMap) -> ^Context ---
	// Gets a font family by name.
	// return transfer: none, nullable: true
	@(link_name = "pango_font_map_get_family")
	font_map_get_family :: proc(fontmap: ^FontMap, name: cstring) -> ^FontFamily ---
	// Returns the current serial number of @fontmap.
	//
	// The serial number is initialized to an small number larger than zero
	// when a new fontmap is created and is increased whenever the fontmap
	// is changed. It may wrap, but will never have the value 0. Since it can
	// wrap, never compare it with "less than", always use "not equals".
	//
	// The fontmap can only be changed using backend-specific API, like changing
	// fontmap resolution.
	//
	// This can be used to automatically detect changes to a `PangoFontMap`,
	// like in `PangoContext`.
	@(link_name = "pango_font_map_get_serial")
	font_map_get_serial :: proc(fontmap: ^FontMap) -> c.uint ---
	// List all families for a fontmap.
	//
	// Note that the returned families are not in any particular order.
	//
	// `PangoFontMap` also implemented the [iface@Gio.ListModel] interface
	// for enumerating families.
	@(link_name = "pango_font_map_list_families")
	font_map_list_families :: proc(fontmap: ^FontMap, families: [^]^^FontFamily, n_families: ^c.int) ---
	// Load the font in the fontmap that is the closest match for @desc.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_map_load_font")
	font_map_load_font :: proc(fontmap: ^FontMap, context_: ^Context, desc: ^FontDescription) -> ^Font ---
	// Load a set of fonts in the fontmap that can be used to render
	// a font matching @desc.
	// return transfer: full, nullable: true
	@(link_name = "pango_font_map_load_fontset")
	font_map_load_fontset :: proc(fontmap: ^FontMap, context_: ^Context, desc: ^FontDescription, language: ^Language) -> ^Fontset ---
	// Returns a new font that is like @font, except that it is scaled
	// by @scale, its backend-dependent configuration (e.g. cairo font options)
	// is replaced by the one in @context, and its variations are replaced
	// by @variations.
	//
	// Note that the scaling here is meant to be linear, so this
	// scaling can be used to render a font on a hi-dpi display
	// without changing its optical size.
	// return transfer: full, nullable: false
	@(link_name = "pango_font_map_reload_font")
	font_map_reload_font :: proc(fontmap: ^FontMap, font: ^Font, scale: c.double, context_: ^Context, variations: cstring) -> ^Font ---
	@(link_name = "pango_fontset_get_type")
	fontset_get_type :: proc() -> c.size_t ---
	// Iterates through all the fonts in a fontset, calling @func for
	// each one.
	//
	// If @func returns %TRUE, that stops the iteration.
	@(link_name = "pango_fontset_foreach")
	fontset_foreach :: proc(fontset: ^Fontset, func: FontsetForeachFunc, data: rawptr) ---
	// Returns the font in the fontset that contains the best
	// glyph for a Unicode character.
	// return transfer: full, nullable: false
	@(link_name = "pango_fontset_get_font")
	fontset_get_font :: proc(fontset: ^Fontset, wc: c.uint) -> ^Font ---
	// Get overall metric information for the fonts in the fontset.
	// return transfer: full, nullable: false
	@(link_name = "pango_fontset_get_metrics")
	fontset_get_metrics :: proc(fontset: ^Fontset) -> ^FontMetrics ---
	@(link_name = "pango_fontset_simple_get_type")
	fontset_simple_get_type :: proc() -> c.size_t ---
	// Creates a new `PangoFontsetSimple` for the given language.
	// return transfer: full, nullable: false
	@(link_name = "pango_fontset_simple_new")
	fontset_simple_new :: proc(language: ^Language) -> ^FontsetSimple ---
	// Adds a font to the fontset.
	//
	// The fontset takes ownership of @font.
	@(link_name = "pango_fontset_simple_append")
	fontset_simple_append :: proc(fontset: ^FontsetSimple, font: ^Font) ---
	// Returns the number of fonts in the fontset.
	@(link_name = "pango_fontset_simple_size")
	fontset_simple_size :: proc(fontset: ^FontsetSimple) -> c.int ---
	@(link_name = "pango_layout_get_type")
	layout_get_type :: proc() -> c.size_t ---
	// Create a new `PangoLayout` object with attributes initialized to
	// default values for a particular `PangoContext`.
	// return transfer: full, nullable: false
	@(link_name = "pango_layout_new")
	layout_new :: proc(context_: ^Context) -> ^Layout ---
	// Forces recomputation of any state in the `PangoLayout` that
	// might depend on the layout's context.
	//
	// This function should be called if you make changes to the context
	// subsequent to creating the layout.
	@(link_name = "pango_layout_context_changed")
	layout_context_changed :: proc(layout: ^Layout) ---
	// Creates a deep copy-by-value of the layout.
	//
	// The attribute list, tab array, and text from the original layout
	// are all copied by value.
	// return transfer: full, nullable: false
	@(link_name = "pango_layout_copy")
	layout_copy :: proc(src: ^Layout) -> ^Layout ---
	// Gets the alignment for the layout: how partial lines are
	// positioned within the horizontal space available.
	@(link_name = "pango_layout_get_alignment")
	layout_get_alignment :: proc(layout: ^Layout) -> Alignment ---
	// Gets the attribute list for the layout, if any.
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_get_attributes")
	layout_get_attributes :: proc(layout: ^Layout) -> ^AttrList ---
	// Gets whether to calculate the base direction for the layout
	// according to its contents.
	//
	// See [method@Pango.Layout.set_auto_dir].
	@(link_name = "pango_layout_get_auto_dir")
	layout_get_auto_dir :: proc(layout: ^Layout) -> b32 ---
	// Gets the Y position of baseline of the first line in @layout.
	@(link_name = "pango_layout_get_baseline")
	layout_get_baseline :: proc(layout: ^Layout) -> c.int ---
	// Given an index within a layout, determines the positions that of the
	// strong and weak cursors if the insertion point is at that index.
	//
	// This is a variant of [method@Pango.Layout.get_cursor_pos] that applies
	// font metric information about caret slope and offset to the positions
	// it returns.
	//
	// <picture>
	//   <source srcset="caret-metrics-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Caret metrics" src="caret-metrics-light.png">
	// </picture>
	@(link_name = "pango_layout_get_caret_pos")
	layout_get_caret_pos_c :: proc(layout: ^Layout, index_: c.int, strong_pos: ^Rectangle, weak_pos: ^Rectangle) ---
	// Returns the number of Unicode characters in the
	// the text of @layout.
	@(link_name = "pango_layout_get_character_count")
	layout_get_character_count :: proc(layout: ^Layout) -> c.int ---
	// Retrieves the `PangoContext` used for this layout.
	@(link_name = "pango_layout_get_context")
	layout_get_context :: proc(layout: ^Layout) -> ^Context ---
	// Given an index within a layout, determines the positions that of the
	// strong and weak cursors if the insertion point is at that index.
	//
	// The position of each cursor is stored as a zero-width rectangle
	// with the height of the run extents.
	//
	// <picture>
	//   <source srcset="cursor-positions-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Cursor positions" src="cursor-positions-light.png">
	// </picture>
	//
	// The strong cursor location is the location where characters of the
	// directionality equal to the base direction of the layout are inserted.
	// The weak cursor location is the location where characters of the
	// directionality opposite to the base direction of the layout are inserted.
	//
	// The following example shows text with both a strong and a weak cursor.
	//
	// <picture>
	//   <source srcset="split-cursor-dark.png" media="(prefers-color-scheme: dark)">
	//   <img alt="Strong and weak cursors" src="split-cursor-light.png">
	// </picture>
	//
	// The strong cursor has a little arrow pointing to the right, the weak
	// cursor to the left. Typing a 'c' in this situation will insert the
	// character after the 'b', and typing another Hebrew character, like 'ג',
	// will insert it at the end.
	@(link_name = "pango_layout_get_cursor_pos")
	layout_get_cursor_pos_c :: proc(layout: ^Layout, index_: c.int, strong_pos: ^Rectangle, weak_pos: ^Rectangle) ---
	// Gets the text direction at the given character position in @layout.
	@(link_name = "pango_layout_get_direction")
	layout_get_direction :: proc(layout: ^Layout, index: c.int) -> Direction ---
	// Gets the type of ellipsization being performed for @layout.
	//
	// See [method@Pango.Layout.set_ellipsize].
	//
	// Use [method@Pango.Layout.is_ellipsized] to query whether any
	// paragraphs were actually ellipsized.
	@(link_name = "pango_layout_get_ellipsize")
	layout_get_ellipsize :: proc(layout: ^Layout) -> EllipsizeMode ---
	// Computes the logical and ink extents of @layout.
	//
	// Logical extents are usually what you want for positioning things. Note
	// that both extents may have non-zero x and y. You may want to use those
	// to offset where you render the layout. Not doing that is a very typical
	// bug that shows up as right-to-left layouts not being correctly positioned
	// in a layout with a set width.
	//
	// The extents are given in layout coordinates and in Pango units; layout
	// coordinates begin at the top left corner of the layout.
	@(link_name = "pango_layout_get_extents")
	layout_get_extents_c :: proc(layout: ^Layout, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Gets the font description for the layout, if any.
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_get_font_description")
	layout_get_font_description :: proc(layout: ^Layout) -> ^FontDescription ---
	// Gets the height of layout used for ellipsization.
	//
	// See [method@Pango.Layout.set_height] for details.
	@(link_name = "pango_layout_get_height")
	layout_get_height :: proc(layout: ^Layout) -> c.int ---
	// Gets the paragraph indent width in Pango units.
	//
	// A negative value indicates a hanging indentation.
	@(link_name = "pango_layout_get_indent")
	layout_get_indent :: proc(layout: ^Layout) -> c.int ---
	// Returns an iterator to iterate over the visual extents of the layout.
	// return transfer: full, nullable: false
	@(link_name = "pango_layout_get_iter")
	layout_get_iter :: proc(layout: ^Layout) -> ^LayoutIter ---
	// Gets whether each complete line should be stretched to fill the entire
	// width of the layout.
	@(link_name = "pango_layout_get_justify")
	layout_get_justify :: proc(layout: ^Layout) -> b32 ---
	// Gets whether the last line should be stretched
	// to fill the entire width of the layout.
	@(link_name = "pango_layout_get_justify_last_line")
	layout_get_justify_last_line :: proc(layout: ^Layout) -> b32 ---
	// Retrieves a particular line from a `PangoLayout`.
	//
	// Use the faster [method@Pango.Layout.get_line_readonly] if you do not
	// plan to modify the contents of the line (glyphs, glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_get_line")
	layout_get_line :: proc(layout: ^Layout, line: c.int) -> ^LayoutLine ---
	// Retrieves the count of lines for the @layout.
	@(link_name = "pango_layout_get_line_count")
	layout_get_line_count :: proc(layout: ^Layout) -> c.int ---
	// Retrieves a particular line from a `PangoLayout`.
	//
	// This is a faster alternative to [method@Pango.Layout.get_line],
	// but the user is not expected to modify the contents of the line
	// (glyphs, glyph widths, etc.).
	// return transfer: none, nullable: true
	@(link_name = "pango_layout_get_line_readonly")
	layout_get_line_readonly :: proc(layout: ^Layout, line: c.int) -> ^LayoutLine ---
	// Gets the line spacing factor of @layout.
	//
	// See [method@Pango.Layout.set_line_spacing].
	@(link_name = "pango_layout_get_line_spacing")
	layout_get_line_spacing :: proc(layout: ^Layout) -> c.float ---
	// Returns the lines of the @layout as a list.
	//
	// Use the faster [method@Pango.Layout.get_lines_readonly] if you do not
	// plan to modify the contents of the lines (glyphs, glyph widths, etc.).
	@(link_name = "pango_layout_get_lines")
	layout_get_lines :: proc(layout: ^Layout) -> ^glib.SList ---
	// Returns the lines of the @layout as a list.
	//
	// This is a faster alternative to [method@Pango.Layout.get_lines],
	// but the user is not expected to modify the contents of the lines
	// (glyphs, glyph widths, etc.).
	@(link_name = "pango_layout_get_lines_readonly")
	layout_get_lines_readonly :: proc(layout: ^Layout) -> ^glib.SList ---
	// Retrieves an array of logical attributes for each character in
	// the @layout.
	@(link_name = "pango_layout_get_log_attrs")
	layout_get_log_attrs :: proc(layout: ^Layout, attrs: [^]^LogAttr, n_attrs: ^c.int) ---
	// Retrieves an array of logical attributes for each character in
	// the @layout.
	//
	// This is a faster alternative to [method@Pango.Layout.get_log_attrs].
	// The returned array is part of @layout and must not be modified.
	// Modifying the layout will invalidate the returned array.
	//
	// The number of attributes returned in @n_attrs will be one more
	// than the total number of characters in the layout, since there
	// need to be attributes corresponding to both the position before
	// the first character and the position after the last character.
	@(link_name = "pango_layout_get_log_attrs_readonly")
	layout_get_log_attrs_readonly_c :: proc(layout: ^Layout, n_attrs: ^c.int) -> [^]LogAttr ---
	// Computes the logical and ink extents of @layout in device units.
	//
	// This function just calls [method@Pango.Layout.get_extents] followed by
	// two [func@extents_to_pixels] calls, rounding @ink_rect and @logical_rect
	// such that the rounded rectangles fully contain the unrounded one (that is,
	// passes them as first argument to [func@Pango.extents_to_pixels]).
	@(link_name = "pango_layout_get_pixel_extents")
	layout_get_pixel_extents_c :: proc(layout: ^Layout, ink_rect: ^Rectangle, logical_rect: ^Rectangle) ---
	// Determines the logical width and height of a `PangoLayout` in device
	// units.
	//
	// [method@Pango.Layout.get_size] returns the width and height
	// scaled by %PANGO_SCALE. This is simply a convenience function
	// around [method@Pango.Layout.get_pixel_extents].
	@(link_name = "pango_layout_get_pixel_size")
	layout_get_pixel_size_c :: proc(layout: ^Layout, width: ^c.int, height: ^c.int) ---
	// Returns the current serial number of @layout.
	//
	// The serial number is initialized to an small number larger than zero
	// when a new layout is created and is increased whenever the layout is
	// changed using any of the setter functions, or the `PangoContext` it
	// uses has changed. The serial may wrap, but will never have the value 0.
	// Since it can wrap, never compare it with "less than", always use "not equals".
	//
	// This can be used to automatically detect changes to a `PangoLayout`,
	// and is useful for example to decide whether a layout needs redrawing.
	// To force the serial to be increased, use
	// [method@Pango.Layout.context_changed].
	@(link_name = "pango_layout_get_serial")
	layout_get_serial :: proc(layout: ^Layout) -> c.uint ---
	// Obtains whether @layout is in single paragraph mode.
	//
	// See [method@Pango.Layout.set_single_paragraph_mode].
	@(link_name = "pango_layout_get_single_paragraph_mode")
	layout_get_single_paragraph_mode :: proc(layout: ^Layout) -> b32 ---
	// Determines the logical width and height of a `PangoLayout` in Pango
	// units.
	//
	// This is simply a convenience function around [method@Pango.Layout.get_extents].
	@(link_name = "pango_layout_get_size")
	layout_get_size_c :: proc(layout: ^Layout, width: ^c.int, height: ^c.int) ---
	// Gets the amount of spacing between the lines of the layout.
	@(link_name = "pango_layout_get_spacing")
	layout_get_spacing :: proc(layout: ^Layout) -> c.int ---
	// Gets the current `PangoTabArray` used by this layout.
	//
	// If no `PangoTabArray` has been set, then the default tabs are
	// in use and %NULL is returned. Default tabs are every 8 spaces.
	//
	// The return value should be freed with [method@Pango.TabArray.free].
	// return transfer: full, nullable: true
	@(link_name = "pango_layout_get_tabs")
	layout_get_tabs :: proc(layout: ^Layout) -> ^TabArray ---
	// Gets the text in the layout.
	//
	// The returned text should not be freed or modified.
	@(link_name = "pango_layout_get_text")
	layout_get_text :: proc(layout: ^Layout) -> cstring ---
	// Counts the number of unknown glyphs in @layout.
	//
	// This function can be used to determine if there are any fonts
	// available to render all characters in a certain string, or when
	// used in combination with %PANGO_ATTR_FALLBACK, to check if a
	// certain font supports all the characters in the string.
	@(link_name = "pango_layout_get_unknown_glyphs_count")
	layout_get_unknown_glyphs_count :: proc(layout: ^Layout) -> c.int ---
	// Gets the width to which the lines of the `PangoLayout` should wrap.
	@(link_name = "pango_layout_get_width")
	layout_get_width :: proc(layout: ^Layout) -> c.int ---
	// Gets the wrap mode for the layout.
	//
	// Use [method@Pango.Layout.is_wrapped] to query whether
	// any paragraphs were actually wrapped.
	@(link_name = "pango_layout_get_wrap")
	layout_get_wrap :: proc(layout: ^Layout) -> WrapMode ---
	// Converts from byte @index_ within the @layout to line and X position.
	//
	// The X position is measured from the left edge of the line.
	@(link_name = "pango_layout_index_to_line_x")
	layout_index_to_line_x_c :: proc(layout: ^Layout, index_: c.int, trailing: b32, line: ^c.int, x_pos: ^c.int) ---
	// Converts from an index within a `PangoLayout` to the onscreen position
	// corresponding to the grapheme at that index.
	//
	// The returns is represented as rectangle. Note that `pos->x` is
	// always the leading edge of the grapheme and `pos->x + pos->width` the
	// trailing edge of the grapheme. If the directionality of the grapheme
	// is right-to-left, then `pos->width` will be negative.
	@(link_name = "pango_layout_index_to_pos")
	layout_index_to_pos_c :: proc(layout: ^Layout, index_: c.int, pos: ^Rectangle) ---
	// Queries whether the layout had to ellipsize any paragraphs.
	//
	// This returns %TRUE if the ellipsization mode for @layout
	// is not %PANGO_ELLIPSIZE_NONE, a positive width is set on @layout,
	// and there are paragraphs exceeding that width that have to be
	// ellipsized.
	@(link_name = "pango_layout_is_ellipsized")
	layout_is_ellipsized :: proc(layout: ^Layout) -> b32 ---
	// Queries whether the layout had to wrap any paragraphs.
	//
	// This returns %TRUE if a positive width is set on @layout,
	// and there are paragraphs exceeding the layout width that have
	// to be wrapped.
	@(link_name = "pango_layout_is_wrapped")
	layout_is_wrapped :: proc(layout: ^Layout) -> b32 ---
	// Computes a new cursor position from an old position and a direction.
	//
	// If @direction is positive, then the new position will cause the strong
	// or weak cursor to be displayed one position to right of where it was
	// with the old cursor position. If @direction is negative, it will be
	// moved to the left.
	//
	// In the presence of bidirectional text, the correspondence between
	// logical and visual order will depend on the direction of the current
	// run, and there may be jumps when the cursor is moved off of the end
	// of a run.
	//
	// Motion here is in cursor positions, not in characters, so a single
	// call to this function may move the cursor over multiple characters
	// when multiple characters combine to form a single grapheme.
	@(link_name = "pango_layout_move_cursor_visually")
	layout_move_cursor_visually_c :: proc(layout: ^Layout, strong: b32, old_index: c.int, old_trailing: c.int, direction: c.int, new_index: ^c.int, new_trailing: ^c.int) ---
	// Serializes the @layout for later deserialization via [func@Pango.Layout.deserialize].
	//
	// There are no guarantees about the format of the output across different
	// versions of Pango and [func@Pango.Layout.deserialize] will reject data
	// that it cannot parse.
	//
	// The intended use of this function is testing, benchmarking and debugging.
	// The format is not meant as a permanent storage format.
	// return transfer: full, nullable: false
	@(link_name = "pango_layout_serialize")
	layout_serialize :: proc(layout: ^Layout, flags: LayoutSerializeFlags) -> ^glib.Bytes ---
	// Sets the alignment for the layout: how partial lines are
	// positioned within the horizontal space available.
	//
	// The default alignment is %PANGO_ALIGN_LEFT.
	@(link_name = "pango_layout_set_alignment")
	layout_set_alignment :: proc(layout: ^Layout, alignment: Alignment) ---
	// Sets the text attributes for a layout object.
	//
	// References @attrs, so the caller can unref its reference.
	@(link_name = "pango_layout_set_attributes")
	layout_set_attributes :: proc(layout: ^Layout, attrs: ^AttrList) ---
	// Sets whether to calculate the base direction
	// for the layout according to its contents.
	//
	// When this flag is on (the default), then paragraphs in @layout that
	// begin with strong right-to-left characters (Arabic and Hebrew principally),
	// will have right-to-left layout, paragraphs with letters from other scripts
	// will have left-to-right layout. Paragraphs with only neutral characters
	// get their direction from the surrounding paragraphs.
	//
	// When %FALSE, the choice between left-to-right and right-to-left
	// layout is done according to the base direction of the layout's
	// `PangoContext`. (See [method@Pango.Context.set_base_dir]).
	//
	// When the auto-computed direction of a paragraph differs from the
	// base direction of the context, the interpretation of
	// %PANGO_ALIGN_LEFT and %PANGO_ALIGN_RIGHT are swapped.
	@(link_name = "pango_layout_set_auto_dir")
	layout_set_auto_dir :: proc(layout: ^Layout, auto_dir: b32) ---
	// Sets the type of ellipsization being performed for @layout.
	//
	// Depending on the ellipsization mode @ellipsize text is
	// removed from the start, middle, or end of text so they
	// fit within the width and height of layout set with
	// [method@Pango.Layout.set_width] and [method@Pango.Layout.set_height].
	//
	// If the layout contains characters such as newlines that
	// force it to be layed out in multiple paragraphs, then whether
	// each paragraph is ellipsized separately or the entire layout
	// is ellipsized as a whole depends on the set height of the layout.
	//
	// The default value is %PANGO_ELLIPSIZE_NONE.
	//
	// See [method@Pango.Layout.set_height] for details.
	@(link_name = "pango_layout_set_ellipsize")
	layout_set_ellipsize :: proc(layout: ^Layout, ellipsize: EllipsizeMode) ---
	// Sets the default font description for the layout.
	//
	// If no font description is set on the layout, the
	// font description from the layout's context is used.
	@(link_name = "pango_layout_set_font_description")
	layout_set_font_description :: proc(layout: ^Layout, desc: ^FontDescription) ---
	// Sets the height to which the `PangoLayout` should be ellipsized at.
	//
	// There are two different behaviors, based on whether @height is positive
	// or negative.
	//
	// If @height is positive, it will be the maximum height of the layout. Only
	// lines would be shown that would fit, and if there is any text omitted,
	// an ellipsis added. At least one line is included in each paragraph regardless
	// of how small the height value is. A value of zero will render exactly one
	// line for the entire layout.
	//
	// If @height is negative, it will be the (negative of) maximum number of lines
	// per paragraph. That is, the total number of lines shown may well be more than
	// this value if the layout contains multiple paragraphs of text.
	// The default value of -1 means that the first line of each paragraph is ellipsized.
	// This behavior may be changed in the future to act per layout instead of per
	// paragraph. File a bug against pango at
	// [https://gitlab.gnome.org/gnome/pango](https://gitlab.gnome.org/gnome/pango)
	// if your code relies on this behavior.
	//
	// Height setting only has effect if a positive width is set on
	// @layout and ellipsization mode of @layout is not %PANGO_ELLIPSIZE_NONE.
	// The behavior is undefined if a height other than -1 is set and
	// ellipsization mode is set to %PANGO_ELLIPSIZE_NONE, and may change in the
	// future.
	@(link_name = "pango_layout_set_height")
	layout_set_height :: proc(layout: ^Layout, height: c.int) ---
	// Sets the width in Pango units to indent each paragraph.
	//
	// A negative value of @indent will produce a hanging indentation.
	// That is, the first line will have the full width, and subsequent
	// lines will be indented by the absolute value of @indent.
	//
	// The indent setting is ignored if layout alignment is set to
	// %PANGO_ALIGN_CENTER.
	//
	// The default value is 0.
	@(link_name = "pango_layout_set_indent")
	layout_set_indent :: proc(layout: ^Layout, indent: c.int) ---
	// Sets whether each complete line should be stretched to fill the
	// entire width of the layout.
	//
	// Stretching is typically done by adding whitespace, but for some scripts
	// (such as Arabic), the justification may be done in more complex ways,
	// like extending the characters.
	//
	// Note that this setting is not implemented and so is ignored in
	// Pango older than 1.18.
	//
	// Note that tabs and justification conflict with each other:
	// Justification will move content away from its tab-aligned
	// positions.
	//
	// The default value is %FALSE.
	//
	// Also see [method@Pango.Layout.set_justify_last_line].
	@(link_name = "pango_layout_set_justify")
	layout_set_justify :: proc(layout: ^Layout, justify: b32) ---
	// Sets whether the last line should be stretched to fill the
	// entire width of the layout.
	//
	// This only has an effect if [method@Pango.Layout.set_justify] has
	// been called as well.
	//
	// The default value is %FALSE.
	@(link_name = "pango_layout_set_justify_last_line")
	layout_set_justify_last_line :: proc(layout: ^Layout, justify: b32) ---
	// Sets a factor for line spacing.
	//
	// Typical values are: 0, 1, 1.5, 2. The default values is 0.
	//
	// If @factor is non-zero, lines are placed so that
	//
	//     baseline2 = baseline1 + factor * height2
	//
	// where height2 is the line height of the second line
	// (as determined by the font(s)). In this case, the spacing
	// set with [method@Pango.Layout.set_spacing] is ignored.
	//
	// If @factor is zero (the default), spacing is applied as before.
	//
	// Note: for semantics that are closer to the CSS line-height
	// property, see [func@Pango.attr_line_height_new].
	@(link_name = "pango_layout_set_line_spacing")
	layout_set_line_spacing :: proc(layout: ^Layout, factor: c.float) ---
	// Sets the layout text and attribute list from marked-up text.
	//
	// See [Pango Markup](pango_markup.html)).
	//
	// Replaces the current text and attribute list.
	//
	// This is the same as [method@Pango.Layout.set_markup_with_accel],
	// but the markup text isn't scanned for accelerators.
	@(link_name = "pango_layout_set_markup")
	layout_set_markup :: proc(layout: ^Layout, markup: cstring, length: c.int) ---
	// Sets the layout text and attribute list from marked-up text.
	//
	// See [Pango Markup](pango_markup.html)).
	//
	// Replaces the current text and attribute list.
	//
	// If @accel_marker is nonzero, the given character will mark the
	// character following it as an accelerator. For example, @accel_marker
	// might be an ampersand or underscore. All characters marked
	// as an accelerator will receive a %PANGO_UNDERLINE_LOW attribute,
	// and the first character so marked will be returned in @accel_char.
	// Two @accel_marker characters following each other produce a single
	// literal @accel_marker character.
	@(link_name = "pango_layout_set_markup_with_accel")
	layout_set_markup_with_accel_c :: proc(layout: ^Layout, markup: cstring, length: c.int, accel_marker: rune, accel_char: ^rune) ---
	// Sets the single paragraph mode of @layout.
	//
	// If @setting is %TRUE, do not treat newlines and similar characters
	// as paragraph separators; instead, keep all text in a single paragraph,
	// and display a glyph for paragraph separator characters. Used when
	// you want to allow editing of newlines on a single text line.
	//
	// The default value is %FALSE.
	@(link_name = "pango_layout_set_single_paragraph_mode")
	layout_set_single_paragraph_mode :: proc(layout: ^Layout, setting: b32) ---
	// Sets the amount of spacing in Pango units between
	// the lines of the layout.
	//
	// When placing lines with spacing, Pango arranges things so that
	//
	//     line2.top = line1.bottom + spacing
	//
	// The default value is 0.
	//
	// Note: Since 1.44, Pango is using the line height (as determined
	// by the font) for placing lines when the line spacing factor is set
	// to a non-zero value with [method@Pango.Layout.set_line_spacing].
	// In that case, the @spacing set with this function is ignored.
	//
	// Note: for semantics that are closer to the CSS line-height
	// property, see [func@Pango.attr_line_height_new].
	@(link_name = "pango_layout_set_spacing")
	layout_set_spacing :: proc(layout: ^Layout, spacing: c.int) ---
	// Sets the tabs to use for @layout, overriding the default tabs.
	//
	// `PangoLayout` will place content at the next tab position
	// whenever it meets a Tab character (U+0009).
	//
	// By default, tabs are every 8 spaces. If @tabs is %NULL, the
	// default tabs are reinstated. @tabs is copied into the layout;
	// you must free your copy of @tabs yourself.
	//
	// Note that tabs and justification conflict with each other:
	// Justification will move content away from its tab-aligned
	// positions. The same is true for alignments other than
	// %PANGO_ALIGN_LEFT.
	@(link_name = "pango_layout_set_tabs")
	layout_set_tabs :: proc(layout: ^Layout, tabs: ^TabArray) ---
	// Sets the text of the layout.
	//
	// This function validates @text and renders invalid UTF-8
	// with a placeholder glyph.
	//
	// Note that if you have used [method@Pango.Layout.set_markup] or
	// [method@Pango.Layout.set_markup_with_accel] on @layout before, you
	// may want to call [method@Pango.Layout.set_attributes] to clear the
	// attributes set on the layout from the markup as this function does
	// not clear attributes.
	@(link_name = "pango_layout_set_text")
	layout_set_text :: proc(layout: ^Layout, text: cstring, length: c.int) ---
	// Sets the width to which the lines of the `PangoLayout` should wrap or
	// get ellipsized.
	//
	// The default value is -1: no width set.
	@(link_name = "pango_layout_set_width")
	layout_set_width :: proc(layout: ^Layout, width: c.int) ---
	// Sets the wrap mode.
	//
	// The wrap mode only has effect if a width is set on the layout
	// with [method@Pango.Layout.set_width]. To turn off wrapping,
	// set the width to -1.
	//
	// The default value is %PANGO_WRAP_WORD.
	@(link_name = "pango_layout_set_wrap")
	layout_set_wrap :: proc(layout: ^Layout, wrap: WrapMode) ---
	// A convenience method to serialize a layout to a file.
	//
	// It is equivalent to calling [method@Pango.Layout.serialize]
	// followed by [func@GLib.file_set_contents].
	//
	// See those two functions for details on the arguments.
	//
	// It is mostly intended for use inside a debugger to quickly dump
	// a layout to a file for later inspection.
	@(link_name = "pango_layout_write_to_file")
	layout_write_to_file_c :: proc(layout: ^Layout, flags: LayoutSerializeFlags, filename: cstring, error_: ^^glib.Error) -> b32 ---
	// Converts from X and Y position within a layout to the byte index to the
	// character at that logical position.
	//
	// If the Y position is not inside the layout, the closest position is
	// chosen (the position will be clamped inside the layout). If the X position
	// is not within the layout, then the start or the end of the line is
	// chosen as described for [method@Pango.LayoutLine.x_to_index]. If either
	// the X or Y positions were not inside the layout, then the function returns
	// %FALSE; on an exact hit, it returns %TRUE.
	@(link_name = "pango_layout_xy_to_index")
	layout_xy_to_index_c :: proc(layout: ^Layout, x: c.int, y: c.int, index_: ^c.int, trailing: ^c.int) -> b32 ---
	// Loads data previously created via [method@Pango.Layout.serialize].
	//
	// For a discussion of the supported format, see that function.
	//
	// Note: to verify that the returned layout is identical to
	// the one that was serialized, you can compare @bytes to the
	// result of serializing the layout again.
	// return transfer: full, nullable: true
	@(link_name = "pango_layout_deserialize")
	layout_deserialize_c :: proc(context_: ^Context, bytes: ^glib.Bytes, flags: LayoutDeserializeFlags, error_: ^^glib.Error) -> ^Layout ---
	@(link_name = "pango_renderer_get_type")
	renderer_get_type :: proc() -> c.size_t ---
	// Does initial setup before rendering operations on @renderer.
	//
	// [method@Pango.Renderer.deactivate] should be called when done drawing.
	// Calls such as [method@Pango.Renderer.draw_layout] automatically
	// activate the layout before drawing on it.
	//
	// Calls to [method@Pango.Renderer.activate] and
	// [method@Pango.Renderer.deactivate] can be nested and the
	// renderer will only be initialized and deinitialized once.
	@(link_name = "pango_renderer_activate")
	renderer_activate :: proc(renderer: ^Renderer) ---
	// Cleans up after rendering operations on @renderer.
	//
	// See docs for [method@Pango.Renderer.activate].
	@(link_name = "pango_renderer_deactivate")
	renderer_deactivate :: proc(renderer: ^Renderer) ---
	// Draw a squiggly line that approximately covers the given rectangle
	// in the style of an underline used to indicate a spelling error.
	//
	// The width of the underline is rounded to an integer number
	// of up/down segments and the resulting rectangle is centered
	// in the original rectangle.
	//
	// This should be called while @renderer is already active.
	// Use [method@Pango.Renderer.activate] to activate a renderer.
	@(link_name = "pango_renderer_draw_error_underline")
	renderer_draw_error_underline :: proc(renderer: ^Renderer, x: c.int, y: c.int, width: c.int, height: c.int) ---
	// Draws a single glyph with coordinates in device space.
	@(link_name = "pango_renderer_draw_glyph")
	renderer_draw_glyph :: proc(renderer: ^Renderer, font: ^Font, glyph: Glyph, x: c.double, y: c.double) ---
	// Draws the glyphs in @glyph_item with the specified `PangoRenderer`,
	// embedding the text associated with the glyphs in the output if the
	// output format supports it.
	//
	// This is useful for rendering text in PDF.
	//
	// Note that this method does not handle attributes in @glyph_item.
	// If you want colors, shapes and lines handled automatically according
	// to those attributes, you need to use pango_renderer_draw_layout_line()
	// or pango_renderer_draw_layout().
	//
	// Note that @text is the start of the text for layout, which is then
	// indexed by `glyph_item->item->offset`.
	//
	// If @text is %NULL, this simply calls [method@Pango.Renderer.draw_glyphs].
	//
	// The default implementation of this method simply falls back to
	// [method@Pango.Renderer.draw_glyphs].
	@(link_name = "pango_renderer_draw_glyph_item")
	renderer_draw_glyph_item :: proc(renderer: ^Renderer, text: cstring, glyph_item: ^GlyphItem, x: c.int, y: c.int) ---
	// Draws the glyphs in @glyphs with the specified `PangoRenderer`.
	@(link_name = "pango_renderer_draw_glyphs")
	renderer_draw_glyphs :: proc(renderer: ^Renderer, font: ^Font, glyphs: ^GlyphString, x: c.int, y: c.int) ---
	// Draws @layout with the specified `PangoRenderer`.
	//
	// This is equivalent to drawing the lines of the layout, at their
	// respective positions relative to @x, @y.
	@(link_name = "pango_renderer_draw_layout")
	renderer_draw_layout :: proc(renderer: ^Renderer, layout: ^Layout, x: c.int, y: c.int) ---
	// Draws @line with the specified `PangoRenderer`.
	//
	// This draws the glyph items that make up the line, as well as
	// shapes, backgrounds and lines that are specified by the attributes
	// of those items.
	@(link_name = "pango_renderer_draw_layout_line")
	renderer_draw_layout_line :: proc(renderer: ^Renderer, line: ^LayoutLine, x: c.int, y: c.int) ---
	// Draws an axis-aligned rectangle in user space coordinates with the
	// specified `PangoRenderer`.
	//
	// This should be called while @renderer is already active.
	// Use [method@Pango.Renderer.activate] to activate a renderer.
	@(link_name = "pango_renderer_draw_rectangle")
	renderer_draw_rectangle :: proc(renderer: ^Renderer, part: RenderPart, x: c.int, y: c.int, width: c.int, height: c.int) ---
	// Draws a trapezoid with the parallel sides aligned with the X axis
	// using the given `PangoRenderer`; coordinates are in device space.
	@(link_name = "pango_renderer_draw_trapezoid")
	renderer_draw_trapezoid :: proc(renderer: ^Renderer, part: RenderPart, y1_: c.double, x11: c.double, x21: c.double, y2: c.double, x12: c.double, x22: c.double) ---
	// Gets the current alpha for the specified part.
	@(link_name = "pango_renderer_get_alpha")
	renderer_get_alpha :: proc(renderer: ^Renderer, part: RenderPart) -> u16 ---
	// Gets the current rendering color for the specified part.
	// return transfer: none, nullable: true
	@(link_name = "pango_renderer_get_color")
	renderer_get_color :: proc(renderer: ^Renderer, part: RenderPart) -> ^Color ---
	// Gets the components that are included in the output of the renderer.
	@(link_name = "pango_renderer_get_components")
	renderer_get_components :: proc(renderer: ^Renderer) -> RenderComponent ---
	// Gets the layout currently being rendered using @renderer.
	//
	// Calling this function only makes sense from inside a subclass's
	// methods, like in its draw_shape vfunc, for example.
	//
	// The returned layout should not be modified while still being
	// rendered.
	// return transfer: none, nullable: true
	@(link_name = "pango_renderer_get_layout")
	renderer_get_layout :: proc(renderer: ^Renderer) -> ^Layout ---
	// Gets the layout line currently being rendered using @renderer.
	//
	// Calling this function only makes sense from inside a subclass's
	// methods, like in its draw_shape vfunc, for example.
	//
	// The returned layout line should not be modified while still being
	// rendered.
	// return transfer: none, nullable: true
	@(link_name = "pango_renderer_get_layout_line")
	renderer_get_layout_line :: proc(renderer: ^Renderer) -> ^LayoutLine ---
	// Gets the transformation matrix that will be applied when
	// rendering.
	//
	// See [method@Pango.Renderer.set_matrix].
	// return transfer: none, nullable: true
	@(link_name = "pango_renderer_get_matrix")
	renderer_get_matrix :: proc(renderer: ^Renderer) -> ^Matrix ---
	// Informs Pango that the way that the rendering is done
	// for @part has changed.
	//
	// This should be called if the rendering changes in a way that would
	// prevent multiple pieces being joined together into one drawing call.
	// For instance, if a subclass of `PangoRenderer` was to add a stipple
	// option for drawing underlines, it needs to call
	//
	// ```
	// pango_renderer_part_changed (render, PANGO_RENDER_PART_UNDERLINE);
	// ```
	//
	// When the stipple changes or underlines with different stipples
	// might be joined together. Pango automatically calls this for
	// changes to colors. (See [method@Pango.Renderer.set_color])
	@(link_name = "pango_renderer_part_changed")
	renderer_part_changed :: proc(renderer: ^Renderer, part: RenderPart) ---
	// Sets the alpha for part of the rendering.
	//
	// Note that the alpha may only be used if a color is
	// specified for @part as well.
	@(link_name = "pango_renderer_set_alpha")
	renderer_set_alpha :: proc(renderer: ^Renderer, part: RenderPart, alpha: u16) ---
	// Sets the color for part of the rendering.
	//
	// Also see [method@Pango.Renderer.set_alpha].
	@(link_name = "pango_renderer_set_color")
	renderer_set_color :: proc(renderer: ^Renderer, part: RenderPart, color: ^Color) ---
	// Sets the components to include in the output of the renderer.
	@(link_name = "pango_renderer_set_components")
	renderer_set_components :: proc(renderer: ^Renderer, components: RenderComponent) ---
	// Sets the transformation matrix that will be applied when rendering.
	@(link_name = "pango_renderer_set_matrix")
	renderer_set_matrix :: proc(renderer: ^Renderer, matrix_: ^Matrix) ---
}

find_paragraph_boundary_vals :: proc(text: cstring, length: c.int) -> (c.int, c.int) {
	out_paragraph_delimiter_index: c.int
	out_next_paragraph_start: c.int
	find_paragraph_boundary_c(
		text,
		length,
		&out_paragraph_delimiter_index,
		&out_next_paragraph_start,
	)
	return out_paragraph_delimiter_index, out_next_paragraph_start
}
find_paragraph_boundary :: proc {
	find_paragraph_boundary_c,
	find_paragraph_boundary_vals,
}
get_mirror_char_vals :: proc(ch: rune) -> (rune, bool) {
	out_mirrored_ch: rune
	res := get_mirror_char_c(ch, &out_mirrored_ch)
	return out_mirrored_ch, bool(res)
}
get_mirror_char :: proc {
	get_mirror_char_c,
	get_mirror_char_vals,
}
markup_parser_finish_err :: proc(
	context_: ^glib.MarkupParseContext,
	attr_list: ^^AttrList,
	text: ^cstring,
	accel_char: ^rune,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := markup_parser_finish_c(context_, attr_list, text, accel_char, &err)
	return res, err
}
markup_parser_finish :: proc {
	markup_parser_finish_c,
	markup_parser_finish_err,
}
parse_enum_vals :: proc(type_: c.size_t, str: cstring, warn: b32) -> (c.int, cstring, bool) {
	out_value: c.int
	out_possible_values: cstring
	res := parse_enum_c(type_, str, &out_value, warn, &out_possible_values)
	return out_value, out_possible_values, bool(res)
}
parse_enum :: proc {
	parse_enum_c,
	parse_enum_vals,
}
parse_markup_err :: proc(
	markup_text: cstring,
	length: c.int,
	accel_marker: rune,
	attr_list: ^^AttrList,
	text: ^cstring,
	accel_char: ^rune,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := parse_markup_c(markup_text, length, accel_marker, attr_list, text, accel_char, &err)
	return res, err
}
parse_markup :: proc {
	parse_markup_c,
	parse_markup_err,
}
parse_stretch_vals :: proc(str: cstring, warn: b32) -> (Stretch, bool) {
	out_stretch: Stretch
	res := parse_stretch_c(str, &out_stretch, warn)
	return out_stretch, bool(res)
}
parse_stretch :: proc {
	parse_stretch_c,
	parse_stretch_vals,
}
parse_style_vals :: proc(str: cstring, warn: b32) -> (Style, bool) {
	out_style: Style
	res := parse_style_c(str, &out_style, warn)
	return out_style, bool(res)
}
parse_style :: proc {
	parse_style_c,
	parse_style_vals,
}
parse_variant_vals :: proc(str: cstring, warn: b32) -> (Variant, bool) {
	out_variant: Variant
	res := parse_variant_c(str, &out_variant, warn)
	return out_variant, bool(res)
}
parse_variant :: proc {
	parse_variant_c,
	parse_variant_vals,
}
parse_weight_vals :: proc(str: cstring, warn: b32) -> (Weight, bool) {
	out_weight: Weight
	res := parse_weight_c(str, &out_weight, warn)
	return out_weight, bool(res)
}
parse_weight :: proc {
	parse_weight_c,
	parse_weight_vals,
}
shape_vals :: proc(text: cstring, length: c.int, analysis: ^Analysis) -> GlyphString {
	out_glyphs: GlyphString
	shape_c(text, length, analysis, &out_glyphs)
	return out_glyphs
}
shape :: proc {
	shape_c,
	shape_vals,
}
shape_full_vals :: proc(
	item_text: cstring,
	item_length: c.int,
	paragraph_text: cstring,
	paragraph_length: c.int,
	analysis: ^Analysis,
) -> GlyphString {
	out_glyphs: GlyphString
	shape_full_c(item_text, item_length, paragraph_text, paragraph_length, analysis, &out_glyphs)
	return out_glyphs
}
shape_full :: proc {
	shape_full_c,
	shape_full_vals,
}
shape_item_vals :: proc(
	item: ^Item,
	paragraph_text: cstring,
	paragraph_length: c.int,
	log_attrs: ^LogAttr,
	flags: ShapeFlags,
) -> GlyphString {
	out_glyphs: GlyphString
	shape_item_c(item, paragraph_text, paragraph_length, log_attrs, &out_glyphs, flags)
	return out_glyphs
}
shape_item :: proc {
	shape_item_c,
	shape_item_vals,
}
shape_with_flags_vals :: proc(
	item_text: cstring,
	item_length: c.int,
	paragraph_text: cstring,
	paragraph_length: c.int,
	analysis: ^Analysis,
	flags: ShapeFlags,
) -> GlyphString {
	out_glyphs: GlyphString
	shape_with_flags_c(
		item_text,
		item_length,
		paragraph_text,
		paragraph_length,
		analysis,
		&out_glyphs,
		flags,
	)
	return out_glyphs
}
shape_with_flags :: proc {
	shape_with_flags_c,
	shape_with_flags_vals,
}
attr_iterator_get_font_vals :: proc(
	iterator: ^AttrIterator,
	desc: ^FontDescription,
) -> (
	^Language,
	^glib.SList,
) {
	out_language: ^Language
	out_extra_attrs: ^glib.SList
	attr_iterator_get_font_c(iterator, desc, &out_language, &out_extra_attrs)
	return out_language, out_extra_attrs
}
attr_iterator_get_font :: proc {
	attr_iterator_get_font_c,
	attr_iterator_get_font_vals,
}
attr_iterator_range_vals :: proc(iterator: ^AttrIterator) -> (c.int, c.int) {
	out_start: c.int
	out_end: c.int
	attr_iterator_range_c(iterator, &out_start, &out_end)
	return out_start, out_end
}
attr_iterator_range :: proc {
	attr_iterator_range_c,
	attr_iterator_range_vals,
}
color_parse_with_alpha_vals :: proc(color: ^Color, spec: cstring) -> (u16, bool) {
	out_alpha: u16
	res := color_parse_with_alpha_c(color, &out_alpha, spec)
	return out_alpha, bool(res)
}
color_parse_with_alpha :: proc {
	color_parse_with_alpha_c,
	color_parse_with_alpha_vals,
}
glyph_string_extents_vals :: proc(glyphs: ^GlyphString, font: ^Font) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	glyph_string_extents_c(glyphs, font, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
glyph_string_extents :: proc {
	glyph_string_extents_c,
	glyph_string_extents_vals,
}
glyph_string_extents_range_vals :: proc(
	glyphs: ^GlyphString,
	start: c.int,
	end: c.int,
	font: ^Font,
) -> (
	Rectangle,
	Rectangle,
) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	glyph_string_extents_range_c(glyphs, start, end, font, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
glyph_string_extents_range :: proc {
	glyph_string_extents_range_c,
	glyph_string_extents_range_vals,
}
glyph_string_index_to_x_vals :: proc(
	glyphs: ^GlyphString,
	text: cstring,
	length: c.int,
	analysis: ^Analysis,
	index_: c.int,
	trailing: b32,
) -> c.int {
	out_x_pos: c.int
	glyph_string_index_to_x_c(glyphs, text, length, analysis, index_, trailing, &out_x_pos)
	return out_x_pos
}
glyph_string_index_to_x :: proc {
	glyph_string_index_to_x_c,
	glyph_string_index_to_x_vals,
}
glyph_string_index_to_x_full_vals :: proc(
	glyphs: ^GlyphString,
	text: cstring,
	length: c.int,
	analysis: ^Analysis,
	attrs: ^LogAttr,
	index_: c.int,
	trailing: b32,
) -> c.int {
	out_x_pos: c.int
	glyph_string_index_to_x_full_c(
		glyphs,
		text,
		length,
		analysis,
		attrs,
		index_,
		trailing,
		&out_x_pos,
	)
	return out_x_pos
}
glyph_string_index_to_x_full :: proc {
	glyph_string_index_to_x_full_c,
	glyph_string_index_to_x_full_vals,
}
glyph_string_x_to_index_vals :: proc(
	glyphs: ^GlyphString,
	text: cstring,
	length: c.int,
	analysis: ^Analysis,
	x_pos: c.int,
) -> (
	c.int,
	c.int,
) {
	out_index_: c.int
	out_trailing: c.int
	glyph_string_x_to_index_c(glyphs, text, length, analysis, x_pos, &out_index_, &out_trailing)
	return out_index_, out_trailing
}
glyph_string_x_to_index :: proc {
	glyph_string_x_to_index_c,
	glyph_string_x_to_index_vals,
}
language_get_scripts_out_slice :: proc(language: ^Language) -> []Script {
	out_len: c.int
	ptr := language_get_scripts_c(language, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
language_get_scripts :: proc {
	language_get_scripts_c,
	language_get_scripts_out_slice,
}
layout_iter_get_char_extents_vals :: proc(iter: ^LayoutIter) -> Rectangle {
	out_logical_rect: Rectangle
	layout_iter_get_char_extents_c(iter, &out_logical_rect)
	return out_logical_rect
}
layout_iter_get_char_extents :: proc {
	layout_iter_get_char_extents_c,
	layout_iter_get_char_extents_vals,
}
layout_iter_get_cluster_extents_vals :: proc(iter: ^LayoutIter) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_iter_get_cluster_extents_c(iter, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_iter_get_cluster_extents :: proc {
	layout_iter_get_cluster_extents_c,
	layout_iter_get_cluster_extents_vals,
}
layout_iter_get_layout_extents_vals :: proc(iter: ^LayoutIter) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_iter_get_layout_extents_c(iter, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_iter_get_layout_extents :: proc {
	layout_iter_get_layout_extents_c,
	layout_iter_get_layout_extents_vals,
}
layout_iter_get_line_extents_vals :: proc(iter: ^LayoutIter) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_iter_get_line_extents_c(iter, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_iter_get_line_extents :: proc {
	layout_iter_get_line_extents_c,
	layout_iter_get_line_extents_vals,
}
layout_iter_get_line_yrange_vals :: proc(iter: ^LayoutIter) -> (c.int, c.int) {
	out_y0_: c.int
	out_y1_: c.int
	layout_iter_get_line_yrange_c(iter, &out_y0_, &out_y1_)
	return out_y0_, out_y1_
}
layout_iter_get_line_yrange :: proc {
	layout_iter_get_line_yrange_c,
	layout_iter_get_line_yrange_vals,
}
layout_iter_get_run_extents_vals :: proc(iter: ^LayoutIter) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_iter_get_run_extents_c(iter, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_iter_get_run_extents :: proc {
	layout_iter_get_run_extents_c,
	layout_iter_get_run_extents_vals,
}
layout_line_get_extents_vals :: proc(line: ^LayoutLine) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_line_get_extents_c(line, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_line_get_extents :: proc {
	layout_line_get_extents_c,
	layout_line_get_extents_vals,
}
layout_line_get_height_vals :: proc(line: ^LayoutLine) -> c.int {
	out_height: c.int
	layout_line_get_height_c(line, &out_height)
	return out_height
}
layout_line_get_height :: proc {
	layout_line_get_height_c,
	layout_line_get_height_vals,
}
layout_line_get_pixel_extents_vals :: proc(layout_line: ^LayoutLine) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_line_get_pixel_extents_c(layout_line, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_line_get_pixel_extents :: proc {
	layout_line_get_pixel_extents_c,
	layout_line_get_pixel_extents_vals,
}
layout_line_index_to_x_vals :: proc(line: ^LayoutLine, index_: c.int, trailing: b32) -> c.int {
	out_x_pos: c.int
	layout_line_index_to_x_c(line, index_, trailing, &out_x_pos)
	return out_x_pos
}
layout_line_index_to_x :: proc {
	layout_line_index_to_x_c,
	layout_line_index_to_x_vals,
}
layout_line_x_to_index_vals :: proc(line: ^LayoutLine, x_pos: c.int) -> (c.int, c.int, bool) {
	out_index_: c.int
	out_trailing: c.int
	res := layout_line_x_to_index_c(line, x_pos, &out_index_, &out_trailing)
	return out_index_, out_trailing, bool(res)
}
layout_line_x_to_index :: proc {
	layout_line_x_to_index_c,
	layout_line_x_to_index_vals,
}
matrix_get_font_scale_factors_vals :: proc(matrix_: ^Matrix) -> (c.double, c.double) {
	out_xscale: c.double
	out_yscale: c.double
	matrix_get_font_scale_factors_c(matrix_, &out_xscale, &out_yscale)
	return out_xscale, out_yscale
}
matrix_get_font_scale_factors :: proc {
	matrix_get_font_scale_factors_c,
	matrix_get_font_scale_factors_vals,
}
script_iter_get_range_vals :: proc(iter: ^ScriptIter) -> (cstring, cstring, Script) {
	out_start: cstring
	out_end: cstring
	out_script: Script
	script_iter_get_range_c(iter, &out_start, &out_end, &out_script)
	return out_start, out_end, out_script
}
script_iter_get_range :: proc {
	script_iter_get_range_c,
	script_iter_get_range_vals,
}
tab_array_get_tab_vals :: proc(tab_array: ^TabArray, tab_index: c.int) -> (TabAlign, c.int) {
	out_alignment: TabAlign
	out_location: c.int
	tab_array_get_tab_c(tab_array, tab_index, &out_alignment, &out_location)
	return out_alignment, out_location
}
tab_array_get_tab :: proc {
	tab_array_get_tab_c,
	tab_array_get_tab_vals,
}
coverage_from_bytes_slice :: proc(bytes: []u8) -> ^Coverage {
	return coverage_from_bytes_c(raw_data(bytes), c.int(len(bytes)))
}
coverage_from_bytes :: proc {
	coverage_from_bytes_c,
	coverage_from_bytes_slice,
}
font_get_glyph_extents_vals :: proc(font: ^Font, glyph: Glyph) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	font_get_glyph_extents_c(font, glyph, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
font_get_glyph_extents :: proc {
	font_get_glyph_extents_c,
	font_get_glyph_extents_vals,
}
font_descriptions_free_slice :: proc(descs: []^FontDescription) {
	font_descriptions_free_c(raw_data(descs), c.int(len(descs)))
}
font_descriptions_free :: proc {
	font_descriptions_free_c,
	font_descriptions_free_slice,
}
font_deserialize_err :: proc(context_: ^Context, bytes: ^glib.Bytes) -> (^Font, ^glib.Error) {
	err: ^glib.Error
	res := font_deserialize_c(context_, bytes, &err)
	return res, err
}
font_deserialize :: proc {
	font_deserialize_c,
	font_deserialize_err,
}
font_map_add_font_file_err :: proc(fontmap: ^FontMap, filename: cstring) -> (b32, ^glib.Error) {
	err: ^glib.Error
	res := font_map_add_font_file_c(fontmap, filename, &err)
	return res, err
}
font_map_add_font_file :: proc {
	font_map_add_font_file_c,
	font_map_add_font_file_err,
}
layout_get_caret_pos_vals :: proc(layout: ^Layout, index_: c.int) -> (Rectangle, Rectangle) {
	out_strong_pos: Rectangle
	out_weak_pos: Rectangle
	layout_get_caret_pos_c(layout, index_, &out_strong_pos, &out_weak_pos)
	return out_strong_pos, out_weak_pos
}
layout_get_caret_pos :: proc {
	layout_get_caret_pos_c,
	layout_get_caret_pos_vals,
}
layout_get_cursor_pos_vals :: proc(layout: ^Layout, index_: c.int) -> (Rectangle, Rectangle) {
	out_strong_pos: Rectangle
	out_weak_pos: Rectangle
	layout_get_cursor_pos_c(layout, index_, &out_strong_pos, &out_weak_pos)
	return out_strong_pos, out_weak_pos
}
layout_get_cursor_pos :: proc {
	layout_get_cursor_pos_c,
	layout_get_cursor_pos_vals,
}
layout_get_extents_vals :: proc(layout: ^Layout) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_get_extents_c(layout, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_get_extents :: proc {
	layout_get_extents_c,
	layout_get_extents_vals,
}
layout_get_log_attrs_readonly_out_slice :: proc(layout: ^Layout) -> []LogAttr {
	out_len: c.int
	ptr := layout_get_log_attrs_readonly_c(layout, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
layout_get_log_attrs_readonly :: proc {
	layout_get_log_attrs_readonly_c,
	layout_get_log_attrs_readonly_out_slice,
}
layout_get_pixel_extents_vals :: proc(layout: ^Layout) -> (Rectangle, Rectangle) {
	out_ink_rect: Rectangle
	out_logical_rect: Rectangle
	layout_get_pixel_extents_c(layout, &out_ink_rect, &out_logical_rect)
	return out_ink_rect, out_logical_rect
}
layout_get_pixel_extents :: proc {
	layout_get_pixel_extents_c,
	layout_get_pixel_extents_vals,
}
layout_get_pixel_size_vals :: proc(layout: ^Layout) -> (c.int, c.int) {
	out_width: c.int
	out_height: c.int
	layout_get_pixel_size_c(layout, &out_width, &out_height)
	return out_width, out_height
}
layout_get_pixel_size :: proc {
	layout_get_pixel_size_c,
	layout_get_pixel_size_vals,
}
layout_get_size_vals :: proc(layout: ^Layout) -> (c.int, c.int) {
	out_width: c.int
	out_height: c.int
	layout_get_size_c(layout, &out_width, &out_height)
	return out_width, out_height
}
layout_get_size :: proc {
	layout_get_size_c,
	layout_get_size_vals,
}
layout_index_to_line_x_vals :: proc(
	layout: ^Layout,
	index_: c.int,
	trailing: b32,
) -> (
	c.int,
	c.int,
) {
	out_line: c.int
	out_x_pos: c.int
	layout_index_to_line_x_c(layout, index_, trailing, &out_line, &out_x_pos)
	return out_line, out_x_pos
}
layout_index_to_line_x :: proc {
	layout_index_to_line_x_c,
	layout_index_to_line_x_vals,
}
layout_index_to_pos_vals :: proc(layout: ^Layout, index_: c.int) -> Rectangle {
	out_pos: Rectangle
	layout_index_to_pos_c(layout, index_, &out_pos)
	return out_pos
}
layout_index_to_pos :: proc {
	layout_index_to_pos_c,
	layout_index_to_pos_vals,
}
layout_move_cursor_visually_vals :: proc(
	layout: ^Layout,
	strong: b32,
	old_index: c.int,
	old_trailing: c.int,
	direction: c.int,
) -> (
	c.int,
	c.int,
) {
	out_new_index: c.int
	out_new_trailing: c.int
	layout_move_cursor_visually_c(
		layout,
		strong,
		old_index,
		old_trailing,
		direction,
		&out_new_index,
		&out_new_trailing,
	)
	return out_new_index, out_new_trailing
}
layout_move_cursor_visually :: proc {
	layout_move_cursor_visually_c,
	layout_move_cursor_visually_vals,
}
layout_set_markup_with_accel_vals :: proc(
	layout: ^Layout,
	markup: cstring,
	length: c.int,
	accel_marker: rune,
) -> rune {
	out_accel_char: rune
	layout_set_markup_with_accel_c(layout, markup, length, accel_marker, &out_accel_char)
	return out_accel_char
}
layout_set_markup_with_accel :: proc {
	layout_set_markup_with_accel_c,
	layout_set_markup_with_accel_vals,
}
layout_write_to_file_err :: proc(
	layout: ^Layout,
	flags: LayoutSerializeFlags,
	filename: cstring,
) -> (
	b32,
	^glib.Error,
) {
	err: ^glib.Error
	res := layout_write_to_file_c(layout, flags, filename, &err)
	return res, err
}
layout_write_to_file :: proc {
	layout_write_to_file_c,
	layout_write_to_file_err,
}
layout_xy_to_index_vals :: proc(layout: ^Layout, x: c.int, y: c.int) -> (c.int, c.int, bool) {
	out_index_: c.int
	out_trailing: c.int
	res := layout_xy_to_index_c(layout, x, y, &out_index_, &out_trailing)
	return out_index_, out_trailing, bool(res)
}
layout_xy_to_index :: proc {
	layout_xy_to_index_c,
	layout_xy_to_index_vals,
}
layout_deserialize_err :: proc(
	context_: ^Context,
	bytes: ^glib.Bytes,
	flags: LayoutDeserializeFlags,
) -> (
	^Layout,
	^glib.Error,
) {
	err: ^glib.Error
	res := layout_deserialize_c(context_, bytes, flags, &err)
	return res, err
}
layout_deserialize :: proc {
	layout_deserialize_c,
	layout_deserialize_err,
}

PROP_FONTFAMILY_IS_MONOSPACE :: "is-monospace"
PROP_FONTFAMILY_IS_VARIABLE :: "is-variable"
PROP_FONTFAMILY_ITEM_TYPE :: "item-type"
PROP_FONTFAMILY_N_ITEMS :: "n-items"
PROP_FONTFAMILY_NAME :: "name"
PROP_FONTMAP_ITEM_TYPE :: "item-type"
PROP_FONTMAP_N_ITEMS :: "n-items"
as_context :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Context {return gobject.type_cast(Context, instance, context_get_type)}
as_coverage :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Coverage {return gobject.type_cast(Coverage, instance, coverage_get_type)}
as_font :: #force_inline proc "contextless" (instance: rawptr) -> ^Font {return gobject.type_cast(
		Font,
		instance,
		font_get_type,
	)}
as_font_face :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FontFace {return gobject.type_cast(FontFace, instance, font_face_get_type)}
as_font_family :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FontFamily {return gobject.type_cast(FontFamily, instance, font_family_get_type)}
as_font_map :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FontMap {return gobject.type_cast(FontMap, instance, font_map_get_type)}
as_fontset :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Fontset {return gobject.type_cast(Fontset, instance, fontset_get_type)}
as_fontset_simple :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^FontsetSimple {return gobject.type_cast(FontsetSimple, instance, fontset_simple_get_type)}
as_layout :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Layout {return gobject.type_cast(Layout, instance, layout_get_type)}
as_renderer :: #force_inline proc "contextless" (
	instance: rawptr,
) -> ^Renderer {return gobject.type_cast(Renderer, instance, renderer_get_type)}
