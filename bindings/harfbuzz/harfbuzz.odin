package harfbuzz

import freetype2 "../freetype2"
import glib "../glib"
import "core:c"

// Data type for booleans.
bool_t :: c.int

// Data type for holding Unicode codepoints. Also
// used to hold glyph IDs.
codepoint_t :: u32

// Data type for holding color values. Colors are eight bits per
// channel RGB plus alpha transparency.
color_t :: u32

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the extents for a font, for horizontal-direction
// text segments. Extents must be returned in an #hb_glyph_extents output
// parameter.
font_get_font_h_extents_func_t :: font_get_font_extents_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the extents for a font, for vertical-direction
// text segments. Extents must be returned in an #hb_glyph_extents output
// parameter.
font_get_font_v_extents_func_t :: font_get_font_extents_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advance for a specified glyph, in
// horizontal-direction text segments. Advances must be returned in
// an #hb_position_t output parameter.
font_get_glyph_h_advance_func_t :: font_get_glyph_advance_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advances for a sequence of glyphs, in
// horizontal-direction text segments.
font_get_glyph_h_advances_func_t :: font_get_glyph_advances_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the kerning-adjustment value for a glyph-pair in
// the specified font, for horizontal text segments.
font_get_glyph_h_kerning_func_t :: font_get_glyph_kerning_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for a glyph, for horizontal-direction text segments. Each
// coordinate must be returned in an #hb_position_t output parameter.
font_get_glyph_h_origin_func_t :: font_get_glyph_origin_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for requested glyph, for horizontal-direction text segments. Each
// coordinate must be returned in a the x/y #hb_position_t output parameters.
font_get_glyph_h_origins_func_t :: font_get_glyph_origins_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advance for a specified glyph, in
// vertical-direction text segments. Advances must be returned in
// an #hb_position_t output parameter.
font_get_glyph_v_advance_func_t :: font_get_glyph_advance_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advances for a sequence of glyphs, in
// vertical-direction text segments.
font_get_glyph_v_advances_func_t :: font_get_glyph_advances_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the kerning-adjustment value for a glyph-pair in
// the specified font, for vertical text segments.
font_get_glyph_v_kerning_func_t :: font_get_glyph_kerning_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for a glyph, for vertical-direction text segments. Each coordinate
// must be returned in an #hb_position_t output parameter.
font_get_glyph_v_origin_func_t :: font_get_glyph_origin_func_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for requested glyph, for vertical-direction text segments. Each
// coordinate must be returned in a the x/y #hb_position_t output parameters.
font_get_glyph_v_origins_func_t :: font_get_glyph_origins_func_t

// Data type for bitmasks.
mask_t :: u32

// An integral type representing an OpenType 'name' table name identifier.
// There are predefined name IDs, as well as name IDs return from other
// API.  These can be used to fetch name strings from a font face.
ot_name_id_t :: c.uint

// Data type for holding a single coordinate value.
// Contour points and other multi-dimensional data are
// stored as tuples of #hb_position_t's.
position_t :: i32

// Data type for tag identifiers. Tags are four
// byte integers, each byte representing a character.
//
// Tags are used to identify tables, design-variation axes,
// scripts, languages, font features, and baselines with
// human-readable names.
tag_t :: u32

// The selectors defined for specifying AAT feature settings.
aat_layout_feature_selector_t :: enum c.int {
	// Initial, unset feature selector
	INVALID                         = 65535,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALL_TYPOGRAPHIC
	ALL_TYPE_FEATURES_ON            = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALL_TYPOGRAPHIC
	ALL_TYPE_FEATURES_OFF           = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	REQUIRED_LIGATURES_ON           = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	REQUIRED_LIGATURES_OFF          = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	COMMON_LIGATURES_ON             = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	COMMON_LIGATURES_OFF            = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	RARE_LIGATURES_ON               = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	RARE_LIGATURES_OFF              = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	LOGOS_ON                        = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	LOGOS_OFF                       = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	REBUS_PICTURES_ON               = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	REBUS_PICTURES_OFF              = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	DIPHTHONG_LIGATURES_ON          = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	DIPHTHONG_LIGATURES_OFF         = 11,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	SQUARED_LIGATURES_ON            = 12,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	SQUARED_LIGATURES_OFF           = 13,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	ABBREV_SQUARED_LIGATURES_ON     = 14,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	ABBREV_SQUARED_LIGATURES_OFF    = 15,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	SYMBOL_LIGATURES_ON             = 16,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	SYMBOL_LIGATURES_OFF            = 17,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	CONTEXTUAL_LIGATURES_ON         = 18,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	CONTEXTUAL_LIGATURES_OFF        = 19,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	HISTORICAL_LIGATURES_ON         = 20,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	HISTORICAL_LIGATURES_OFF        = 21,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	UNCONNECTED                     = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	PARTIALLY_CONNECTED             = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LIGATURES
	CURSIVE                         = 2,
	// Deprecated
	UPPER_AND_LOWER_CASE            = 0,
	// Deprecated
	ALL_CAPS                        = 1,
	// Deprecated
	ALL_LOWER_CASE                  = 2,
	// Deprecated
	SMALL_CAPS                      = 3,
	// Deprecated
	INITIAL_CAPS                    = 4,
	// Deprecated
	INITIAL_CAPS_AND_SMALL_CAPS     = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_SUBSTITUTION
	SUBSTITUTE_VERTICAL_FORMS_ON    = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_SUBSTITUTION
	SUBSTITUTE_VERTICAL_FORMS_OFF   = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LINGUISTIC_REARRANGEMENT
	LINGUISTIC_REARRANGEMENT_ON     = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LINGUISTIC_REARRANGEMENT
	LINGUISTIC_REARRANGEMENT_OFF    = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_SPACING
	MONOSPACED_NUMBERS              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_SPACING
	PROPORTIONAL_NUMBERS            = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_SPACING
	THIRD_WIDTH_NUMBERS             = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_SPACING
	QUARTER_WIDTH_NUMBERS           = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	WORD_INITIAL_SWASHES_ON         = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	WORD_INITIAL_SWASHES_OFF        = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	WORD_FINAL_SWASHES_ON           = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	WORD_FINAL_SWASHES_OFF          = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	LINE_INITIAL_SWASHES_ON         = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	LINE_INITIAL_SWASHES_OFF        = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	LINE_FINAL_SWASHES_ON           = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	LINE_FINAL_SWASHES_OFF          = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	NON_FINAL_SWASHES_ON            = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_SMART_SWASH_TYPE
	NON_FINAL_SWASHES_OFF           = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DIACRITICS_TYPE
	SHOW_DIACRITICS                 = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DIACRITICS_TYPE
	HIDE_DIACRITICS                 = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DIACRITICS_TYPE
	DECOMPOSE_DIACRITICS            = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_POSITION
	NORMAL_POSITION                 = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_POSITION
	SUPERIORS                       = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_POSITION
	INFERIORS                       = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_POSITION
	ORDINALS                        = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_VERTICAL_POSITION
	SCIENTIFIC_INFERIORS            = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_FRACTIONS
	NO_FRACTIONS                    = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_FRACTIONS
	VERTICAL_FRACTIONS              = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_FRACTIONS
	DIAGONAL_FRACTIONS              = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_OVERLAPPING_CHARACTERS_TYPE
	PREVENT_OVERLAP_ON              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_OVERLAPPING_CHARACTERS_TYPE
	PREVENT_OVERLAP_OFF             = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	HYPHENS_TO_EM_DASH_ON           = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	HYPHENS_TO_EM_DASH_OFF          = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	HYPHEN_TO_EN_DASH_ON            = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	HYPHEN_TO_EN_DASH_OFF           = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	SLASHED_ZERO_ON                 = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	SLASHED_ZERO_OFF                = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	FORM_INTERROBANG_ON             = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	FORM_INTERROBANG_OFF            = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	SMART_QUOTES_ON                 = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	SMART_QUOTES_OFF                = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	PERIODS_TO_ELLIPSIS_ON          = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TYPOGRAPHIC_EXTRAS
	PERIODS_TO_ELLIPSIS_OFF         = 11,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	HYPHEN_TO_MINUS_ON              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	HYPHEN_TO_MINUS_OFF             = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	ASTERISK_TO_MULTIPLY_ON         = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	ASTERISK_TO_MULTIPLY_OFF        = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	SLASH_TO_DIVIDE_ON              = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	SLASH_TO_DIVIDE_OFF             = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	INEQUALITY_LIGATURES_ON         = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	INEQUALITY_LIGATURES_OFF        = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	EXPONENTS_ON                    = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	EXPONENTS_OFF                   = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	MATHEMATICAL_GREEK_ON           = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_MATHEMATICAL_EXTRAS
	MATHEMATICAL_GREEK_OFF          = 11,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	NO_ORNAMENTS                    = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	DINGBATS                        = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	PI_CHARACTERS                   = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	FLEURONS                        = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	DECORATIVE_BORDERS              = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	INTERNATIONAL_SYMBOLS           = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ORNAMENT_SETS_TYPE
	MATH_SYMBOLS                    = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_ALTERNATIVES
	NO_ALTERNATES                   = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DESIGN_COMPLEXITY_TYPE
	DESIGN_LEVEL1                   = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DESIGN_COMPLEXITY_TYPE
	DESIGN_LEVEL2                   = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DESIGN_COMPLEXITY_TYPE
	DESIGN_LEVEL3                   = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DESIGN_COMPLEXITY_TYPE
	DESIGN_LEVEL4                   = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_DESIGN_COMPLEXITY_TYPE
	DESIGN_LEVEL5                   = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	NO_STYLE_OPTIONS                = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	DISPLAY_TEXT                    = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	ENGRAVED_TEXT                   = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	ILLUMINATED_CAPS                = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	TITLING_CAPS                    = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLE_OPTIONS
	TALL_CAPS                       = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_CHARACTERS          = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	SIMPLIFIED_CHARACTERS           = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	JIS1978_CHARACTERS              = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	JIS1983_CHARACTERS              = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	JIS1990_CHARACTERS              = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_ALT_ONE             = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_ALT_TWO             = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_ALT_THREE           = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_ALT_FOUR            = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_ALT_FIVE            = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	EXPERT_CHARACTERS               = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	JIS2004_CHARACTERS              = 11,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	HOJO_CHARACTERS                 = 12,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	NLCCHARACTERS                   = 13,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CHARACTER_SHAPE
	TRADITIONAL_NAMES_CHARACTERS    = 14,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_CASE
	LOWER_CASE_NUMBERS              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_NUMBER_CASE
	UPPER_CASE_NUMBERS              = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	PROPORTIONAL_TEXT               = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	MONOSPACED_TEXT                 = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	HALF_WIDTH_TEXT                 = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	THIRD_WIDTH_TEXT                = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	QUARTER_WIDTH_TEXT              = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	ALT_PROPORTIONAL_TEXT           = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TEXT_SPACING
	ALT_HALF_WIDTH_TEXT             = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	NO_TRANSLITERATION              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	HANJA_TO_HANGUL                 = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	HIRAGANA_TO_KATAKANA            = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	KATAKANA_TO_HIRAGANA            = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	KANA_TO_ROMANIZATION            = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	ROMANIZATION_TO_HIRAGANA        = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	ROMANIZATION_TO_KATAKANA        = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	HANJA_TO_HANGUL_ALT_ONE         = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	HANJA_TO_HANGUL_ALT_TWO         = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_TRANSLITERATION
	HANJA_TO_HANGUL_ALT_THREE       = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	NO_ANNOTATION                   = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	BOX_ANNOTATION                  = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	ROUNDED_BOX_ANNOTATION          = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	CIRCLE_ANNOTATION               = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	INVERTED_CIRCLE_ANNOTATION      = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	PARENTHESIS_ANNOTATION          = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	PERIOD_ANNOTATION               = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	ROMAN_NUMERAL_ANNOTATION        = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	DIAMOND_ANNOTATION              = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	INVERTED_BOX_ANNOTATION         = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ANNOTATION_TYPE
	INVERTED_ROUNDED_BOX_ANNOTATION = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_KANA_SPACING_TYPE
	FULL_WIDTH_KANA                 = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_KANA_SPACING_TYPE
	PROPORTIONAL_KANA               = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_SPACING_TYPE
	FULL_WIDTH_IDEOGRAPHS           = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_SPACING_TYPE
	PROPORTIONAL_IDEOGRAPHS         = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_SPACING_TYPE
	HALF_WIDTH_IDEOGRAPHS           = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	CANONICAL_COMPOSITION_ON        = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	CANONICAL_COMPOSITION_OFF       = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	COMPATIBILITY_COMPOSITION_ON    = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	COMPATIBILITY_COMPOSITION_OFF   = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	TRANSCODING_COMPOSITION_ON      = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UNICODE_DECOMPOSITION_TYPE
	TRANSCODING_COMPOSITION_OFF     = 5,
	// Deprecated; use #HB_AAT_LAYOUT_FEATURE_SELECTOR_RUBY_KANA_OFF instead
	NO_RUBY_KANA                    = 0,
	// Deprecated; use #HB_AAT_LAYOUT_FEATURE_SELECTOR_RUBY_KANA_ON instead
	RUBY_KANA                       = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_RUBY_KANA
	RUBY_KANA_ON                    = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_RUBY_KANA
	RUBY_KANA_OFF                   = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	NO_CJK_SYMBOL_ALTERNATIVES      = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	CJK_SYMBOL_ALT_ONE              = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	CJK_SYMBOL_ALT_TWO              = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	CJK_SYMBOL_ALT_THREE            = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	CJK_SYMBOL_ALT_FOUR             = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_SYMBOL_ALTERNATIVES_TYPE
	CJK_SYMBOL_ALT_FIVE             = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	NO_IDEOGRAPHIC_ALTERNATIVES     = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	IDEOGRAPHIC_ALT_ONE             = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	IDEOGRAPHIC_ALT_TWO             = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	IDEOGRAPHIC_ALT_THREE           = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	IDEOGRAPHIC_ALT_FOUR            = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_IDEOGRAPHIC_ALTERNATIVES_TYPE
	IDEOGRAPHIC_ALT_FIVE            = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_VERTICAL_ROMAN_PLACEMENT_TYPE
	CJK_VERTICAL_ROMAN_CENTERED     = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_VERTICAL_ROMAN_PLACEMENT_TYPE
	CJK_VERTICAL_ROMAN_HBASELINE    = 1,
	// Deprecated; use #HB_AAT_LAYOUT_FEATURE_SELECTOR_CJK_ITALIC_ROMAN_OFF instead
	NO_CJK_ITALIC_ROMAN             = 0,
	// Deprecated; use #HB_AAT_LAYOUT_FEATURE_SELECTOR_CJK_ITALIC_ROMAN_ON instead
	CJK_ITALIC_ROMAN                = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ITALIC_CJK_ROMAN
	CJK_ITALIC_ROMAN_ON             = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ITALIC_CJK_ROMAN
	CJK_ITALIC_ROMAN_OFF            = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CASE_SENSITIVE_LAYOUT
	CASE_SENSITIVE_LAYOUT_ON        = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CASE_SENSITIVE_LAYOUT
	CASE_SENSITIVE_LAYOUT_OFF       = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CASE_SENSITIVE_LAYOUT
	CASE_SENSITIVE_SPACING_ON       = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CASE_SENSITIVE_LAYOUT
	CASE_SENSITIVE_SPACING_OFF      = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALTERNATE_KANA
	ALTERNATE_HORIZ_KANA_ON         = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALTERNATE_KANA
	ALTERNATE_HORIZ_KANA_OFF        = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALTERNATE_KANA
	ALTERNATE_VERT_KANA_ON          = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_ALTERNATE_KANA
	ALTERNATE_VERT_KANA_OFF         = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	NO_STYLISTIC_ALTERNATES         = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_ONE_ON            = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_ONE_OFF           = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWO_ON            = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWO_OFF           = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_THREE_ON          = 6,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_THREE_OFF         = 7,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FOUR_ON           = 8,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FOUR_OFF          = 9,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FIVE_ON           = 10,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FIVE_OFF          = 11,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SIX_ON            = 12,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SIX_OFF           = 13,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SEVEN_ON          = 14,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SEVEN_OFF         = 15,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_EIGHT_ON          = 16,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_EIGHT_OFF         = 17,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_NINE_ON           = 18,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_NINE_OFF          = 19,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TEN_ON            = 20,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TEN_OFF           = 21,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_ELEVEN_ON         = 22,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_ELEVEN_OFF        = 23,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWELVE_ON         = 24,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWELVE_OFF        = 25,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_THIRTEEN_ON       = 26,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_THIRTEEN_OFF      = 27,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FOURTEEN_ON       = 28,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FOURTEEN_OFF      = 29,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FIFTEEN_ON        = 30,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_FIFTEEN_OFF       = 31,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SIXTEEN_ON        = 32,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SIXTEEN_OFF       = 33,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SEVENTEEN_ON      = 34,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_SEVENTEEN_OFF     = 35,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_EIGHTEEN_ON       = 36,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_EIGHTEEN_OFF      = 37,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_NINETEEN_ON       = 38,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_NINETEEN_OFF      = 39,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWENTY_ON         = 40,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_STYLISTIC_ALTERNATIVES
	STYLISTIC_ALT_TWENTY_OFF        = 41,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	CONTEXTUAL_ALTERNATES_ON        = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	CONTEXTUAL_ALTERNATES_OFF       = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	SWASH_ALTERNATES_ON             = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	SWASH_ALTERNATES_OFF            = 3,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	CONTEXTUAL_SWASH_ALTERNATES_ON  = 4,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CONTEXTUAL_ALTERNATIVES
	CONTEXTUAL_SWASH_ALTERNATES_OFF = 5,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LOWER_CASE
	DEFAULT_LOWER_CASE              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LOWER_CASE
	LOWER_CASE_SMALL_CAPS           = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_LOWER_CASE
	LOWER_CASE_PETITE_CAPS          = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UPPER_CASE
	DEFAULT_UPPER_CASE              = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UPPER_CASE
	UPPER_CASE_SMALL_CAPS           = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_UPPER_CASE
	UPPER_CASE_PETITE_CAPS          = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_ROMAN_SPACING_TYPE
	HALF_WIDTH_CJK_ROMAN            = 0,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_ROMAN_SPACING_TYPE
	PROPORTIONAL_CJK_ROMAN          = 1,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_ROMAN_SPACING_TYPE
	DEFAULT_CJK_ROMAN               = 2,
	// for #HB_AAT_LAYOUT_FEATURE_TYPE_CJK_ROMAN_SPACING_TYPE
	FULL_WIDTH_CJK_ROMAN            = 3,
}

// The possible feature types defined for AAT shaping, from Apple [Font Feature Registry](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html).
aat_layout_feature_type_t :: enum c.int {
	// Initial, unset feature type
	INVALID                           = 65535,
	// [All Typographic Features](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type0)
	ALL_TYPOGRAPHIC                   = 0,
	// [Ligatures](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type1)
	LIGATURES                         = 1,
	// [Cursive Connection](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type2)
	CURSIVE_CONNECTION                = 2,
	// [Letter Case](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type3)
	LETTER_CASE                       = 3,
	// [Vertical Substitution](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type4)
	VERTICAL_SUBSTITUTION             = 4,
	// [Linguistic Rearrangement](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type5)
	LINGUISTIC_REARRANGEMENT          = 5,
	// [Number Spacing](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type6)
	NUMBER_SPACING                    = 6,
	// [Smart Swash](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type8)
	SMART_SWASH_TYPE                  = 8,
	// [Diacritics](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type9)
	DIACRITICS_TYPE                   = 9,
	// [Vertical Position](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type10)
	VERTICAL_POSITION                 = 10,
	// [Fractions](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type11)
	FRACTIONS                         = 11,
	// [Overlapping Characters](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type13)
	OVERLAPPING_CHARACTERS_TYPE       = 13,
	// [Typographic Extras](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type14)
	TYPOGRAPHIC_EXTRAS                = 14,
	// [Mathematical Extras](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type15)
	MATHEMATICAL_EXTRAS               = 15,
	// [Ornament Sets](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type16)
	ORNAMENT_SETS_TYPE                = 16,
	// [Character Alternatives](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type17)
	CHARACTER_ALTERNATIVES            = 17,
	// [Design Complexity](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type18)
	DESIGN_COMPLEXITY_TYPE            = 18,
	// [Style Options](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type19)
	STYLE_OPTIONS                     = 19,
	// [Character Shape](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type20)
	CHARACTER_SHAPE                   = 20,
	// [Number Case](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type21)
	NUMBER_CASE                       = 21,
	// [Text Spacing](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type22)
	TEXT_SPACING                      = 22,
	// [Transliteration](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type23)
	TRANSLITERATION                   = 23,
	// [Annotation](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type24)
	ANNOTATION_TYPE                   = 24,
	// [Kana Spacing](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type25)
	KANA_SPACING_TYPE                 = 25,
	// [Ideographic Spacing](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type26)
	IDEOGRAPHIC_SPACING_TYPE          = 26,
	// [Unicode Decomposition](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type27)
	UNICODE_DECOMPOSITION_TYPE        = 27,
	// [Ruby Kana](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type28)
	RUBY_KANA                         = 28,
	// [CJK Symbol Alternatives](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type29)
	CJK_SYMBOL_ALTERNATIVES_TYPE      = 29,
	// [Ideographic Alternatives](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type30)
	IDEOGRAPHIC_ALTERNATIVES_TYPE     = 30,
	// [CJK Vertical Roman Placement](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type31)
	CJK_VERTICAL_ROMAN_PLACEMENT_TYPE = 31,
	// [Italic CJK Roman](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type32)
	ITALIC_CJK_ROMAN                  = 32,
	// [Case Sensitive Layout](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type33)
	CASE_SENSITIVE_LAYOUT             = 33,
	// [Alternate Kana](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type34)
	ALTERNATE_KANA                    = 34,
	// [Stylistic Alternatives](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type35)
	STYLISTIC_ALTERNATIVES            = 35,
	// [Contextual Alternatives](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type36)
	CONTEXTUAL_ALTERNATIVES           = 36,
	// [Lower Case](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type37)
	LOWER_CASE                        = 37,
	// [Upper Case](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type38)
	UPPER_CASE                        = 38,
	// [Language Tag](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type39)
	LANGUAGE_TAG_TYPE                 = 39,
	// [CJK Roman Spacing](https://developer.apple.com/fonts/TrueType-Reference-Manual/RM09/AppendixF.html#Type103)
	CJK_ROMAN_SPACING_TYPE            = 103,
}

// Data type for holding HarfBuzz's clustering behavior options. The cluster level
// dictates one aspect of how HarfBuzz will treat non-base characters
// during shaping.
//
// In @HB_BUFFER_CLUSTER_LEVEL_MONOTONE_GRAPHEMES, non-base
// characters are merged into the cluster of the base character that precedes them.
// There is also cluster merging every time the clusters will otherwise become non-monotone.
//
// In @HB_BUFFER_CLUSTER_LEVEL_MONOTONE_CHARACTERS, non-base characters are initially
// assigned their own cluster values, which are not merged into preceding base
// clusters. This allows HarfBuzz to perform additional operations like reorder
// sequences of adjacent marks. The output is still monotone, but the cluster
// values are more granular.
//
// In @HB_BUFFER_CLUSTER_LEVEL_CHARACTERS, non-base characters are assigned their
// own cluster values, which are not merged into preceding base clusters. Moreover,
// the cluster values are not merged into monotone order. This is the most granular
// cluster level, and it is useful for clients that need to know the exact cluster
// values of each character, but is harder to use for clients, since clusters
// might appear in any order.
//
// In @HB_BUFFER_CLUSTER_LEVEL_GRAPHEMES, non-base characters are merged into the
// cluster of the base character that precedes them. This is similar to the Unicode
// Grapheme Cluster algorithm, but it is not exactly the same. The output is
// not forced to be monotone. This is useful for clients that want to use HarfBuzz
// as a cheap implementation of the Unicode Grapheme Cluster algorithm.
//
// @HB_BUFFER_CLUSTER_LEVEL_MONOTONE_GRAPHEMES is the default, because it maintains
// backward compatibility with older versions of HarfBuzz. New client programs that
// do not need to maintain such backward compatibility are recommended to use
// @HB_BUFFER_CLUSTER_LEVEL_MONOTONE_CHARACTERS instead of the default.
buffer_cluster_level_t :: enum c.int {
	// Return cluster values grouped by graphemes into
	//   monotone order.
	MONOTONE_GRAPHEMES  = 0,
	// Return cluster values grouped into monotone order.
	MONOTONE_CHARACTERS = 1,
	// Don't group cluster values.
	CHARACTERS          = 2,
	// Only group clusters, but don't enforce monotone order.
	GRAPHEMES           = 3,
	// Default cluster level,
	//   equal to @HB_BUFFER_CLUSTER_LEVEL_MONOTONE_GRAPHEMES.
	DEFAULT             = 0,
}

// The type of #hb_buffer_t contents.
buffer_content_type_t :: enum c.int {
	// Initial value for new buffer.
	INVALID = 0,
	// The buffer contains input characters (before shaping).
	UNICODE = 1,
	// The buffer contains output glyphs (after shaping).
	GLYPHS  = 2,
}

// The buffer serialization and de-serialization format used in
// hb_buffer_serialize_glyphs() and hb_buffer_deserialize_glyphs().
buffer_serialize_format_t :: enum c.int {
	// a human-readable, plain text format.
	TEXT    = 1413830740,
	// a machine-readable JSON format.
	JSON    = 1246973774,
	// invalid format.
	INVALID = 0,
}

// The direction of a text segment or buffer.
//
// A segment can also be tested for horizontal or vertical
// orientation (irrespective of specific direction) with
// HB_DIRECTION_IS_HORIZONTAL() or HB_DIRECTION_IS_VERTICAL().
direction_t :: enum c.int {
	// Initial, unset direction.
	INVALID = 0,
	// Text is set horizontally from left to right.
	LTR     = 4,
	// Text is set horizontally from right to left.
	RTL     = 5,
	// Text is set vertically from top to bottom.
	TTB     = 6,
	// Text is set vertically from bottom to top.
	BTT     = 7,
}

// End-cap shape for hb_draw_line().
draw_line_cap_t :: enum c.int {
	// No cap; the line ends exactly at
	//   its endpoint.
	BUTT   = 0,
	// Square cap; the line is extended
	//   past its endpoint by half the local stroke width.  Useful
	//   for composing closed shapes from line segments (e.g. a
	//   rectangle made from four lines).
	SQUARE = 1,
}

// Data type holding the memory modes available to
// client programs.
//
// Regarding these various memory-modes:
//
// - In no case shall the HarfBuzz client modify memory
//   that is passed to HarfBuzz in a blob.  If there is
//   any such possibility, @HB_MEMORY_MODE_DUPLICATE should be used
//   such that HarfBuzz makes a copy immediately,
//
// - Use @HB_MEMORY_MODE_READONLY otherwise, unless you really really
//   really know what you are doing,
//
// - @HB_MEMORY_MODE_WRITABLE is appropriate if you really made a
//   copy of data solely for the purpose of passing to
//   HarfBuzz and doing that just once (no reuse!),
//
// - If the font is mmap()ed, it's okay to use
//   @HB_MEMORY_MODE_READONLY_MAY_MAKE_WRITABLE, however, using that mode
//   correctly is very tricky.  Use @HB_MEMORY_MODE_READONLY instead.
memory_mode_t :: enum c.int {
	// HarfBuzz immediately makes a copy of the data.
	DUPLICATE                  = 0,
	// HarfBuzz client will never modify the data,
	//     and HarfBuzz will never modify the data.
	READONLY                   = 1,
	// HarfBuzz client made a copy of the data solely
	//     for HarfBuzz, so HarfBuzz may modify the data.
	WRITABLE                   = 2,
	// See above
	READONLY_MAY_MAKE_WRITABLE = 3,
}

// Bit fields that can be fetched with hb_ot_fetch_bits().
ot_bits_tag_t :: enum c.int {
	// `fsType` of the `OS/2` table.
	FS_TYPE           = 1718842480,
	// `fsSelection` of the `OS/2` table.
	FS_SELECTION      = 1718842220,
	// `macStyle` of the `head` table.
	MAC_STYLE         = 1835234164,
	// `isFixedPitch` of the `post` table.
	IS_FIXED_PITCH    = 1719169140,
	// `ulUnicodeRange1` of the `OS/2` table.
	UNICODE_RANGE_1   = 1970433585,
	// `ulUnicodeRange2` of the `OS/2` table.
	UNICODE_RANGE_2   = 1970433586,
	// `ulUnicodeRange3` of the `OS/2` table.
	UNICODE_RANGE_3   = 1970433587,
	// `ulUnicodeRange4` of the `OS/2` table.
	UNICODE_RANGE_4   = 1970433588,
	// `ulCodePageRange1` of the `OS/2` table.
	CODE_PAGE_RANGE_1 = 1668313649,
	// `ulCodePageRange2` of the `OS/2` table.
	CODE_PAGE_RANGE_2 = 1668313650,
}

// Baseline tags from [Baseline Tags](https://docs.microsoft.com/en-us/typography/opentype/spec/baselinetags) registry.
ot_layout_baseline_tag_t :: enum c.int {
	// The baseline used by alphabetic scripts such as Latin, Cyrillic and Greek.
	// In vertical writing mode, the alphabetic baseline for characters rotated 90 degrees clockwise.
	// (This would not apply to alphabetic characters that remain upright in vertical writing mode, since these
	// characters are not rotated.)
	ROMAN                     = 1919905134,
	// The hanging baseline. In horizontal direction, this is the horizontal
	// line from which syllables seem, to hang in Tibetan and other similar scripts. In vertical writing mode,
	// for Tibetan (or some other similar script) characters rotated 90 degrees clockwise.
	HANGING                   = 1751215719,
	// Ideographic character face bottom or left edge,
	// if the direction is horizontal or vertical, respectively.
	IDEO_FACE_BOTTOM_OR_LEFT  = 1768121954,
	// Ideographic character face top or right edge,
	// if the direction is horizontal or vertical, respectively.
	IDEO_FACE_TOP_OR_RIGHT    = 1768121972,
	// The center of the ideographic character face. Since: 4.0.0
	IDEO_FACE_CENTRAL         = 1231251043,
	// Ideographic em-box bottom or left edge,
	// if the direction is horizontal or vertical, respectively.
	IDEO_EMBOX_BOTTOM_OR_LEFT = 1768187247,
	// Ideographic em-box top or right edge baseline,
	IDEO_EMBOX_TOP_OR_RIGHT   = 1768191088,
	// The center of the ideographic em-box. Since: 4.0.0
	// if the direction is horizontal or vertical, respectively.
	IDEO_EMBOX_CENTRAL        = 1231315813,
	// The baseline about which mathematical characters are centered.
	// In vertical writing mode when mathematical characters rotated 90 degrees clockwise, are centered.
	MATH                      = 1835103336,
}

// The GDEF classes defined for glyphs.
ot_layout_glyph_class_t :: enum c.int {
	// Glyphs not matching the other classifications
	UNCLASSIFIED = 0,
	// Spacing, single characters, capable of accepting marks
	BASE_GLYPH   = 1,
	// Glyphs that represent ligation of multiple characters
	LIGATURE     = 2,
	// Non-spacing, combining glyphs that represent marks
	MARK         = 3,
	// Spacing glyphs that represent part of a single character
	COMPONENT    = 4,
}

// The 'MATH' table constants, refer to
// [OpenType documentation](https://docs.microsoft.com/en-us/typography/opentype/spec/math#mathconstants-table)
// For more explanations.
ot_math_constant_t :: enum c.int {
	// scriptPercentScaleDown
	SCRIPT_PERCENT_SCALE_DOWN                     = 0,
	// scriptScriptPercentScaleDown
	SCRIPT_SCRIPT_PERCENT_SCALE_DOWN              = 1,
	// delimitedSubFormulaMinHeight
	DELIMITED_SUB_FORMULA_MIN_HEIGHT              = 2,
	// displayOperatorMinHeight
	DISPLAY_OPERATOR_MIN_HEIGHT                   = 3,
	// mathLeading
	MATH_LEADING                                  = 4,
	// axisHeight
	AXIS_HEIGHT                                   = 5,
	// accentBaseHeight
	ACCENT_BASE_HEIGHT                            = 6,
	// flattenedAccentBaseHeight
	FLATTENED_ACCENT_BASE_HEIGHT                  = 7,
	// subscriptShiftDown
	SUBSCRIPT_SHIFT_DOWN                          = 8,
	// subscriptTopMax
	SUBSCRIPT_TOP_MAX                             = 9,
	// subscriptBaselineDropMin
	SUBSCRIPT_BASELINE_DROP_MIN                   = 10,
	// superscriptShiftUp
	SUPERSCRIPT_SHIFT_UP                          = 11,
	// superscriptShiftUpCramped
	SUPERSCRIPT_SHIFT_UP_CRAMPED                  = 12,
	// superscriptBottomMin
	SUPERSCRIPT_BOTTOM_MIN                        = 13,
	// superscriptBaselineDropMax
	SUPERSCRIPT_BASELINE_DROP_MAX                 = 14,
	// subSuperscriptGapMin
	SUB_SUPERSCRIPT_GAP_MIN                       = 15,
	// superscriptBottomMaxWithSubscript
	SUPERSCRIPT_BOTTOM_MAX_WITH_SUBSCRIPT         = 16,
	// spaceAfterScript
	SPACE_AFTER_SCRIPT                            = 17,
	// upperLimitGapMin
	UPPER_LIMIT_GAP_MIN                           = 18,
	// upperLimitBaselineRiseMin
	UPPER_LIMIT_BASELINE_RISE_MIN                 = 19,
	// lowerLimitGapMin
	LOWER_LIMIT_GAP_MIN                           = 20,
	// lowerLimitBaselineDropMin
	LOWER_LIMIT_BASELINE_DROP_MIN                 = 21,
	// stackTopShiftUp
	STACK_TOP_SHIFT_UP                            = 22,
	// stackTopDisplayStyleShiftUp
	STACK_TOP_DISPLAY_STYLE_SHIFT_UP              = 23,
	// stackBottomShiftDown
	STACK_BOTTOM_SHIFT_DOWN                       = 24,
	// stackBottomDisplayStyleShiftDown
	STACK_BOTTOM_DISPLAY_STYLE_SHIFT_DOWN         = 25,
	// stackGapMin
	STACK_GAP_MIN                                 = 26,
	// stackDisplayStyleGapMin
	STACK_DISPLAY_STYLE_GAP_MIN                   = 27,
	// stretchStackTopShiftUp
	STRETCH_STACK_TOP_SHIFT_UP                    = 28,
	// stretchStackBottomShiftDown
	STRETCH_STACK_BOTTOM_SHIFT_DOWN               = 29,
	// stretchStackGapAboveMin
	STRETCH_STACK_GAP_ABOVE_MIN                   = 30,
	// stretchStackGapBelowMin
	STRETCH_STACK_GAP_BELOW_MIN                   = 31,
	// fractionNumeratorShiftUp
	FRACTION_NUMERATOR_SHIFT_UP                   = 32,
	// fractionNumeratorDisplayStyleShiftUp
	FRACTION_NUMERATOR_DISPLAY_STYLE_SHIFT_UP     = 33,
	// fractionDenominatorShiftDown
	FRACTION_DENOMINATOR_SHIFT_DOWN               = 34,
	// fractionDenominatorDisplayStyleShiftDown
	FRACTION_DENOMINATOR_DISPLAY_STYLE_SHIFT_DOWN = 35,
	// fractionNumeratorGapMin
	FRACTION_NUMERATOR_GAP_MIN                    = 36,
	// fractionNumDisplayStyleGapMin
	FRACTION_NUM_DISPLAY_STYLE_GAP_MIN            = 37,
	// fractionRuleThickness
	FRACTION_RULE_THICKNESS                       = 38,
	// fractionDenominatorGapMin
	FRACTION_DENOMINATOR_GAP_MIN                  = 39,
	// fractionDenomDisplayStyleGapMin
	FRACTION_DENOM_DISPLAY_STYLE_GAP_MIN          = 40,
	// skewedFractionHorizontalGap
	SKEWED_FRACTION_HORIZONTAL_GAP                = 41,
	// skewedFractionVerticalGap
	SKEWED_FRACTION_VERTICAL_GAP                  = 42,
	// overbarVerticalGap
	OVERBAR_VERTICAL_GAP                          = 43,
	// overbarRuleThickness
	OVERBAR_RULE_THICKNESS                        = 44,
	// overbarExtraAscender
	OVERBAR_EXTRA_ASCENDER                        = 45,
	// underbarVerticalGap
	UNDERBAR_VERTICAL_GAP                         = 46,
	// underbarRuleThickness
	UNDERBAR_RULE_THICKNESS                       = 47,
	// underbarExtraDescender
	UNDERBAR_EXTRA_DESCENDER                      = 48,
	// radicalVerticalGap
	RADICAL_VERTICAL_GAP                          = 49,
	// radicalDisplayStyleVerticalGap
	RADICAL_DISPLAY_STYLE_VERTICAL_GAP            = 50,
	// radicalRuleThickness
	RADICAL_RULE_THICKNESS                        = 51,
	// radicalExtraAscender
	RADICAL_EXTRA_ASCENDER                        = 52,
	// radicalKernBeforeDegree
	RADICAL_KERN_BEFORE_DEGREE                    = 53,
	// radicalKernAfterDegree
	RADICAL_KERN_AFTER_DEGREE                     = 54,
	// radicalDegreeBottomRaisePercent
	RADICAL_DEGREE_BOTTOM_RAISE_PERCENT           = 55,
}

// The math kerning-table types defined for the four corners
// of a glyph.
ot_math_kern_t :: enum c.int {
	// The top right corner of the glyph.
	TOP_RIGHT    = 0,
	// The top left corner of the glyph.
	TOP_LEFT     = 1,
	// The bottom right corner of the glyph.
	BOTTOM_RIGHT = 2,
	// The bottom left corner of the glyph.
	BOTTOM_LEFT  = 3,
}

// Known metadata tags from https://docs.microsoft.com/en-us/typography/opentype/spec/meta
ot_meta_tag_t :: enum c.int {
	// Design languages. Text, using only
	// Basic Latin (ASCII) characters. Indicates languages and/or scripts
	// for the user audiences that the font was primarily designed for.
	DESIGN_LANGUAGES    = 1684827751,
	// Supported languages. Text, using
	// only Basic Latin (ASCII) characters. Indicates languages and/or scripts
	// that the font is declared to be capable of supporting.
	SUPPORTED_LANGUAGES = 1936485991,
}

// Metric tags corresponding to [MVAR Value
// Tags](https://docs.microsoft.com/en-us/typography/opentype/spec/mvar#value-tags)
ot_metrics_tag_t :: enum c.int {
	// horizontal ascender.
	HORIZONTAL_ASCENDER         = 1751216995,
	// horizontal descender.
	HORIZONTAL_DESCENDER        = 1751413603,
	// horizontal line gap.
	HORIZONTAL_LINE_GAP         = 1751934832,
	// horizontal clipping ascent.
	HORIZONTAL_CLIPPING_ASCENT  = 1751346273,
	// horizontal clipping descent.
	HORIZONTAL_CLIPPING_DESCENT = 1751346276,
	// vertical ascender.
	VERTICAL_ASCENDER           = 1986098019,
	// vertical descender.
	VERTICAL_DESCENDER          = 1986294627,
	// vertical line gap.
	VERTICAL_LINE_GAP           = 1986815856,
	// horizontal caret rise.
	HORIZONTAL_CARET_RISE       = 1751347827,
	// horizontal caret run.
	HORIZONTAL_CARET_RUN        = 1751347822,
	// horizontal caret offset.
	HORIZONTAL_CARET_OFFSET     = 1751347046,
	// vertical caret rise.
	VERTICAL_CARET_RISE         = 1986228851,
	// vertical caret run.
	VERTICAL_CARET_RUN          = 1986228846,
	// vertical caret offset.
	VERTICAL_CARET_OFFSET       = 1986228070,
	// x height.
	X_HEIGHT                    = 2020108148,
	// cap height.
	CAP_HEIGHT                  = 1668311156,
	// subscript em x size.
	SUBSCRIPT_EM_X_SIZE         = 1935833203,
	// subscript em y size.
	SUBSCRIPT_EM_Y_SIZE         = 1935833459,
	// subscript em x offset.
	SUBSCRIPT_EM_X_OFFSET       = 1935833199,
	// subscript em y offset.
	SUBSCRIPT_EM_Y_OFFSET       = 1935833455,
	// superscript em x size.
	SUPERSCRIPT_EM_X_SIZE       = 1936750707,
	// superscript em y size.
	SUPERSCRIPT_EM_Y_SIZE       = 1936750963,
	// superscript em x offset.
	SUPERSCRIPT_EM_X_OFFSET     = 1936750703,
	// superscript em y offset.
	SUPERSCRIPT_EM_Y_OFFSET     = 1936750959,
	// strikeout size.
	STRIKEOUT_SIZE              = 1937011315,
	// strikeout offset.
	STRIKEOUT_OFFSET            = 1937011311,
	// underline size.
	UNDERLINE_SIZE              = 1970168947,
	// underline offset.
	UNDERLINE_OFFSET            = 1970168943,
}

// An enum type representing the pre-defined name IDs.
//
// For more information on these fields, see the
// [OpenType spec](https://docs.microsoft.com/en-us/typography/opentype/spec/name#name-ids).
ot_name_id_predefined_t :: enum c.int {
	// Copyright notice
	COPYRIGHT             = 0,
	// Font Family name
	FONT_FAMILY           = 1,
	// Font Subfamily name
	FONT_SUBFAMILY        = 2,
	// Unique font identifier
	UNIQUE_ID             = 3,
	// Full font name that reflects
	// all family and relevant subfamily descriptors
	FULL_NAME             = 4,
	// Version string
	VERSION_STRING        = 5,
	// PostScript name for the font
	POSTSCRIPT_NAME       = 6,
	// Trademark
	TRADEMARK             = 7,
	// Manufacturer Name
	MANUFACTURER          = 8,
	// Designer
	DESIGNER              = 9,
	// Description
	DESCRIPTION           = 10,
	// URL of font vendor
	VENDOR_URL            = 11,
	// URL of typeface designer
	DESIGNER_URL          = 12,
	// License Description
	LICENSE               = 13,
	// URL where additional licensing
	// information can be found
	LICENSE_URL           = 14,
	// Typographic Family name
	TYPOGRAPHIC_FAMILY    = 16,
	// Typographic Subfamily name
	TYPOGRAPHIC_SUBFAMILY = 17,
	// Compatible Full Name for MacOS
	MAC_FULL_NAME         = 18,
	// Sample text
	SAMPLE_TEXT           = 19,
	// PostScript CID findfont name
	CID_FINDFONT_NAME     = 20,
	// WWS Family Name
	WWS_FAMILY            = 21,
	// WWS Subfamily Name
	WWS_SUBFAMILY         = 22,
	// Light Background Palette
	LIGHT_BACKGROUND      = 23,
	// Dark Background Palette
	DARK_BACKGROUND       = 24,
	// Variations PostScript Name Prefix
	VARIATIONS_PS_PREFIX  = 25,
	// Value to represent a nonexistent name ID.
	INVALID               = 65535,
}

// Numbers that can be fetched with hb_ot_fetch_number().
ot_number_tag_t :: enum c.int {
	// `xMin` of the `head` table.
	X_MIN = 2020436334,
	// `yMin` of the `head` table.
	Y_MIN = 2037213550,
	// `xMax` of the `head` table.
	X_MAX = 2020434296,
	// `yMax` of the `head` table.
	Y_MAX = 2037211512,
}

// The values of this enumeration describe the compositing modes
// that can be used when combining temporary redirected drawing
// with the backdrop.
//
// See the OpenType spec [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details.
paint_composite_mode_t :: enum c.int {
	// clear destination layer (bounded)
	CLEAR          = 0,
	// replace destination layer (bounded)
	SRC            = 1,
	// ignore the source
	DEST           = 2,
	// draw source layer on top of destination layer
	// (bounded)
	SRC_OVER       = 3,
	// draw destination on top of source
	DEST_OVER      = 4,
	// draw source where there was destination content
	// (unbounded)
	SRC_IN         = 5,
	// leave destination only where there was
	// source content (unbounded)
	DEST_IN        = 6,
	// draw source where there was no destination
	// content (unbounded)
	SRC_OUT        = 7,
	// leave destination only where there was no
	// source content
	DEST_OUT       = 8,
	// draw source on top of destination content and
	// only there
	SRC_ATOP       = 9,
	// leave destination on top of source content
	// and only there (unbounded)
	DEST_ATOP      = 10,
	// source and destination are shown where there is only
	// one of them
	XOR            = 11,
	// source and destination layers are accumulated
	PLUS           = 12,
	// source and destination are complemented and
	// multiplied. This causes the result to be at least as light as the lighter
	// inputs.
	SCREEN         = 13,
	// multiplies or screens, depending on the
	// lightness of the destination color.
	OVERLAY        = 14,
	// replaces the destination with the source if it
	// is darker, otherwise keeps the source.
	DARKEN         = 15,
	// replaces the destination with the source if it
	// is lighter, otherwise keeps the source.
	LIGHTEN        = 16,
	// brightens the destination color to reflect
	// the source color.
	COLOR_DODGE    = 17,
	// darkens the destination color to reflect
	// the source color.
	COLOR_BURN     = 18,
	// Multiplies or screens, dependent on source
	// color.
	HARD_LIGHT     = 19,
	// Darkens or lightens, dependent on source
	// color.
	SOFT_LIGHT     = 20,
	// Takes the difference of the source and
	// destination color.
	DIFFERENCE     = 21,
	// Produces an effect similar to difference, but
	// with lower contrast.
	EXCLUSION      = 22,
	// source and destination layers are multiplied.
	// This causes the result to be at least as dark as the darker inputs.
	MULTIPLY       = 23,
	// Creates a color with the hue of the source
	// and the saturation and luminosity of the target.
	HSL_HUE        = 24,
	// Creates a color with the saturation
	// of the source and the hue and luminosity of the target. Painting with
	// this mode onto a gray area produces no change.
	HSL_SATURATION = 25,
	// Creates a color with the hue and saturation
	// of the source and the luminosity of the target. This preserves the gray
	// levels of the target and is useful for coloring monochrome images or
	// tinting color images.
	HSL_COLOR      = 26,
	// Creates a color with the luminosity of
	// the source and the hue and saturation of the target. This produces an
	// inverse effect to @HB_PAINT_COMPOSITE_MODE_HSL_COLOR.
	HSL_LUMINOSITY = 27,
}

// The values of this enumeration determine how color values
// outside the minimum and maximum defined offset on a #hb_color_line_t
// are determined.
//
// See the OpenType spec [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details.
paint_extend_t :: enum c.int {
	// Outside the defined interval,
	//   the color of the closest color stop is used.
	PAD     = 0,
	// The color line is repeated over
	//   repeated multiples of the defined interval
	REPEAT  = 1,
	// The color line is repeated over
	//      repeated intervals, as for the repeat mode.
	//      However, in each repeated interval, the ordering of
	//      color stops is the reverse of the adjacent interval.
	REFLECT = 2,
}

// Data type for scripts. Each #hb_script_t's value is an #hb_tag_t corresponding
// to the four-letter values defined by [ISO 15924](https://unicode.org/iso15924/).
//
// See also the Script (sc) property of the Unicode Character Database.
script_t :: enum c.int {
	// `Zyyy`
	COMMON                 = 1517910393,
	// `Zinh`
	INHERITED              = 1516858984,
	// `Zzzz`
	UNKNOWN                = 1517976186,
	// `Arab`
	ARABIC                 = 1098015074,
	// `Armn`
	ARMENIAN               = 1098018158,
	// `Beng`
	BENGALI                = 1113943655,
	// `Cyrl`
	CYRILLIC               = 1132032620,
	// `Deva`
	DEVANAGARI             = 1147500129,
	// `Geor`
	GEORGIAN               = 1197830002,
	// `Grek`
	GREEK                  = 1198679403,
	// `Gujr`
	GUJARATI               = 1198877298,
	// `Guru`
	GURMUKHI               = 1198879349,
	// `Hang`
	HANGUL                 = 1214344807,
	// `Hani`
	HAN                    = 1214344809,
	// `Hebr`
	HEBREW                 = 1214603890,
	// `Hira`
	HIRAGANA               = 1214870113,
	// `Knda`
	KANNADA                = 1265525857,
	// `Kana`
	KATAKANA               = 1264676449,
	// `Laoo`
	LAO                    = 1281453935,
	// `Latn`
	LATIN                  = 1281455214,
	// `Mlym`
	MALAYALAM              = 1298954605,
	// `Orya`
	ORIYA                  = 1332902241,
	// `Taml`
	TAMIL                  = 1415671148,
	// `Telu`
	TELUGU                 = 1415933045,
	// `Thai`
	THAI                   = 1416126825,
	// `Tibt`
	TIBETAN                = 1416192628,
	// `Bopo`
	BOPOMOFO               = 1114599535,
	// `Brai`
	BRAILLE                = 1114792297,
	// `Cans`
	CANADIAN_SYLLABICS     = 1130458739,
	// `Cher`
	CHEROKEE               = 1130915186,
	// `Ethi`
	ETHIOPIC               = 1165256809,
	// `Khmr`
	KHMER                  = 1265134962,
	// `Mong`
	MONGOLIAN              = 1299148391,
	// `Mymr`
	MYANMAR                = 1299803506,
	// `Ogam`
	OGHAM                  = 1332175213,
	// `Runr`
	RUNIC                  = 1383427698,
	// `Sinh`
	SINHALA                = 1399418472,
	// `Syrc`
	SYRIAC                 = 1400468067,
	// `Thaa`
	THAANA                 = 1416126817,
	// `Yiii`
	YI                     = 1500080489,
	// `Dsrt`
	DESERET                = 1148416628,
	// `Goth`
	GOTHIC                 = 1198486632,
	// `Ital`
	OLD_ITALIC             = 1232363884,
	// `Buhd`
	BUHID                  = 1114990692,
	// `Hano`
	HANUNOO                = 1214344815,
	// `Tglg`
	TAGALOG                = 1416064103,
	// `Tagb`
	TAGBANWA               = 1415669602,
	// `Cprt`
	CYPRIOT                = 1131442804,
	// `Limb`
	LIMBU                  = 1281977698,
	// `Linb`
	LINEAR_B               = 1281977954,
	// `Osma`
	OSMANYA                = 1332964705,
	// `Shaw`
	SHAVIAN                = 1399349623,
	// `Tale`
	TAI_LE                 = 1415670885,
	// `Ugar`
	UGARITIC               = 1432838514,
	// `Bugi`
	BUGINESE               = 1114990441,
	// `Copt`
	COPTIC                 = 1131376756,
	// `Glag`
	GLAGOLITIC             = 1198285159,
	// `Khar`
	KHAROSHTHI             = 1265131890,
	// `Talu`
	NEW_TAI_LUE            = 1415670901,
	// `Xpeo`
	OLD_PERSIAN            = 1483761007,
	// `Sylo`
	SYLOTI_NAGRI           = 1400466543,
	// `Tfng`
	TIFINAGH               = 1415999079,
	// `Bali`
	BALINESE               = 1113681001,
	// `Xsux`
	CUNEIFORM              = 1483961720,
	// `Nkoo`
	NKO                    = 1315663727,
	// `Phag`
	PHAGS_PA               = 1349017959,
	// `Phnx`
	PHOENICIAN             = 1349021304,
	// `Cari`
	CARIAN                 = 1130459753,
	// `Cham`
	CHAM                   = 1130914157,
	// `Kali`
	KAYAH_LI               = 1264675945,
	// `Lepc`
	LEPCHA                 = 1281716323,
	// `Lyci`
	LYCIAN                 = 1283023721,
	// `Lydi`
	LYDIAN                 = 1283023977,
	// `Olck`
	OL_CHIKI               = 1332503403,
	// `Rjng`
	REJANG                 = 1382706791,
	// `Saur`
	SAURASHTRA             = 1398895986,
	// `Sund`
	SUNDANESE              = 1400204900,
	// `Vaii`
	VAI                    = 1449224553,
	// `Avst`
	AVESTAN                = 1098281844,
	// `Bamu`
	BAMUM                  = 1113681269,
	// `Egyp`
	EGYPTIAN_HIEROGLYPHS   = 1164409200,
	// `Armi`
	IMPERIAL_ARAMAIC       = 1098018153,
	// `Phli`
	INSCRIPTIONAL_PAHLAVI  = 1349020777,
	// `Prti`
	INSCRIPTIONAL_PARTHIAN = 1349678185,
	// `Java`
	JAVANESE               = 1247901281,
	// `Kthi`
	KAITHI                 = 1265920105,
	// `Lisu`
	LISU                   = 1281979253,
	// `Mtei`
	MEETEI_MAYEK           = 1299473769,
	// `Sarb`
	OLD_SOUTH_ARABIAN      = 1398895202,
	// `Orkh`
	OLD_TURKIC             = 1332898664,
	// `Samr`
	SAMARITAN              = 1398893938,
	// `Lana`
	TAI_THAM               = 1281453665,
	// `Tavt`
	TAI_VIET               = 1415673460,
	// `Batk`
	BATAK                  = 1113683051,
	// `Brah`
	BRAHMI                 = 1114792296,
	// `Mand`
	MANDAIC                = 1298230884,
	// `Cakm`
	CHAKMA                 = 1130457965,
	// `Merc`
	MEROITIC_CURSIVE       = 1298494051,
	// `Mero`
	MEROITIC_HIEROGLYPHS   = 1298494063,
	// `Plrd`
	MIAO                   = 1349284452,
	// `Shrd`
	SHARADA                = 1399353956,
	// `Sora`
	SORA_SOMPENG           = 1399812705,
	// `Takr`
	TAKRI                  = 1415670642,
	// `Bass`, Since: 0.9.30
	BASSA_VAH              = 1113682803,
	// `Aghb`, Since: 0.9.30
	CAUCASIAN_ALBANIAN     = 1097295970,
	// `Dupl`, Since: 0.9.30
	DUPLOYAN               = 1148547180,
	// `Elba`, Since: 0.9.30
	ELBASAN                = 1164730977,
	// `Gran`, Since: 0.9.30
	GRANTHA                = 1198678382,
	// `Khoj`, Since: 0.9.30
	KHOJKI                 = 1265135466,
	// `Sind`, Since: 0.9.30
	KHUDAWADI              = 1399418468,
	// `Lina`, Since: 0.9.30
	LINEAR_A               = 1281977953,
	// `Mahj`, Since: 0.9.30
	MAHAJANI               = 1298229354,
	// `Mani`, Since: 0.9.30
	MANICHAEAN             = 1298230889,
	// `Mend`, Since: 0.9.30
	MENDE_KIKAKUI          = 1298493028,
	// `Modi`, Since: 0.9.30
	MODI                   = 1299145833,
	// `Mroo`, Since: 0.9.30
	MRO                    = 1299345263,
	// `Nbat`, Since: 0.9.30
	NABATAEAN              = 1315070324,
	// `Narb`, Since: 0.9.30
	OLD_NORTH_ARABIAN      = 1315009122,
	// `Perm`, Since: 0.9.30
	OLD_PERMIC             = 1348825709,
	// `Hmng`, Since: 0.9.30
	PAHAWH_HMONG           = 1215131239,
	// `Palm`, Since: 0.9.30
	PALMYRENE              = 1348562029,
	// `Pauc`, Since: 0.9.30
	PAU_CIN_HAU            = 1348564323,
	// `Phlp`, Since: 0.9.30
	PSALTER_PAHLAVI        = 1349020784,
	// `Sidd`, Since: 0.9.30
	SIDDHAM                = 1399415908,
	// `Tirh`, Since: 0.9.30
	TIRHUTA                = 1416196712,
	// `Wara`, Since: 0.9.30
	WARANG_CITI            = 1466004065,
	// `Ahom`, Since: 0.9.30
	AHOM                   = 1097363309,
	// `Hluw`, Since: 0.9.30
	ANATOLIAN_HIEROGLYPHS  = 1215067511,
	// `Hatr`, Since: 0.9.30
	HATRAN                 = 1214346354,
	// `Mult`, Since: 0.9.30
	MULTANI                = 1299541108,
	// `Hung`, Since: 0.9.30
	OLD_HUNGARIAN          = 1215655527,
	// `Sgnw`, Since: 0.9.30
	SIGNWRITING            = 1399287415,
	// `Adlm`, Since: 1.3.0
	ADLAM                  = 1097100397,
	// `Bhks`, Since: 1.3.0
	BHAIKSUKI              = 1114139507,
	// `Marc`, Since: 1.3.0
	MARCHEN                = 1298231907,
	// `Osge`, Since: 1.3.0
	OSAGE                  = 1332963173,
	// `Tang`, Since: 1.3.0
	TANGUT                 = 1415671399,
	// `Newa`, Since: 1.3.0
	NEWA                   = 1315272545,
	// `Gonm`, Since: 1.6.0
	MASARAM_GONDI          = 1198485101,
	// `Nshu`, Since: 1.6.0
	NUSHU                  = 1316186229,
	// `Soyo`, Since: 1.6.0
	SOYOMBO                = 1399814511,
	// `Zanb`, Since: 1.6.0
	ZANABAZAR_SQUARE       = 1516334690,
	// `Dogr`, Since: 1.8.0
	DOGRA                  = 1148151666,
	// `Gong`, Since: 1.8.0
	GUNJALA_GONDI          = 1198485095,
	// `Rohg`, Since: 1.8.0
	HANIFI_ROHINGYA        = 1383032935,
	// `Maka`, Since: 1.8.0
	MAKASAR                = 1298230113,
	// `Medf`, Since: 1.8.0
	MEDEFAIDRIN            = 1298490470,
	// `Sogo`, Since: 1.8.0
	OLD_SOGDIAN            = 1399809903,
	// `Sogd`, Since: 1.8.0
	SOGDIAN                = 1399809892,
	// `Elym`, Since: 2.4.0
	ELYMAIC                = 1164736877,
	// `Nand`, Since: 2.4.0
	NANDINAGARI            = 1315008100,
	// `Hmnp`, Since: 2.4.0
	NYIAKENG_PUACHUE_HMONG = 1215131248,
	// `Wcho`, Since: 2.4.0
	WANCHO                 = 1466132591,
	// `Chrs`, Since: 2.6.7
	CHORASMIAN             = 1130918515,
	// `Diak`, Since: 2.6.7
	DIVES_AKURU            = 1147756907,
	// `Kits`, Since: 2.6.7
	KHITAN_SMALL_SCRIPT    = 1265202291,
	// `Yezi`, Since: 2.6.7
	YEZIDI                 = 1499822697,
	// `Cpmn`, Since: 3.0.0
	CYPRO_MINOAN           = 1131441518,
	// `Ougr`, Since: 3.0.0
	OLD_UYGHUR             = 1333094258,
	// `Tnsa`, Since: 3.0.0
	TANGSA                 = 1416524641,
	// `Toto`, Since: 3.0.0
	TOTO                   = 1416590447,
	// `Vith`, Since: 3.0.0
	VITHKUQI               = 1449751656,
	// `Zmth`, Since: 3.4.0
	MATH                   = 1517122664,
	// `Kawi`, Since: 5.2.0
	KAWI                   = 1264678761,
	// `Nagm`, Since: 5.2.0
	NAG_MUNDARI            = 1315006317,
	// `Gara`, Since: 10.0.0
	GARAY                  = 1197568609,
	// `Gukh`, Since: 10.0.0
	GURUNG_KHEMA           = 1198877544,
	// `Krai`, Since: 10.0.0
	KIRAT_RAI              = 1265787241,
	// `Onao`, Since: 10.0.0
	OL_ONAL                = 1332633967,
	// `Sunu`, Since: 10.0.0
	SUNUWAR                = 1400204917,
	// `Todr`, Since: 10.0.0
	TODHRI                 = 1416586354,
	// `Tutg`, Since: 10.0.0
	TULU_TIGALARI          = 1416983655,
	// `Berf`, Since: 11.5.0
	BERIA_ERFE             = 1113944678,
	// `Sidt`, Since: 11.5.0
	SIDETIC                = 1399415924,
	// `Tayo`, Since: 11.5.0
	TAI_YO                 = 1415674223,
	// `Tols`, Since: 11.5.0
	TOLONG_SIKI            = 1416588403,
	// No script set
	INVALID                = 0,
}

// Defined by [OpenType Design-Variation Axis Tag Registry](https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg).
style_tag_t :: enum c.int {
	// Used to vary between non-italic and italic.
	// A value of 0 can be interpreted as "Roman" (non-italic); a value of 1 can
	// be interpreted as (fully) italic.
	ITALIC       = 1769234796,
	// Used to vary design to suit different text sizes.
	// Non-zero. Values can be interpreted as text size, in points.
	OPTICAL_SIZE = 1869640570,
	// Used to vary between upright and slanted text. Values
	// must be greater than -90 and less than +90. Values can be interpreted as
	// the angle, in counter-clockwise degrees, of oblique slant from whatever the
	// designer considers to be upright for that font design. Typical right-leaning
	// Italic fonts have a negative slant angle (typically around -12)
	SLANT_ANGLE  = 1936486004,
	// same as @HB_STYLE_TAG_SLANT_ANGLE expression as ratio.
	// Typical right-leaning Italic fonts have a positive slant ratio (typically around 0.2)
	SLANT_RATIO  = 1399615092,
	// Used to vary width of text from narrower to wider.
	// Non-zero. Values can be interpreted as a percentage of whatever the font
	// designer considers “normal width” for that font design.
	WIDTH        = 2003072104,
	// Used to vary stroke thicknesses or other design details
	// to give variation from lighter to blacker. Values can be interpreted in direct
	// comparison to values for usWeightClass in the OS/2 table,
	// or the CSS font-weight property.
	WEIGHT       = 2003265652,
}

// Data type for the Canonical_Combining_Class (ccc) property
// from the Unicode Character Database.
//
// <note>Note: newer versions of Unicode may add new values.
// Client programs should be ready to handle any value in the 0..254 range
// being returned from hb_unicode_combining_class().</note>
unicode_combining_class_t :: enum c.int {
	// Spacing and enclosing marks; also many vowel and consonant signs, even if nonspacing
	NOT_REORDERED        = 0,
	// Marks which overlay a base letter or symbol
	OVERLAY              = 1,
	// Diacritic nukta marks in Brahmi-derived scripts
	NUKTA                = 7,
	// Hiragana/Katakana voicing marks
	KANA_VOICING         = 8,
	// Viramas
	VIRAMA               = 9,
	// [Hebrew]
	CCC10                = 10,
	// [Hebrew]
	CCC11                = 11,
	// [Hebrew]
	CCC12                = 12,
	// [Hebrew]
	CCC13                = 13,
	// [Hebrew]
	CCC14                = 14,
	// [Hebrew]
	CCC15                = 15,
	// [Hebrew]
	CCC16                = 16,
	// [Hebrew]
	CCC17                = 17,
	// [Hebrew]
	CCC18                = 18,
	// [Hebrew]
	CCC19                = 19,
	// [Hebrew]
	CCC20                = 20,
	// [Hebrew]
	CCC21                = 21,
	// [Hebrew]
	CCC22                = 22,
	// [Hebrew]
	CCC23                = 23,
	// [Hebrew]
	CCC24                = 24,
	// [Hebrew]
	CCC25                = 25,
	// [Hebrew]
	CCC26                = 26,
	// [Arabic]
	CCC27                = 27,
	// [Arabic]
	CCC28                = 28,
	// [Arabic]
	CCC29                = 29,
	// [Arabic]
	CCC30                = 30,
	// [Arabic]
	CCC31                = 31,
	// [Arabic]
	CCC32                = 32,
	// [Arabic]
	CCC33                = 33,
	// [Arabic]
	CCC34                = 34,
	// [Arabic]
	CCC35                = 35,
	// [Syriac]
	CCC36                = 36,
	// [Telugu]
	CCC84                = 84,
	// [Telugu]
	CCC91                = 91,
	// [Thai]
	CCC103               = 103,
	// [Thai]
	CCC107               = 107,
	// [Lao]
	CCC118               = 118,
	// [Lao]
	CCC122               = 122,
	// [Tibetan]
	CCC129               = 129,
	// [Tibetan]
	CCC130               = 130,
	// [Tibetan] Since: 7.2.0
	CCC132               = 132,
	// Marks attached at the bottom left
	ATTACHED_BELOW_LEFT  = 200,
	// Marks attached directly below
	ATTACHED_BELOW       = 202,
	// Marks attached directly above
	ATTACHED_ABOVE       = 214,
	// Marks attached at the top right
	ATTACHED_ABOVE_RIGHT = 216,
	// Distinct marks at the bottom left
	BELOW_LEFT           = 218,
	// Distinct marks directly below
	BELOW                = 220,
	// Distinct marks at the bottom right
	BELOW_RIGHT          = 222,
	// Distinct marks to the left
	LEFT                 = 224,
	// Distinct marks to the right
	RIGHT                = 226,
	// Distinct marks at the top left
	ABOVE_LEFT           = 228,
	// Distinct marks directly above
	ABOVE                = 230,
	// Distinct marks at the top right
	ABOVE_RIGHT          = 232,
	// Distinct marks subtending two bases
	DOUBLE_BELOW         = 233,
	// Distinct marks extending above two bases
	DOUBLE_ABOVE         = 234,
	// Greek iota subscript only
	IOTA_SUBSCRIPT       = 240,
	// Invalid combining class
	INVALID              = 255,
}

// Data type for the "General_Category" (gc) property from
// the Unicode Character Database.
unicode_general_category_t :: enum c.int {
	// [Cc]
	CONTROL             = 0,
	// [Cf]
	FORMAT              = 1,
	// [Cn]
	UNASSIGNED          = 2,
	// [Co]
	PRIVATE_USE         = 3,
	// [Cs]
	SURROGATE           = 4,
	// [Ll]
	LOWERCASE_LETTER    = 5,
	// [Lm]
	MODIFIER_LETTER     = 6,
	// [Lo]
	OTHER_LETTER        = 7,
	// [Lt]
	TITLECASE_LETTER    = 8,
	// [Lu]
	UPPERCASE_LETTER    = 9,
	// [Mc]
	SPACING_MARK        = 10,
	// [Me]
	ENCLOSING_MARK      = 11,
	// [Mn]
	NON_SPACING_MARK    = 12,
	// [Nd]
	DECIMAL_NUMBER      = 13,
	// [Nl]
	LETTER_NUMBER       = 14,
	// [No]
	OTHER_NUMBER        = 15,
	// [Pc]
	CONNECT_PUNCTUATION = 16,
	// [Pd]
	DASH_PUNCTUATION    = 17,
	// [Pe]
	CLOSE_PUNCTUATION   = 18,
	// [Pf]
	FINAL_PUNCTUATION   = 19,
	// [Pi]
	INITIAL_PUNCTUATION = 20,
	// [Po]
	OTHER_PUNCTUATION   = 21,
	// [Ps]
	OPEN_PUNCTUATION    = 22,
	// [Sc]
	CURRENCY_SYMBOL     = 23,
	// [Sk]
	MODIFIER_SYMBOL     = 24,
	// [Sm]
	MATH_SYMBOL         = 25,
	// [So]
	OTHER_SYMBOL        = 26,
	// [Zl]
	LINE_SEPARATOR      = 27,
	// [Zp]
	PARAGRAPH_SEPARATOR = 28,
	// [Zs]
	SPACE_SEPARATOR     = 29,
}

// Flags from comparing two #hb_buffer_t's.
//
// Buffer with different #hb_buffer_content_type_t cannot be meaningfully
// compared in any further detail.
//
// For buffers with differing length, the per-glyph comparison is not
// attempted, though we do still scan reference buffer for dotted circle and
// `.notdef` glyphs.
//
// If the buffers have the same length, we compare them glyph-by-glyph and
// report which aspect(s) of the glyph info/position are different.
buffer_diff_flags_t_Flag :: enum c.int {
	// buffers with different
	//     #hb_buffer_content_type_t.
	CONTENT_TYPE_MISMATCH = 0,
	// buffers with differing length.
	LENGTH_MISMATCH       = 1,
	// `.notdef` glyph is present in the
	//     reference buffer.
	NOTDEF_PRESENT        = 2,
	// dotted circle glyph is present
	//     in the reference buffer.
	DOTTED_CIRCLE_PRESENT = 3,
	// difference in #hb_glyph_info_t.codepoint
	CODEPOINT_MISMATCH    = 4,
	// difference in #hb_glyph_info_t.cluster
	CLUSTER_MISMATCH      = 5,
	// difference in #hb_glyph_flags_t.
	GLYPH_FLAGS_MISMATCH  = 6,
	// difference in #hb_glyph_position_t.
	POSITION_MISMATCH     = 7,
}
buffer_diff_flags_t :: bit_set[buffer_diff_flags_t_Flag;c.uint]
buffer_diff_flags_t_EQUAL :: buffer_diff_flags_t{}

// Flags for #hb_buffer_t.
buffer_flags_t_Flag :: enum c.int {
	// flag indicating that special handling of the beginning
	//                      of text paragraph can be applied to this buffer. Should usually
	//                      be set, unless you are passing to the buffer only part
	//                      of the text without the full context.
	BOT                            = 0,
	// flag indicating that special handling of the end of text
	//                      paragraph can be applied to this buffer, similar to
	//                      @HB_BUFFER_FLAG_BOT.
	EOT                            = 1,
	// flag indication that character with Default_Ignorable
	//                      Unicode property should use the corresponding glyph
	//                      from the font, instead of hiding them (done by
	//                      replacing them with the space glyph and zeroing the
	//                      advance width.)  This flag takes precedence over
	//                      @HB_BUFFER_FLAG_REMOVE_DEFAULT_IGNORABLES.
	PRESERVE_DEFAULT_IGNORABLES    = 2,
	// flag indication that character with Default_Ignorable
	//                      Unicode property should be removed from glyph string
	//                      instead of hiding them (done by replacing them with the
	//                      space glyph and zeroing the advance width.)
	//                      @HB_BUFFER_FLAG_PRESERVE_DEFAULT_IGNORABLES takes
	//                      precedence over this flag. Since: 1.8.0
	REMOVE_DEFAULT_IGNORABLES      = 3,
	// flag indicating that a dotted circle should
	//                      not be inserted in the rendering of incorrect
	//                      character sequences (such at <0905 093E>). Since: 2.4.0
	DO_NOT_INSERT_DOTTED_CIRCLE    = 4,
	// flag indicating that the hb_shape() call and its variants
	//                      should perform various verification processes on the results
	//                      of the shaping operation on the buffer.  If the verification
	//                      fails, then either a buffer message is sent, if a message
	//                      handler is installed on the buffer, or a message is written
	//                      to standard error.  In either case, the shaping result might
	//                      be modified to show the failed output. Since: 3.4.0
	VERIFY                         = 5,
	// flag indicating that the @HB_GLYPH_FLAG_UNSAFE_TO_CONCAT
	//                      glyph-flag should be produced by the shaper. By default
	//                      it will not be produced since it incurs a cost. Since: 4.0.0
	PRODUCE_UNSAFE_TO_CONCAT       = 6,
	// flag indicating that the @HB_GLYPH_FLAG_SAFE_TO_INSERT_TATWEEL
	//                      glyph-flag should be produced by the shaper. By default
	//                      it will not be produced. Since: 5.1.0
	PRODUCE_SAFE_TO_INSERT_TATWEEL = 7,
}
buffer_flags_t :: bit_set[buffer_flags_t_Flag;c.uint]
buffer_flags_t_DEFAULT :: buffer_flags_t{}
buffer_flags_t_DEFINED :: buffer_flags_t {
	.BOT,
	.EOT,
	.PRESERVE_DEFAULT_IGNORABLES,
	.REMOVE_DEFAULT_IGNORABLES,
	.DO_NOT_INSERT_DOTTED_CIRCLE,
	.VERIFY,
	.PRODUCE_UNSAFE_TO_CONCAT,
	.PRODUCE_SAFE_TO_INSERT_TATWEEL,
}

// Flags that control what glyph information are serialized in hb_buffer_serialize_glyphs().
buffer_serialize_flags_t_Flag :: enum c.int {
	// do not serialize glyph cluster.
	NO_CLUSTERS    = 0,
	// do not serialize glyph position information.
	NO_POSITIONS   = 1,
	// do no serialize glyph name.
	NO_GLYPH_NAMES = 2,
	// serialize glyph extents.
	GLYPH_EXTENTS  = 3,
	// serialize glyph flags. Since: 1.5.0
	GLYPH_FLAGS    = 4,
	// do not serialize glyph advances,
	//  glyph offsets will reflect absolute glyph positions. Since: 1.8.0.
	//  Note: when this flag is used with a partial range of the buffer (i.e.
	//  @start is not 0), calculating the absolute positions has a cost
	//  proportional to @start. If the buffer is serialized in many small
	//  chunks, this can lead to quadratic behavior. It is recommended to
	//  use a larger @buf_size to minimize this cost.
	NO_ADVANCES    = 5,
}
buffer_serialize_flags_t :: bit_set[buffer_serialize_flags_t_Flag;c.uint]
buffer_serialize_flags_t_DEFAULT :: buffer_serialize_flags_t{}
buffer_serialize_flags_t_DEFINED :: buffer_serialize_flags_t {
	.NO_CLUSTERS,
	.NO_POSITIONS,
	.NO_GLYPH_NAMES,
	.GLYPH_EXTENTS,
	.GLYPH_FLAGS,
	.NO_ADVANCES,
}

// Flags for #hb_glyph_info_t.
glyph_flags_t_Flag :: enum c.int {
	// Indicates that if input text is broken at the
	// 				   beginning of the cluster this glyph is part of,
	// 				   then both sides need to be re-shaped, as the
	// 				   result might be different.
	// 				   On the flip side, it means that when this
	// 				   flag is not present, then it is safe to break
	// 				   the glyph-run at the beginning of this
	// 				   cluster, and the two sides will represent the
	// 				   exact same result one would get if breaking
	// 				   input text at the beginning of this cluster
	// 				   and shaping the two sides separately.
	// 				   This can be used to optimize paragraph
	// 				   layout, by avoiding re-shaping of each line
	// 				   after line-breaking.
	UNSAFE_TO_BREAK        = 0,
	// Indicates that if input text is changed on one
	// 				   side of the beginning of the cluster this glyph
	// 				   is part of, then the shaping results for the
	// 				   other side might change.
	// 				   Note that the absence of this flag will NOT by
	// 				   itself mean that it IS safe to concat text.
	// 				   Only two pieces of text both of which clear of
	// 				   this flag can be concatenated safely.
	// 				   This can be used to optimize paragraph
	// 				   layout, by avoiding re-shaping of each line
	// 				   after line-breaking, by limiting the
	// 				   reshaping to a small piece around the
	// 				   breaking position only, even if the breaking
	// 				   position carries the
	// 				   #HB_GLYPH_FLAG_UNSAFE_TO_BREAK or when
	// 				   hyphenation or other text transformation
	// 				   happens at line-break position, in the following
	// 				   way:
	// 				   1. Iterate back from the line-break position
	// 				   until the first cluster start position that is
	// 				   NOT unsafe-to-concat, 2. shape the segment from
	// 				   there till the end of line, 3. check whether the
	// 				   resulting glyph-run also is clear of the
	// 				   unsafe-to-concat at its start-of-text position;
	// 				   if it is, just splice it into place and the line
	// 				   is shaped; If not, move on to a position further
	// 				   back that is clear of unsafe-to-concat and retry
	// 				   from there, and repeat.
	// 				   At the start of next line a similar algorithm can
	// 				   be implemented. That is: 1. Iterate forward from
	// 				   the line-break position until the first cluster
	// 				   start position that is NOT unsafe-to-concat, 2.
	// 				   shape the segment from beginning of the line to
	// 				   that position, 3. check whether the resulting
	// 				   glyph-run also is clear of the unsafe-to-concat
	// 				   at its end-of-text position; if it is, just splice
	// 				   it into place and the beginning is shaped; If not,
	// 				   move on to a position further forward that is clear
	// 				   of unsafe-to-concat and retry up to there, and repeat.
	// 				   A slight complication will arise in the
	// 				   implementation of the algorithm above,
	// 				   because while our buffer API has a way to
	// 				   return flags for position corresponding to
	// 				   start-of-text, there is currently no position
	// 				   corresponding to end-of-text.  This limitation
	// 				   can be alleviated by shaping more text than needed
	// 				   and looking for unsafe-to-concat flag within text
	// 				   clusters.
	// 				   The #HB_GLYPH_FLAG_UNSAFE_TO_BREAK flag will
	// 				   always imply this flag.
	// 			   To use this flag, you must enable the buffer flag
	// 			   @HB_BUFFER_FLAG_PRODUCE_UNSAFE_TO_CONCAT during
	// 			   shaping, otherwise the buffer flag will not be
	// 			   reliably produced.
	// 				   Since: 4.0.0
	UNSAFE_TO_CONCAT       = 1,
	// In scripts that use elongation (Arabic,
	// 				   Mongolian, Syriac, etc.), this flag signifies
	// 				   that it is safe to insert a U+0640 TATWEEL
	// 				   character before this cluster for elongation.
	// 				   This flag does not determine the
	// 				   script-specific elongation places, but only
	// 				   when it is safe to do the elongation without
	// 				   interrupting text shaping.
	// 				   Since: 5.1.0
	SAFE_TO_INSERT_TATWEEL = 2,
}
glyph_flags_t :: bit_set[glyph_flags_t_Flag;c.uint]
glyph_flags_t_DEFINED :: glyph_flags_t {
	.UNSAFE_TO_BREAK,
	.UNSAFE_TO_CONCAT,
	.SAFE_TO_INSERT_TATWEEL,
}

// Flags that describe the properties of color palette.
ot_color_palette_flags_t_Flag :: enum c.int {
	// Flag indicating that the color
	//   palette is appropriate to use when displaying the font on a light background such as white.
	USABLE_WITH_LIGHT_BACKGROUND = 0,
	// Flag indicating that the color
	//   palette is appropriate to use when displaying the font on a dark background such as black.
	USABLE_WITH_DARK_BACKGROUND  = 1,
}
ot_color_palette_flags_t :: bit_set[ot_color_palette_flags_t_Flag;c.uint]
ot_color_palette_flags_t_DEFAULT :: ot_color_palette_flags_t{}

// Flags for math glyph parts.
ot_math_glyph_part_flags_t_Flag :: enum c.int {
	// This is an extender glyph part that
	// can be repeated to reach the desired length.
	EXTENDER = 0,
}
ot_math_glyph_part_flags_t :: bit_set[ot_math_glyph_part_flags_t_Flag;c.uint]

// Flags for #hb_ot_var_axis_info_t.
ot_var_axis_flags_t_Flag :: enum c.int {
	// The axis should not be exposed directly in user interfaces.
	HIDDEN = 0,
}
ot_var_axis_flags_t :: bit_set[ot_var_axis_flags_t_Flag;c.uint]

// A callback method for #hb_buffer_t. The method gets called with the
// #hb_buffer_t it was set on, the #hb_font_t the buffer is shaped with and a
// message describing what step of the shaping process will be performed.
// Returning `false` from this method will skip this shaping step and move to
// the next one.
buffer_message_func_t :: #type proc "c" (
	buffer: ^buffer_t,
	font: ^font_t,
	message: cstring,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_color_line_t to fetch color stops.
color_line_get_color_stops_func_t :: #type proc "c" (
	color_line: ^color_line_t,
	color_line_data: ^rawptr,
	start: c.uint,
	count: ^c.uint,
	color_stops: [^]color_stop_t,
	user_data: ^rawptr,
) -> c.uint

// A virtual method for the @hb_color_line_t to fetches the extend mode.
color_line_get_extend_func_t :: #type proc "c" (
	color_line: ^color_line_t,
	color_line_data: ^rawptr,
	user_data: ^rawptr,
) -> paint_extend_t

// A virtual method for destroy user-data callbacks.
destroy_func_t :: #type proc "c" (user_data: ^rawptr)

// A virtual method for the #hb_draw_funcs_t to perform a "close-path" draw
// operation.
draw_close_path_func_t :: #type proc "c" (
	dfuncs: ^draw_funcs_t,
	draw_data: ^rawptr,
	st: ^draw_state_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_draw_funcs_t to perform a "cubic-to" draw
// operation.
draw_cubic_to_func_t :: #type proc "c" (
	dfuncs: ^draw_funcs_t,
	draw_data: ^rawptr,
	st: ^draw_state_t,
	control1_x: c.float,
	control1_y: c.float,
	control2_x: c.float,
	control2_y: c.float,
	to_x: c.float,
	to_y: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_draw_funcs_t to perform a "line-to" draw
// operation.
draw_line_to_func_t :: #type proc "c" (
	dfuncs: ^draw_funcs_t,
	draw_data: ^rawptr,
	st: ^draw_state_t,
	to_x: c.float,
	to_y: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_draw_funcs_t to perform a "move-to" draw
// operation.
draw_move_to_func_t :: #type proc "c" (
	dfuncs: ^draw_funcs_t,
	draw_data: ^rawptr,
	st: ^draw_state_t,
	to_x: c.float,
	to_y: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_draw_funcs_t to perform a "quadratic-to" draw
// operation.
draw_quadratic_to_func_t :: #type proc "c" (
	dfuncs: ^draw_funcs_t,
	draw_data: ^rawptr,
	st: ^draw_state_t,
	control_x: c.float,
	control_y: c.float,
	to_x: c.float,
	to_y: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
font_draw_glyph_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	draw_funcs: ^draw_funcs_t,
	draw_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
font_draw_glyph_or_fail_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	draw_funcs: ^draw_funcs_t,
	draw_data: ^rawptr,
	user_data: ^rawptr,
) -> bool_t

// This method should retrieve the extents for a font.
font_get_font_extents_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	extents: ^font_extents_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advance for a specified glyph. The
// method must return an #hb_position_t.
font_get_glyph_advance_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	user_data: ^rawptr,
) -> position_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the advances for a sequence of glyphs.
font_get_glyph_advances_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	first_advance: ^position_t,
	advance_stride: c.uint,
	user_data: ^rawptr,
)

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) for a
// specified contour point in a glyph. Each coordinate must be returned as
// an #hb_position_t output parameter.
font_get_glyph_contour_point_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	point_index: c.uint,
	x: ^position_t,
	y: ^position_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the extents for a specified glyph. Extents must be
// returned in an #hb_glyph_extents output parameter.
font_get_glyph_extents_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	extents: ^glyph_extents_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the glyph ID that corresponds to a glyph-name
// string.
font_get_glyph_from_name_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	name: [^]cstring,
	len_: c.int,
	glyph: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the glyph ID for a specified Unicode code point
// font, with an optional variation selector.
font_get_glyph_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	unicode: codepoint_t,
	variation_selector: codepoint_t,
	glyph: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// This method should retrieve the kerning-adjustment value for a glyph-pair in
// the specified font, for horizontal text segments.
font_get_glyph_kerning_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	first_glyph: codepoint_t,
	second_glyph: codepoint_t,
	user_data: ^rawptr,
) -> position_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the glyph name that corresponds to a
// glyph ID. The name should be returned in a string output parameter.
font_get_glyph_name_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	name: [^]cstring,
	size: ^c.uint,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for a glyph. Each coordinate must be returned in an #hb_position_t
// output parameter.
font_get_glyph_origin_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	x: ^position_t,
	y: ^position_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the (X,Y) coordinates (in scaled units) of the
// origin for each requested glyph. Each coordinate value must be returned in
// an #hb_position_t in the two output parameters.
font_get_glyph_origins_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	first_x: ^position_t,
	x_stride: c.uint,
	first_y: ^position_t,
	y_stride: c.uint,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
font_get_glyph_shape_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	draw_funcs: ^draw_funcs_t,
	draw_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the nominal glyph ID for a specified Unicode code
// point. Glyph IDs must be returned in a #hb_codepoint_t output parameter.
font_get_nominal_glyph_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	unicode: codepoint_t,
	glyph: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the nominal glyph IDs for a sequence of
// Unicode code points. Glyph IDs must be returned in a #hb_codepoint_t
// output parameter.
font_get_nominal_glyphs_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	count: c.uint,
	first_unicode: ^codepoint_t,
	unicode_stride: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	user_data: ^rawptr,
) -> c.uint

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
//
// This method should retrieve the glyph ID for a specified Unicode code point
// followed by a specified Variation Selector code point. Glyph IDs must be
// returned in a #hb_codepoint_t output parameter.
font_get_variation_glyph_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	unicode: codepoint_t,
	variation_selector: codepoint_t,
	glyph: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
font_paint_glyph_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	paint_funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	palette_index: c.uint,
	foreground: color_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_font_funcs_t of an #hb_font_t object.
font_paint_glyph_or_fail_func_t :: #type proc "c" (
	font: ^font_t,
	font_data: ^rawptr,
	glyph: codepoint_t,
	paint_funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	palette_index: c.uint,
	foreground: color_t,
	user_data: ^rawptr,
) -> bool_t

// Callback function for hb_face_get_table_tags().
get_table_tags_func_t :: #type proc "c" (
	face: ^face_t,
	start_offset: c.uint,
	table_count: ^c.uint,
	table_tags: [^]tag_t,
	user_data: ^rawptr,
) -> c.uint

// A virtual method for the #hb_paint_funcs_t to paint a
// color everywhere within the current clip.
//
// When @is_foreground is true, this color originates from the
// foreground-color sentinel in the font's color data.  The
// @color parameter still carries a fully resolved RGBA value
// (with any paint-tree alpha already applied), so backends
// that do not need to distinguish the foreground can simply
// use @color directly.
//
// Backends that defer foreground resolution (e.g. to honor a
// CSS `currentColor` or a runtime uniform) should substitute
// their own foreground RGB when @is_foreground is true, but
// must combine the alpha from @color with their foreground
// alpha, since it encodes additional modulation from the
// paint tree.  For this mode to work correctly, the caller
// should pass a fully-opaque foreground color to
// hb_font_paint_glyph(), so that the alpha in @color
// reflects only the paint-tree contribution.
paint_color_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	is_foreground: bool_t,
	color: color_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to render a color glyph by glyph index.
paint_color_glyph_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	glyph: codepoint_t,
	font: ^font_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for #hb_paint_funcs_t to fetch a custom palette override
// color for @color_index.
//
// Custom palette colors override colors from the font's selected color palette.
// It is not necessary to override all palette entries; return `false` for
// entries that should be taken from the font palette.
//
// This function might be called multiple times, but the custom palette is
// expected to remain unchanged for the duration of one
// hb_font_paint_glyph() call.
paint_custom_palette_color_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	color_index: c.uint,
	color: ^color_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_paint_funcs_t to fill a glyph's shape with
// a solid color. If not implemented, a sequence of "push-clip-glyph",
// "color", "pop-clip" paint operations, in that order, will be emitted
// instead.
paint_fill_glyph_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	glyph: codepoint_t,
	font: ^font_t,
	is_foreground: bool_t,
	color: color_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to paint a glyph image.
//
// This method is called for glyphs with image blobs in the CBDT,
// sbix or SVG tables. The @format identifies the kind of data that
// is contained in @image. Possible values include #HB_PAINT_IMAGE_FORMAT_PNG,
// #HB_PAINT_IMAGE_FORMAT_SVG and #HB_PAINT_IMAGE_FORMAT_BGRA.
//
// The image dimensions and glyph extents are provided if available,
// and should be used to size and position the image.
paint_image_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	image: ^blob_t,
	width: c.uint,
	height: c.uint,
	format: tag_t,
	slant: c.float,
	extents: ^glyph_extents_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_paint_funcs_t to paint a linear
// gradient everywhere within the current clip.
//
// The @color_line object contains information about the colors of the gradients.
// It is only valid for the duration of the callback, you cannot keep it around.
//
// The coordinates of the points are interpreted according
// to the current transform.
//
// See the OpenType spec [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details on how the points define the direction
// of the gradient, and how to interpret the @color_line.
paint_linear_gradient_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	color_line: ^color_line_t,
	x0: c.float,
	y0: c.float,
	x1: c.float,
	y1: c.float,
	x2: c.float,
	y2: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to undo
// the effect of a prior call to the #hb_paint_funcs_push_clip_glyph_func_t,
// #hb_paint_funcs_push_clip_rectangle_func_t, or
// #hb_paint_funcs_push_clip_path_end_func_t vfuncs.
paint_pop_clip_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to undo
// the effect of a prior call to the #hb_paint_funcs_push_group_func_t
// vfunc.
//
// This call stops the redirection to the intermediate surface,
// and then composites it on the previous surface, using the
// compositing mode passed to this call.
paint_pop_group_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	mode: paint_composite_mode_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to undo
// the effect of a prior call to the #hb_paint_funcs_push_transform_func_t
// vfunc.
paint_pop_transform_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to clip
// subsequent paint calls to the outline of a glyph.
//
// The coordinates of the glyph outline are expected in the
// current @font scale (ie. the results of calling
// hb_font_draw_glyph() with @font). The outline is
// transformed by the current transform.
//
// This clip is applied in addition to the current clip,
// and remains in effect until a matching call to
// the #hb_paint_funcs_pop_clip_func_t vfunc.
paint_push_clip_glyph_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	glyph: codepoint_t,
	font: ^font_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to close the
// clip path started by the #hb_paint_push_clip_path_start_func_t
// vfunc.  The emitted path is now active as a clip; subsequent
// paint ops are masked by it until a matching
// #hb_paint_pop_clip_func_t call.
paint_push_clip_path_end_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to begin clipping
// to an arbitrary path.  The backend returns an
// #hb_draw_funcs_t it owns (the caller must not free it)
// that the caller feeds the clip outline to via hb_draw_*()
// calls, plus a @draw_data value to pass alongside those
// calls.  Both are only valid until the matching
// #hb_paint_push_clip_path_end_func_t call; no other paint
// calls should be made in between.  The clip remains
// in effect until a later #hb_paint_pop_clip_func_t call.
paint_push_clip_path_start_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	draw_data: ^^rawptr,
	user_data: ^rawptr,
) -> ^draw_funcs_t

// A virtual method for the #hb_paint_funcs_t to clip
// subsequent paint calls to a rectangle.
//
// The coordinates of the rectangle are interpreted according
// to the current transform.
//
// This clip is applied in addition to the current clip,
// and remains in effect until a matching call to
// the #hb_paint_funcs_pop_clip_func_t vfunc.
paint_push_clip_rectangle_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	xmin: c.float,
	ymin: c.float,
	xmax: c.float,
	ymax: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to use
// an intermediate surface for subsequent paint calls,
// with the compositing mode known in advance.
//
// This is like #hb_paint_push_group_func_t, but the
// compositing mode is provided at push time. By default
// this calls #hb_paint_push_group_func_t.
paint_push_group_for_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	mode: paint_composite_mode_t,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to use
// an intermediate surface for subsequent paint calls.
//
// The drawing will be redirected to an intermediate surface
// until a matching call to the #hb_paint_funcs_pop_group_func_t
// vfunc.
paint_push_group_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to apply
// a transform to subsequent paint calls.
//
// This transform is applied after the current transform,
// and remains in effect until a matching call to
// the #hb_paint_funcs_pop_transform_func_t vfunc.
paint_push_transform_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	xx: c.float,
	yx: c.float,
	xy: c.float,
	yy: c.float,
	dx: c.float,
	dy: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to paint a radial
// gradient everywhere within the current clip.
//
// The @color_line object contains information about the colors of the gradients.
// It is only valid for the duration of the callback, you cannot keep it around.
//
// The coordinates of the points are interpreted according
// to the current transform.
//
// See the OpenType spec [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details on how the points define the direction
// of the gradient, and how to interpret the @color_line.
paint_radial_gradient_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	color_line: ^color_line_t,
	x0: c.float,
	y0: c.float,
	r0: c.float,
	x1: c.float,
	y1: c.float,
	r1: c.float,
	user_data: ^rawptr,
)

// A virtual method for the #hb_paint_funcs_t to paint a sweep
// gradient everywhere within the current clip.
//
// The @color_line object contains information about the colors of the gradients.
// It is only valid for the duration of the callback, you cannot keep it around.
//
// The coordinates of the points are interpreted according
// to the current transform.
//
// See the OpenType spec [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details on how the points define the direction
// of the gradient, and how to interpret the @color_line.
paint_sweep_gradient_func_t :: #type proc "c" (
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	color_line: ^color_line_t,
	x0: c.float,
	y0: c.float,
	start_angle: c.float,
	end_angle: c.float,
	user_data: ^rawptr,
)

// Callback invoked once per (a0, a1) sector of a sweep
// gradient tiling.  See hb_paint_sweep_gradient_tiles().
paint_sweep_gradient_tile_func_t :: #type proc "c" (
	a0: c.float,
	c0: color_t,
	a1: c.float,
	c1: color_t,
	user_data: ^rawptr,
)

// Callback function for hb_face_create_for_tables(). The @tag is the tag of the
// table to reference, and the special tag #HB_TAG_NONE is used to reference the
// blob of the face itself. If referencing the face blob is not possible, it is
// recommended to set hb_get_table_tags_func_t on the @face to allow
// hb_face_reference_blob() to create a face blob out of individual table blobs.
reference_table_func_t :: #type proc "c" (face: ^face_t, tag: tag_t, user_data: ^rawptr) -> ^blob_t

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should retrieve the Canonical Combining Class (ccc)
// property for a specified Unicode code point.
unicode_combining_class_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	unicode: codepoint_t,
	user_data: ^rawptr,
) -> unicode_combining_class_t

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should compose a sequence of two input Unicode code
// points by canonical equivalence, returning the composed code
// point in a #hb_codepoint_t output parameter (if successful).
// The method must return an #hb_bool_t indicating the success
// of the composition.
unicode_compose_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	a: codepoint_t,
	b: codepoint_t,
	ab: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// Fully decompose @u to its Unicode compatibility decomposition. The codepoints of the decomposition will be written to @decomposed.
// The complete length of the decomposition will be returned.
//
// If @u has no compatibility decomposition, zero should be returned.
//
// The Unicode standard guarantees that a buffer of length #HB_UNICODE_MAX_DECOMPOSITION_LEN codepoints will always be sufficient for any
// compatibility decomposition plus an terminating value of 0.  Consequently, @decompose must be allocated by the caller to be at least this length.  Implementations
// of this function type must ensure that they do not write past the provided array.
unicode_decompose_compatibility_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	u: codepoint_t,
	decomposed: ^codepoint_t,
	user_data: ^rawptr,
) -> c.uint

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should decompose an input Unicode code point,
// returning the two decomposed code points in #hb_codepoint_t
// output parameters (if successful). The method must return an
// #hb_bool_t indicating the success of the composition.
unicode_decompose_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	ab: codepoint_t,
	a: ^codepoint_t,
	b: ^codepoint_t,
	user_data: ^rawptr,
) -> bool_t

// A virtual method for the #hb_unicode_funcs_t structure.
unicode_eastasian_width_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	unicode: codepoint_t,
	user_data: ^rawptr,
) -> c.uint

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should retrieve the General Category property for
// a specified Unicode code point.
unicode_general_category_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	unicode: codepoint_t,
	user_data: ^rawptr,
) -> unicode_general_category_t

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should retrieve the Bi-Directional Mirroring Glyph
// code point for a specified Unicode code point.
//
// <note>Note: If a code point does not have a specified
// Bi-Directional Mirroring Glyph defined, the method should
// return the original code point.</note>
unicode_mirroring_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	unicode: codepoint_t,
	user_data: ^rawptr,
) -> codepoint_t

// A virtual method for the #hb_unicode_funcs_t structure.
//
// This method should retrieve the Script property for a
// specified Unicode code point.
unicode_script_func_t :: #type proc "c" (
	ufuncs: ^unicode_funcs_t,
	unicode: codepoint_t,
	user_data: ^rawptr,
) -> script_t

// Structure representing a setting for an #hb_aat_layout_feature_type_t.
aat_layout_feature_selector_info_t :: struct {
	// The selector's name identifier
	name_id:  ot_name_id_t,
	// The value to turn the selector on
	enable:   aat_layout_feature_selector_t,
	// The value to turn the selector off
	disable:  aat_layout_feature_selector_t,
	reserved: c.uint,
}

// Data type for blobs. A blob wraps a chunk of binary
// data and facilitates its lifecycle management between
// a client program and HarfBuzz.
blob_t :: struct {}

// The main structure holding the input text and its properties before shaping,
// and output glyphs and their information after shaping.
buffer_t :: struct {}

// A struct containing color information for a gradient.
color_line_t :: struct {
	data:                      ^rawptr,
	get_color_stops:           color_line_get_color_stops_func_t,
	get_color_stops_user_data: ^rawptr,
	get_extend:                color_line_get_extend_func_t,
	get_extend_user_data:      ^rawptr,
	reserved0:                 ^rawptr,
	reserved1:                 ^rawptr,
	reserved2:                 ^rawptr,
	reserved3:                 ^rawptr,
	reserved5:                 ^rawptr,
	reserved6:                 ^rawptr,
	reserved7:                 ^rawptr,
	reserved8:                 ^rawptr,
}

// Information about a color stop on a color line.
//
// Color lines typically have offsets ranging between 0 and 1,
// but that is not required.
//
// The @is_foreground and @color fields have the same semantics
// as in #hb_paint_color_func_t.
//
// Note: despite @color being unpremultiplied here, interpolation in
// gradients shall happen in premultiplied space. See the OpenType spec
// [COLR](https://learn.microsoft.com/en-us/typography/opentype/spec/colr)
// section for details.
color_stop_t :: struct {
	// the offset of the color stop
	offset:        c.float,
	// whether the color is the foreground
	is_foreground: bool_t,
	// the color, unpremultiplied
	color:         color_t,
}

// Glyph draw callbacks.
//
// #hb_draw_move_to_func_t, #hb_draw_line_to_func_t and
// #hb_draw_cubic_to_func_t calls are necessary to be defined but we translate
// #hb_draw_quadratic_to_func_t calls to #hb_draw_cubic_to_func_t if the
// callback isn't defined.
draw_funcs_t :: struct {}

// Current drawing state.
draw_state_t :: struct {
	// Whether there is an open path
	path_open:    bool_t,
	// X component of the start of current path
	path_start_x: c.float,
	// Y component of the start of current path
	path_start_y: c.float,
	// X component of current point
	current_x:    c.float,
	// Y component of current point
	current_y:    c.float,
	reserved1:    var_num_t,
	reserved2:    var_num_t,
	reserved3:    var_num_t,
	reserved4:    var_num_t,
	reserved5:    var_num_t,
	reserved6:    var_num_t,
	reserved7:    var_num_t,
}

// Data type for holding font faces.
face_t :: struct {}

// The #hb_feature_t is the structure that holds information about requested
// feature application. The feature will be applied with the given value to all
// glyphs which are in clusters between @start (inclusive) and @end (exclusive).
// Setting start to #HB_FEATURE_GLOBAL_START and end to #HB_FEATURE_GLOBAL_END
// specifies that the feature always applies to the entire buffer.
feature_t :: struct {
	// The #hb_tag_t tag of the feature
	tag:   tag_t,
	// The value of the feature. 0 disables the feature, non-zero (usually
	// 1) enables the feature.  For features implemented as lookup type 3 (like
	// 'salt') the @value is a one based index into the alternates.
	value: u32,
	// the cluster to start applying this feature setting (inclusive).
	start: c.uint,
	// the cluster to end applying this feature setting (exclusive).
	end:   c.uint,
}

// Font-wide extent values, measured in scaled units.
//
// Note that typically @ascender is positive and @descender
// negative, in coordinate systems that grow up.
font_extents_t :: struct {
	// The height of typographic ascenders.
	ascender:  position_t,
	// The depth of typographic descenders.
	descender: position_t,
	// The suggested line-spacing gap.
	line_gap:  position_t,
	reserved9: position_t,
	reserved8: position_t,
	reserved7: position_t,
	reserved6: position_t,
	reserved5: position_t,
	reserved4: position_t,
	reserved3: position_t,
	reserved2: position_t,
	reserved1: position_t,
}

// Data type containing a set of virtual methods used for
// working on #hb_font_t font objects.
//
// HarfBuzz provides a lightweight default function for each of
// the methods in #hb_font_funcs_t. Client programs can implement
// their own replacements for the individual font functions, as
// needed, and replace the default by calling the setter for a
// method.
font_funcs_t :: struct {}

// Data type for holding fonts.
font_t :: struct {}

// Glyph extent values, measured in font units.
//
// Note that @height is negative, in coordinate systems that grow up.
glyph_extents_t :: struct {
	// Distance from the x-origin to the left extremum of the glyph.
	x_bearing: position_t,
	// Distance from the top extremum of the glyph to the y-origin.
	y_bearing: position_t,
	// Distance from the left extremum of the glyph to the right extremum.
	width:     position_t,
	// Distance from the top extremum of the glyph to the bottom extremum.
	height:    position_t,
}

// The #hb_glyph_info_t is the structure that holds information about the
// glyphs and their relation to input text.
glyph_info_t :: struct {
	// either a Unicode code point (before shaping) or a glyph index
	//             (after shaping).
	codepoint: codepoint_t,
	mask:      mask_t,
	// the index of the character in the original text that corresponds
	//           to this #hb_glyph_info_t, or whatever the client passes to
	//           hb_buffer_add(). More than one #hb_glyph_info_t can have the same
	//           @cluster value, if they resulted from the same character (e.g. one
	//           to many glyph substitution), and when more than one character gets
	//           merged in the same glyph (e.g. many to one glyph substitution) the
	//           #hb_glyph_info_t will have the smallest cluster value of them.
	//           By default some characters are merged into the same cluster
	//           (e.g. combining marks have the same cluster as their bases)
	//           even if they are separate glyphs, hb_buffer_set_cluster_level()
	//           allow selecting more fine-grained cluster handling.
	cluster:   u32,
	var1:      var_int_t,
	var2:      var_int_t,
}

// The #hb_glyph_position_t is the structure that holds the positions of the
// glyph in both horizontal and vertical directions. All positions in
// #hb_glyph_position_t are relative to the current point.
glyph_position_t :: struct {
	// how much the line advances after drawing this glyph when setting
	//             text in horizontal direction.
	x_advance: position_t,
	// how much the line advances after drawing this glyph when setting
	//             text in vertical direction.
	y_advance: position_t,
	// how much the glyph moves on the X-axis before drawing it, this
	//            should not affect how much the line advances.
	x_offset:  position_t,
	// how much the glyph moves on the Y-axis before drawing it, this
	//            should not affect how much the line advances.
	y_offset:  position_t,
	var:       var_int_t,
}

// Data type for languages. Each #hb_language_t corresponds to a BCP 47
// language tag.
language_t :: distinct rawptr

// Data type for holding integer-to-integer hash maps.
map_t :: struct {}

// Pairs of glyph and color index.
//
// A color index of 0xFFFF does not refer to a palette
// color, but indicates that the foreground color should
// be used.
ot_color_layer_t :: struct {
	// the glyph ID of the layer
	glyph:       codepoint_t,
	// the palette color index of the layer
	color_index: c.uint,
}

// Data type to hold information for a "part" component of a math-variant glyph.
// Large variants for stretchable math glyphs (such as parentheses) can be constructed
// on the fly from parts.
ot_math_glyph_part_t :: struct {
	// The glyph index of the variant part
	glyph:                  codepoint_t,
	// The length of the connector on the starting side of the variant part
	start_connector_length: position_t,
	// The length of the connector on the ending side of the variant part
	end_connector_length:   position_t,
	// The total advance of the part
	full_advance:           position_t,
	// #hb_ot_math_glyph_part_flags_t flags for the part
	flags:                  ot_math_glyph_part_flags_t,
}

// Data type to hold math-variant information for a glyph.
ot_math_glyph_variant_t :: struct {
	// The glyph index of the variant
	glyph:   codepoint_t,
	// The advance width of the variant
	advance: position_t,
}

// Data type to hold math kerning (cut-in) information for a glyph.
ot_math_kern_entry_t :: struct {
	// The maximum height at which this entry should be used
	max_correction_height: position_t,
	// The kern value of the entry
	kern_value:            position_t,
}

// Structure representing a name ID in a particular language.
ot_name_entry_t :: struct {
	// name ID
	name_id:  ot_name_id_t,
	var:      var_int_t,
	// language
	language: language_t,
}

// Data type for holding variation-axis values.
//
// The minimum, default, and maximum values are in un-normalized, user scales.
//
// <note>Note: at present, the only flag defined for @flags is
// #HB_OT_VAR_AXIS_FLAG_HIDDEN.</note>
ot_var_axis_info_t :: struct {
	// Index of the axis in the variation-axis array
	axis_index:    c.uint,
	// The #hb_tag_t tag identifying the design variation of the axis
	tag:           tag_t,
	// The `name` table Name ID that provides display names for the axis
	name_id:       ot_name_id_t,
	// The #hb_ot_var_axis_flags_t flags for the axis
	flags:         ot_var_axis_flags_t,
	// The minimum value on the variation axis that the font covers
	min_value:     c.float,
	// The position on the variation axis corresponding to the font's defaults
	default_value: c.float,
	// The maximum value on the variation axis that the font covers
	max_value:     c.float,
	reserved:      c.uint,
}

// Use #hb_ot_var_axis_info_t instead.
ot_var_axis_t :: struct {
	// axis tag
	tag:           tag_t,
	// axis name identifier
	name_id:       ot_name_id_t,
	// minimum value of the axis
	min_value:     c.float,
	// default value of the axis
	default_value: c.float,
	// maximum value of the axis
	max_value:     c.float,
}

// Glyph paint callbacks.
//
// The callbacks assume that the caller maintains a stack
// of current transforms, clips and intermediate surfaces,
// as evidenced by the pairs of push/pop callbacks. The
// push/pop calls will be properly nested, so it is fine
// to store the different kinds of object on a single stack.
//
// Not all callbacks are required for all kinds of glyphs.
// For rendering COLRv0 or non-color outline glyphs, the
// gradient callbacks are not needed, and the composite
// callback only needs to handle simple alpha compositing
// (#HB_PAINT_COMPOSITE_MODE_SRC_OVER).
//
// The paint-image callback is only needed for glyphs
// with image blobs in the CBDT, sbix or SVG tables.
//
// The custom-palette-color callback is only necessary if
// you want to override colors from the font palette with
// custom colors.
paint_funcs_t :: struct {}

// The structure that holds various text properties of an #hb_buffer_t. Can be
// set and retrieved using hb_buffer_set_segment_properties() and
// hb_buffer_get_segment_properties(), respectively.
segment_properties_t :: struct {
	// the #hb_direction_t of the buffer, see hb_buffer_set_direction().
	direction: direction_t,
	// the #hb_script_t of the buffer, see hb_buffer_set_script().
	script:    script_t,
	// the #hb_language_t of the buffer, see hb_buffer_set_language().
	language:  language_t,
	reserved1: ^rawptr,
	reserved2: ^rawptr,
}

// Data type for holding a set of integers. #hb_set_t's are
// used to gather and contain glyph IDs, Unicode code
// points, and various other collections of discrete
// values.
set_t :: struct {}

// Data type for holding a shaping plan.
//
// Shape plans contain information about how HarfBuzz will shape a
// particular text segment, based on the segment's properties and the
// capabilities in the font face in use.
//
// Shape plans can be queried about how shaping will perform, given a set
// of specific input parameters (script, language, direction, features,
// etc.).
shape_plan_t :: struct {}

// Data type containing a set of virtual methods used for
// accessing various Unicode character properties.
//
// HarfBuzz provides a default function for each of the
// methods in #hb_unicode_funcs_t. Client programs can implement
// their own replacements for the individual Unicode functions, as
// needed, and replace the default by calling the setter for a
// method.
unicode_funcs_t :: struct {}

// Data structure for holding user-data keys.
user_data_key_t :: struct {
	unused: c.char,
}

// Data type for holding variation data. Registered OpenType
// variation-axis tags are listed in
// [OpenType Axis Tag Registry](https://docs.microsoft.com/en-us/typography/opentype/spec/dvaraxisreg).
variation_t :: struct {
	// The #hb_tag_t tag of the variation-axis name
	tag:   tag_t,
	// The value of the variation axis
	value: c.float,
}

var_int_t :: struct #raw_union {
	u32_: u32,
	i32_: i32,
	u16_: [2]u16,
	i16_: [2]i16,
	u8_:  [4]u8,
	i8_:  [4]i8,
}

var_num_t :: struct #raw_union {
	f:    c.float,
	u32_: u32,
	i32_: i32,
	u16_: [2]u16,
	i16_: [2]i16,
	u8_:  [4]u8,
	i8_:  [4]i8,
}

// Used when getting or setting AAT feature selectors. Indicates that
// there is no selector index corresponding to the selector of interest.
AAT_LAYOUT_NO_SELECTOR_INDEX :: 65535
// The default code point for replacing invalid characters in a given encoding.
// Set to U+FFFD REPLACEMENT CHARACTER.
BUFFER_REPLACEMENT_CODEPOINT_DEFAULT :: 65533
// Unused #hb_codepoint_t value.
CODEPOINT_INVALID :: 4294967295
// Special setting for #hb_feature_t.start to apply the feature from the start
// of the buffer.
FEATURE_GLOBAL_START :: 0
// Constant signifying that a font does not have any
// named-instance index set.  This is the default of
// a font.
FONT_NO_VAR_NAMED_INSTANCE :: 4294967295
// An unset #hb_language_t.
LANGUAGE_INVALID :: 0
// Special value for language index indicating default or unsupported language.
OT_LAYOUT_DEFAULT_LANGUAGE_INDEX :: 65535
// Special value for feature index indicating unsupported feature.
OT_LAYOUT_NO_FEATURE_INDEX :: 65535
// Special value for script index indicating unsupported script.
OT_LAYOUT_NO_SCRIPT_INDEX :: 65535
// Special value for variations index indicating unsupported variation.
OT_LAYOUT_NO_VARIATIONS_INDEX :: 4294967295
// Maximum number of OpenType tags that can correspond to a give #hb_language_t.
OT_MAX_TAGS_PER_LANGUAGE :: 3
// Maximum number of OpenType tags that can correspond to a give #hb_script_t.
OT_MAX_TAGS_PER_SCRIPT :: 3
// The serial number of the current internal buffer format.
//
// The serial number will increase when internal #hb_glyph_info_t and
// #hb_glyph_position_t members change their format.
OT_SHAPE_BUFFER_FORMAT_SERIAL :: 1
// Do not use.
OT_VAR_NO_AXIS_INDEX :: 4294967295
// [Tibetan]
UNICODE_COMBINING_CLASS_CCC133 :: 133
// Maximum valid Unicode code point.
UNICODE_MAX :: 1114111
// See Unicode 6.1 for details on the maximum decomposition length.
UNICODE_MAX_DECOMPOSITION_LEN :: 19
VERSION_MAJOR :: 14
VERSION_MICRO :: 1
VERSION_MINOR :: 3
VERSION_STRING :: "14.3.1"

foreign import lib {"system:harfbuzz-gobject", "system:harfbuzz"}

foreign lib {
	// Fetches the name identifier of the specified feature type in the face's `name` table.
	@(link_name = "hb_aat_layout_feature_type_get_name_id")
	aat_layout_feature_type_get_name_id :: proc(face: ^face_t, feature_type: aat_layout_feature_type_t) -> ot_name_id_t ---
	// Fetches a list of the selectors available for the specified feature in the given face.
	//
	// If upon return, @default_index is set to #HB_AAT_LAYOUT_NO_SELECTOR_INDEX, then
	// the feature type is non-exclusive.  Otherwise, @default_index is the index of
	// the selector that is selected by default.
	@(link_name = "hb_aat_layout_feature_type_get_selector_infos")
	aat_layout_feature_type_get_selector_infos :: proc(face: ^face_t, feature_type: aat_layout_feature_type_t, start_offset: c.uint, selector_count: ^c.uint, selectors: [^]aat_layout_feature_selector_info_t, default_index: ^c.uint) -> c.uint ---
	// Fetches a list of the AAT feature types included in the specified face.
	@(link_name = "hb_aat_layout_get_feature_types")
	aat_layout_get_feature_types :: proc(face: ^face_t, start_offset: c.uint, feature_count: ^c.uint, features: [^]aat_layout_feature_type_t) -> c.uint ---
	// Tests whether the specified face includes any positioning information
	// in the `kerx` table.
	//
	// <note>Note: does not examine the `GPOS` table.</note>
	@(link_name = "hb_aat_layout_has_positioning")
	aat_layout_has_positioning :: proc(face: ^face_t) -> bool_t ---
	// Tests whether the specified face includes any substitutions in the
	// `morx` or `mort` tables.
	//
	// <note>Note: does not examine the `GSUB` table.</note>
	@(link_name = "hb_aat_layout_has_substitution")
	aat_layout_has_substitution :: proc(face: ^face_t) -> bool_t ---
	// Tests whether the specified face includes any tracking information
	// in the `trak` table.
	@(link_name = "hb_aat_layout_has_tracking")
	aat_layout_has_tracking :: proc(face: ^face_t) -> bool_t ---
	// Makes a writable copy of @blob.
	// return transfer: full, nullable: false
	@(link_name = "hb_blob_copy_writable_or_fail")
	blob_copy_writable_or_fail :: proc(blob: ^blob_t) -> ^blob_t ---
	// Creates a new blob containing the data from the
	// specified binary font file.
	//
	// The filename is passed directly to the system on all platforms,
	// except on Windows, where the filename is interpreted as UTF-8.
	// Only if the filename is not valid UTF-8, it will be interpreted
	// according to the system codepage.
	// return transfer: full, nullable: false
	@(link_name = "hb_blob_create_from_file")
	blob_create_from_file :: proc(file_name: cstring) -> ^blob_t ---
	// Creates a new blob containing the data from the specified file.
	//
	// The filename is passed directly to the system on all platforms,
	// except on Windows, where the filename is interpreted as UTF-8.
	// Only if the filename is not valid UTF-8, it will be interpreted
	// according to the system codepage.
	// return transfer: full, nullable: false
	@(link_name = "hb_blob_create_from_file_or_fail")
	blob_create_from_file_or_fail :: proc(file_name: cstring) -> ^blob_t ---
	// Returns a blob that represents a range of bytes in @parent.  The new
	// blob is always created with #HB_MEMORY_MODE_READONLY, meaning that it
	// will never modify data in the parent blob.  The parent data is not
	// expected to be modified, and will result in undefined behavior if it
	// is.
	//
	// Makes @parent immutable.
	// return transfer: full, nullable: false
	@(link_name = "hb_blob_create_sub_blob")
	blob_create_sub_blob :: proc(parent: ^blob_t, offset: c.uint, length: c.uint) -> ^blob_t ---
	// Fetches the data from a blob.
	// return transfer: none, nullable: true
	@(link_name = "hb_blob_get_data")
	blob_get_data_c :: proc(blob: ^blob_t, length: ^c.uint) -> [^]cstring ---
	// Tries to make blob data writable (possibly copying it) and
	// return pointer to data.
	//
	// Fails if blob has been made immutable, or if memory allocation
	// fails.
	@(link_name = "hb_blob_get_data_writable")
	blob_get_data_writable_c :: proc(blob: ^blob_t, length: ^c.uint) -> [^]cstring ---
	// Returns the singleton empty blob.
	//
	// See TODO:link object types for more information.
	// return transfer: full, nullable: false
	@(link_name = "hb_blob_get_empty")
	blob_get_empty :: proc() -> ^blob_t ---
	// Fetches the length of a blob's data.
	@(link_name = "hb_blob_get_length")
	blob_get_length :: proc(blob: ^blob_t) -> c.uint ---
	// Tests whether a blob is immutable.
	@(link_name = "hb_blob_is_immutable")
	blob_is_immutable :: proc(blob: ^blob_t) -> bool_t ---
	// Makes a blob immutable.
	@(link_name = "hb_blob_make_immutable")
	blob_make_immutable :: proc(blob: ^blob_t) ---
	// Appends a character with the Unicode value of @codepoint to @buffer, and
	// gives it the initial cluster value of @cluster. Clusters can be any thing
	// the client wants, they are usually used to refer to the index of the
	// character in the input text stream and are output in
	// #hb_glyph_info_t.cluster field.
	//
	// This function does not check the validity of @codepoint, it is up to the
	// caller to ensure it is a valid Unicode code point.
	@(link_name = "hb_buffer_add")
	buffer_add :: proc(buffer: ^buffer_t, codepoint: codepoint_t, cluster: c.uint) ---
	// Appends characters from @text array to @buffer. The @item_offset is the
	// position of the first character from @text that will be appended, and
	// @item_length is the number of character. When shaping part of a larger text
	// (e.g. a run of text from a paragraph), instead of passing just the substring
	// corresponding to the run, it is preferable to pass the whole
	// paragraph and specify the run start and length as @item_offset and
	// @item_length, respectively, to give HarfBuzz the full context to be able,
	// for example, to do cross-run Arabic shaping or properly handle combining
	// marks at stat of run.
	//
	// This function does not check the validity of @text, it is up to the caller
	// to ensure it contains a valid Unicode scalar values.  In contrast,
	// hb_buffer_add_utf32() can be used that takes similar input but performs
	// sanity-check on the input.
	@(link_name = "hb_buffer_add_codepoints")
	buffer_add_codepoints_c :: proc(buffer: ^buffer_t, text: [^]codepoint_t, text_length: c.int, item_offset: c.uint, item_length: c.int) ---
	// Similar to hb_buffer_add_codepoints(), but allows only access to first 256
	// Unicode code points that can fit in 8-bit strings.
	//
	// <note>Has nothing to do with non-Unicode Latin-1 encoding.</note>
	@(link_name = "hb_buffer_add_latin1")
	buffer_add_latin1_c :: proc(buffer: ^buffer_t, text: [^]u8, text_length: c.int, item_offset: c.uint, item_length: c.int) ---
	// See hb_buffer_add_codepoints().
	//
	// Replaces invalid UTF-16 characters with the @buffer replacement code point,
	// see hb_buffer_set_replacement_codepoint().
	@(link_name = "hb_buffer_add_utf16")
	buffer_add_utf16_c :: proc(buffer: ^buffer_t, text: [^]u16, text_length: c.int, item_offset: c.uint, item_length: c.int) ---
	// See hb_buffer_add_codepoints().
	//
	// Replaces invalid UTF-32 characters with the @buffer replacement code point,
	// see hb_buffer_set_replacement_codepoint().
	@(link_name = "hb_buffer_add_utf32")
	buffer_add_utf32_c :: proc(buffer: ^buffer_t, text: [^]u32, text_length: c.int, item_offset: c.uint, item_length: c.int) ---
	// See hb_buffer_add_codepoints().
	//
	// Replaces invalid UTF-8 characters with the @buffer replacement code point,
	// see hb_buffer_set_replacement_codepoint().
	@(link_name = "hb_buffer_add_utf8")
	buffer_add_utf8_c :: proc(buffer: ^buffer_t, text: [^]u8, text_length: c.int, item_offset: c.uint, item_length: c.int) ---
	// Check if allocating memory for the buffer succeeded.
	@(link_name = "hb_buffer_allocation_successful")
	buffer_allocation_successful :: proc(buffer: ^buffer_t) -> bool_t ---
	// Append (part of) contents of another buffer to this buffer.
	@(link_name = "hb_buffer_append")
	buffer_append :: proc(buffer: ^buffer_t, source: ^buffer_t, start: c.uint, end: c.uint) ---
	// Called by a message callback after modifying buffer glyph indices,
	// to update internal caches.
	//
	// If not called from inside a message callback, does nothing.
	@(link_name = "hb_buffer_changed")
	buffer_changed :: proc(buffer: ^buffer_t) ---
	// Similar to hb_buffer_reset(), but does not clear the Unicode functions and
	// the replacement code point.
	@(link_name = "hb_buffer_clear_contents")
	buffer_clear_contents :: proc(buffer: ^buffer_t) ---
	// Creates a new #hb_buffer_t with all properties to defaults.
	// return transfer: full, nullable: false
	@(link_name = "hb_buffer_create")
	buffer_create :: proc() -> ^buffer_t ---
	// Creates a new #hb_buffer_t, similar to hb_buffer_create(). The only
	// difference is that the buffer is configured similarly to @src.
	// return transfer: full, nullable: false
	@(link_name = "hb_buffer_create_similar")
	buffer_create_similar :: proc(src: ^buffer_t) -> ^buffer_t ---
	// Deserializes glyphs @buffer from textual representation in the format
	// produced by hb_buffer_serialize_glyphs().
	@(link_name = "hb_buffer_deserialize_glyphs")
	buffer_deserialize_glyphs_c :: proc(buffer: ^buffer_t, buf: [^]cstring, buf_len: c.int, end_ptr: ^cstring, font: ^font_t, format: buffer_serialize_format_t) -> bool_t ---
	// Deserializes Unicode @buffer from textual representation in the format
	// produced by hb_buffer_serialize_unicode().
	@(link_name = "hb_buffer_deserialize_unicode")
	buffer_deserialize_unicode_c :: proc(buffer: ^buffer_t, buf: [^]cstring, buf_len: c.int, end_ptr: ^cstring, format: buffer_serialize_format_t) -> bool_t ---
	// If dottedcircle_glyph is (hb_codepoint_t) -1 then #HB_BUFFER_DIFF_FLAG_DOTTED_CIRCLE_PRESENT
	// and #HB_BUFFER_DIFF_FLAG_NOTDEF_PRESENT are never returned.  This should be used by most
	// callers if just comparing two buffers is needed.
	@(link_name = "hb_buffer_diff")
	buffer_diff :: proc(buffer: ^buffer_t, reference: ^buffer_t, dottedcircle_glyph: codepoint_t, position_fuzz: c.uint) -> buffer_diff_flags_t ---
	// Fetches the cluster level of a buffer. The #hb_buffer_cluster_level_t
	// dictates one aspect of how HarfBuzz will treat non-base characters
	// during shaping.
	@(link_name = "hb_buffer_get_cluster_level")
	buffer_get_cluster_level :: proc(buffer: ^buffer_t) -> buffer_cluster_level_t ---
	// Fetches the type of @buffer contents. Buffers are either empty, contain
	// characters (before shaping), or contain glyphs (the result of shaping).
	@(link_name = "hb_buffer_get_content_type")
	buffer_get_content_type :: proc(buffer: ^buffer_t) -> buffer_content_type_t ---
	// See hb_buffer_set_direction()
	@(link_name = "hb_buffer_get_direction")
	buffer_get_direction :: proc(buffer: ^buffer_t) -> direction_t ---
	// Fetches an empty #hb_buffer_t.
	// return transfer: full, nullable: false
	@(link_name = "hb_buffer_get_empty")
	buffer_get_empty :: proc() -> ^buffer_t ---
	// Fetches the #hb_buffer_flags_t of @buffer.
	@(link_name = "hb_buffer_get_flags")
	buffer_get_flags :: proc(buffer: ^buffer_t) -> buffer_flags_t ---
	// Returns @buffer glyph information array.  Returned pointer
	// is valid as long as @buffer contents are not modified.
	@(link_name = "hb_buffer_get_glyph_infos")
	buffer_get_glyph_infos_c :: proc(buffer: ^buffer_t, length: ^c.uint) -> [^]glyph_info_t ---
	// Returns @buffer glyph position array.  Returned pointer
	// is valid as long as @buffer contents are not modified.
	//
	// If buffer did not have positions before, the positions will be
	// initialized to zeros, unless this function is called from
	// within a buffer message callback (see hb_buffer_set_message_func()),
	// in which case `NULL` is returned.
	@(link_name = "hb_buffer_get_glyph_positions")
	buffer_get_glyph_positions_c :: proc(buffer: ^buffer_t, length: ^c.uint) -> [^]glyph_position_t ---
	// See hb_buffer_set_invisible_glyph().
	@(link_name = "hb_buffer_get_invisible_glyph")
	buffer_get_invisible_glyph :: proc(buffer: ^buffer_t) -> codepoint_t ---
	// See hb_buffer_set_language().
	@(link_name = "hb_buffer_get_language")
	buffer_get_language :: proc(buffer: ^buffer_t) -> language_t ---
	// Returns the number of items in the buffer.
	@(link_name = "hb_buffer_get_length")
	buffer_get_length :: proc(buffer: ^buffer_t) -> c.uint ---
	// See hb_buffer_set_not_found_glyph().
	@(link_name = "hb_buffer_get_not_found_glyph")
	buffer_get_not_found_glyph :: proc(buffer: ^buffer_t) -> codepoint_t ---
	// See hb_buffer_set_not_found_variation_selector_glyph().
	@(link_name = "hb_buffer_get_not_found_variation_selector_glyph")
	buffer_get_not_found_variation_selector_glyph :: proc(buffer: ^buffer_t) -> codepoint_t ---
	// See hb_buffer_set_random_state().
	@(link_name = "hb_buffer_get_random_state")
	buffer_get_random_state :: proc(buffer: ^buffer_t) -> c.uint ---
	// Fetches the #hb_codepoint_t that replaces invalid entries for a given encoding
	// when adding text to @buffer.
	@(link_name = "hb_buffer_get_replacement_codepoint")
	buffer_get_replacement_codepoint :: proc(buffer: ^buffer_t) -> codepoint_t ---
	// Fetches the script of @buffer.
	@(link_name = "hb_buffer_get_script")
	buffer_get_script :: proc(buffer: ^buffer_t) -> script_t ---
	// Sets @props to the #hb_segment_properties_t of @buffer.
	@(link_name = "hb_buffer_get_segment_properties")
	buffer_get_segment_properties_c :: proc(buffer: ^buffer_t, props: ^segment_properties_t) ---
	// Fetches the Unicode-functions structure of a buffer.
	// return transfer: full, nullable: false
	@(link_name = "hb_buffer_get_unicode_funcs")
	buffer_get_unicode_funcs :: proc(buffer: ^buffer_t) -> ^unicode_funcs_t ---
	// Sets unset buffer segment properties based on buffer Unicode
	// contents.  If buffer is not empty, it must have content type
	// #HB_BUFFER_CONTENT_TYPE_UNICODE.
	//
	// If buffer script is not set (ie. is #HB_SCRIPT_INVALID), it
	// will be set to the Unicode script of the first character in
	// the buffer that has a script other than #HB_SCRIPT_COMMON,
	// #HB_SCRIPT_INHERITED, and #HB_SCRIPT_UNKNOWN.
	//
	// Next, if buffer direction is not set (ie. is #HB_DIRECTION_INVALID),
	// it will be set to the natural horizontal direction of the
	// buffer script as returned by hb_script_get_horizontal_direction().
	// If hb_script_get_horizontal_direction() returns #HB_DIRECTION_INVALID,
	// then #HB_DIRECTION_LTR is used.
	//
	// Finally, if buffer language is not set (ie. is #HB_LANGUAGE_INVALID),
	// it will be set to the process's default language as returned by
	// hb_language_get_default().  This may change in the future by
	// taking buffer script into consideration when choosing a language.
	// Note that hb_language_get_default() is NOT threadsafe the first time
	// it is called.  See documentation for that function for details.
	@(link_name = "hb_buffer_guess_segment_properties")
	buffer_guess_segment_properties :: proc(buffer: ^buffer_t) ---
	// Returns whether @buffer has glyph position data.
	// A buffer gains position data when hb_buffer_get_glyph_positions() is called on it,
	// and cleared of position data when hb_buffer_clear_contents() is called.
	@(link_name = "hb_buffer_has_positions")
	buffer_has_positions :: proc(buffer: ^buffer_t) -> bool_t ---
	// Reorders a glyph buffer to have canonical in-cluster glyph order / position.
	// The resulting clusters should behave identical to pre-reordering clusters.
	//
	// <note>This has nothing to do with Unicode normalization.</note>
	@(link_name = "hb_buffer_normalize_glyphs")
	buffer_normalize_glyphs :: proc(buffer: ^buffer_t) ---
	// Pre allocates memory for @buffer to fit at least @size number of items.
	@(link_name = "hb_buffer_pre_allocate")
	buffer_pre_allocate :: proc(buffer: ^buffer_t, size: c.uint) -> bool_t ---
	// Resets the buffer to its initial status, as if it was just newly created
	// with hb_buffer_create().
	@(link_name = "hb_buffer_reset")
	buffer_reset :: proc(buffer: ^buffer_t) ---
	// Reverses buffer contents.
	@(link_name = "hb_buffer_reverse")
	buffer_reverse :: proc(buffer: ^buffer_t) ---
	// Reverses buffer clusters.  That is, the buffer contents are
	// reversed, then each cluster (consecutive items having the
	// same cluster number) are reversed again.
	@(link_name = "hb_buffer_reverse_clusters")
	buffer_reverse_clusters :: proc(buffer: ^buffer_t) ---
	// Reverses buffer contents between @start and @end.
	@(link_name = "hb_buffer_reverse_range")
	buffer_reverse_range :: proc(buffer: ^buffer_t, start: c.uint, end: c.uint) ---
	// Serializes @buffer into a textual representation of its content, whether
	// Unicode codepoints or glyph identifiers and positioning information. This is
	// useful for showing the contents of the buffer, for example during debugging.
	// See the documentation of hb_buffer_serialize_unicode() and
	// hb_buffer_serialize_glyphs() for a description of the output format.
	@(link_name = "hb_buffer_serialize")
	buffer_serialize :: proc(buffer: ^buffer_t, start: c.uint, end: c.uint, buf: [^]u8, buf_size: ^c.uint, buf_consumed: ^c.uint, font: ^font_t, format: buffer_serialize_format_t, flags: buffer_serialize_flags_t) -> c.uint ---
	// Parses a string into an #hb_buffer_serialize_format_t. Does not check if
	// @str is a valid buffer serialization format, use
	// hb_buffer_serialize_list_formats() to get the list of supported formats.
	@(link_name = "hb_buffer_serialize_format_from_string")
	buffer_serialize_format_from_string_c :: proc(str: [^]u8, len_: c.int) -> buffer_serialize_format_t ---
	// Converts @format to the string corresponding it, or `NULL` if it is not a valid
	// #hb_buffer_serialize_format_t.
	@(link_name = "hb_buffer_serialize_format_to_string")
	buffer_serialize_format_to_string :: proc(format: buffer_serialize_format_t) -> cstring ---
	// Serializes @buffer into a textual representation of its glyph content,
	// useful for showing the contents of the buffer, for example during debugging.
	// There are currently two supported serialization formats:
	//
	// ## text
	// A human-readable, plain text format.
	// The serialized glyphs will look something like:
	//
	// |[<!-- language="plain" -->
	// [uni0651=0@518,0+0|uni0628=0+1897]
	// ]|
	//
	// - The serialized glyphs are delimited with `[` and `]`.
	// - Glyphs are separated with `|`
	// - Each glyph starts with glyph name, or glyph index if
	//   #HB_BUFFER_SERIALIZE_FLAG_NO_GLYPH_NAMES flag is set. Then,
	//   - If #HB_BUFFER_SERIALIZE_FLAG_NO_CLUSTERS is not set, `=` then #hb_glyph_info_t.cluster.
	//   - If #HB_BUFFER_SERIALIZE_FLAG_NO_POSITIONS is not set, the #hb_glyph_position_t in the format:
	//     - If #hb_glyph_position_t.x_offset and #hb_glyph_position_t.y_offset are not both 0, `@x_offset,y_offset`. Then,
	//     - `+x_advance`, then `,y_advance` if #hb_glyph_position_t.y_advance is not 0. Then,
	//   - If #HB_BUFFER_SERIALIZE_FLAG_GLYPH_EXTENTS is set, the #hb_glyph_extents_t in the format `<x_bearing,y_bearing,width,height>`
	//
	// ## json
	// A machine-readable, structured format.
	// The serialized glyphs will look something like:
	//
	// |[<!-- language="plain" -->
	// [{"g":"uni0651","cl":0,"dx":518,"dy":0,"ax":0,"ay":0},
	//  {"g":"uni0628","cl":0,"dx":0,"dy":0,"ax":1897,"ay":0}]
	// ]|
	//
	// Each glyph is a JSON object, with the following properties:
	// - `g`: the glyph name or glyph index if
	//   #HB_BUFFER_SERIALIZE_FLAG_NO_GLYPH_NAMES flag is set.
	// - `cl`: #hb_glyph_info_t.cluster if
	//   #HB_BUFFER_SERIALIZE_FLAG_NO_CLUSTERS is not set.
	// - `dx`,`dy`,`ax`,`ay`: #hb_glyph_position_t.x_offset, #hb_glyph_position_t.y_offset,
	//    #hb_glyph_position_t.x_advance and #hb_glyph_position_t.y_advance
	//    respectively, if #HB_BUFFER_SERIALIZE_FLAG_NO_POSITIONS is not set.
	// - `xb`,`yb`,`w`,`h`: #hb_glyph_extents_t.x_bearing, #hb_glyph_extents_t.y_bearing,
	//    #hb_glyph_extents_t.width and #hb_glyph_extents_t.height respectively if
	//    #HB_BUFFER_SERIALIZE_FLAG_GLYPH_EXTENTS is set.
	@(link_name = "hb_buffer_serialize_glyphs")
	buffer_serialize_glyphs :: proc(buffer: ^buffer_t, start: c.uint, end: c.uint, buf: [^]u8, buf_size: ^c.uint, buf_consumed: ^c.uint, font: ^font_t, format: buffer_serialize_format_t, flags: buffer_serialize_flags_t) -> c.uint ---
	// Returns a list of supported buffer serialization formats.
	@(link_name = "hb_buffer_serialize_list_formats")
	buffer_serialize_list_formats :: proc() -> [^]cstring ---
	// Serializes @buffer into a textual representation of its content,
	// when the buffer contains Unicode codepoints (i.e., before shaping). This is
	// useful for showing the contents of the buffer, for example during debugging.
	// There are currently two supported serialization formats:
	//
	// ## text
	// A human-readable, plain text format.
	// The serialized codepoints will look something like:
	//
	// |[<!-- language="plain" -->
	//  <U+0651=0|U+0628=1>
	// ]|
	//
	// - Glyphs are separated with `|`
	// - Unicode codepoints are expressed as zero-padded four (or more)
	//   digit hexadecimal numbers preceded by `U+`
	// - If #HB_BUFFER_SERIALIZE_FLAG_NO_CLUSTERS is not set, the cluster
	//   will be indicated with a `=` then #hb_glyph_info_t.cluster.
	//
	// ## json
	// A machine-readable, structured format.
	// The serialized codepoints will be a list of objects with the following
	// properties:
	// - `u`: the Unicode codepoint as a decimal integer
	// - `cl`: #hb_glyph_info_t.cluster if
	//   #HB_BUFFER_SERIALIZE_FLAG_NO_CLUSTERS is not set.
	//
	// For example:
	//
	// |[<!-- language="plain" -->
	// [{u:1617,cl:0},{u:1576,cl:1}]
	// ]|
	@(link_name = "hb_buffer_serialize_unicode")
	buffer_serialize_unicode :: proc(buffer: ^buffer_t, start: c.uint, end: c.uint, buf: [^]u8, buf_size: ^c.uint, buf_consumed: ^c.uint, format: buffer_serialize_format_t, flags: buffer_serialize_flags_t) -> c.uint ---
	// Sets the cluster level of a buffer. The #hb_buffer_cluster_level_t
	// dictates one aspect of how HarfBuzz will treat non-base characters
	// during shaping.
	@(link_name = "hb_buffer_set_cluster_level")
	buffer_set_cluster_level :: proc(buffer: ^buffer_t, cluster_level: buffer_cluster_level_t) ---
	// Sets the type of @buffer contents. Buffers are either empty, contain
	// characters (before shaping), or contain glyphs (the result of shaping).
	//
	// You rarely need to call this function, since a number of other
	// functions transition the content type for you. Namely:
	//
	// - A newly created buffer starts with content type
	//   %HB_BUFFER_CONTENT_TYPE_INVALID. Calling hb_buffer_reset(),
	//   hb_buffer_clear_contents(), as well as calling hb_buffer_set_length()
	//   with an argument of zero all set the buffer content type to invalid
	//   as well.
	//
	// - Calling hb_buffer_add_utf8(), hb_buffer_add_utf16(),
	//   hb_buffer_add_utf32(), hb_buffer_add_codepoints() and
	//   hb_buffer_add_latin1() expect that buffer is either empty and
	//   have a content type of invalid, or that buffer content type is
	//   %HB_BUFFER_CONTENT_TYPE_UNICODE, and they also set the content
	//   type to Unicode if they added anything to an empty buffer.
	//
	// - Finally hb_shape() and hb_shape_full() expect that the buffer
	//   is either empty and have content type of invalid, or that buffer
	//   content type is %HB_BUFFER_CONTENT_TYPE_UNICODE, and upon
	//   success they set the buffer content type to
	//   %HB_BUFFER_CONTENT_TYPE_GLYPHS.
	//
	// The above transitions are designed such that one can use a buffer
	// in a loop of "reset : add-text : shape" without needing to ever
	// modify the content type manually.
	@(link_name = "hb_buffer_set_content_type")
	buffer_set_content_type :: proc(buffer: ^buffer_t, content_type: buffer_content_type_t) ---
	// Set the text flow direction of the buffer. No shaping can happen without
	// setting @buffer direction, and it controls the visual direction for the
	// output glyphs; for RTL direction the glyphs will be reversed. Many layout
	// features depend on the proper setting of the direction, for example,
	// reversing RTL text before shaping, then shaping with LTR direction is not
	// the same as keeping the text in logical order and shaping with RTL
	// direction.
	@(link_name = "hb_buffer_set_direction")
	buffer_set_direction :: proc(buffer: ^buffer_t, direction: direction_t) ---
	// Sets @buffer flags to @flags. See #hb_buffer_flags_t.
	@(link_name = "hb_buffer_set_flags")
	buffer_set_flags :: proc(buffer: ^buffer_t, flags: buffer_flags_t) ---
	// Sets the #hb_codepoint_t that replaces invisible characters in
	// the shaping result.  If set to zero (default), the glyph for the
	// U+0020 SPACE character is used.  Otherwise, this value is used
	// verbatim.
	@(link_name = "hb_buffer_set_invisible_glyph")
	buffer_set_invisible_glyph :: proc(buffer: ^buffer_t, invisible: codepoint_t) ---
	// Sets the language of @buffer to @language.
	//
	// Languages are crucial for selecting which OpenType feature to apply to the
	// buffer which can result in applying language-specific behaviour. Languages
	// are orthogonal to the scripts, and though they are related, they are
	// different concepts and should not be confused with each other.
	//
	// Use hb_language_from_string() to convert from BCP 47 language tags to
	// #hb_language_t.
	@(link_name = "hb_buffer_set_language")
	buffer_set_language :: proc(buffer: ^buffer_t, language: language_t) ---
	// Similar to hb_buffer_pre_allocate(), but clears any new items added at the
	// end.
	@(link_name = "hb_buffer_set_length")
	buffer_set_length :: proc(buffer: ^buffer_t, length: c.uint) -> bool_t ---
	// Sets the implementation function for #hb_buffer_message_func_t.
	@(link_name = "hb_buffer_set_message_func")
	buffer_set_message_func :: proc(buffer: ^buffer_t, func: buffer_message_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the #hb_codepoint_t that replaces characters not found in
	// the font during shaping.
	//
	// The not-found glyph defaults to zero, sometimes known as the
	// ".notdef" glyph.  This API allows for differentiating the two.
	@(link_name = "hb_buffer_set_not_found_glyph")
	buffer_set_not_found_glyph :: proc(buffer: ^buffer_t, not_found: codepoint_t) ---
	// Sets the #hb_codepoint_t that replaces variation-selector characters not resolved
	// in the font during shaping.
	//
	// The not-found-variation-selector glyph defaults to #HB_CODEPOINT_INVALID,
	// in which case an unresolved variation-selector will be removed from the glyph
	// string during shaping. This API allows for changing that and retaining a glyph,
	// such that the situation can be detected by the client and handled accordingly
	// (e.g. by using a different font).
	@(link_name = "hb_buffer_set_not_found_variation_selector_glyph")
	buffer_set_not_found_variation_selector_glyph :: proc(buffer: ^buffer_t, not_found_variation_selector: codepoint_t) ---
	// Sets the random state of the buffer. The state changes
	// every time a glyph uses randomness (eg. the `rand`
	// OpenType feature). This function together with
	// hb_buffer_get_random_state() allow for transferring
	// the current random state to a subsequent buffer, to
	// get better randomness distribution.
	//
	// Defaults to 1 and when buffer contents are cleared.
	// A value of 0 disables randomness during shaping.
	@(link_name = "hb_buffer_set_random_state")
	buffer_set_random_state :: proc(buffer: ^buffer_t, state: c.uint) ---
	// Sets the #hb_codepoint_t that replaces invalid entries for a given encoding
	// when adding text to @buffer.
	//
	// Default is #HB_BUFFER_REPLACEMENT_CODEPOINT_DEFAULT.
	@(link_name = "hb_buffer_set_replacement_codepoint")
	buffer_set_replacement_codepoint :: proc(buffer: ^buffer_t, replacement: codepoint_t) ---
	// Sets the script of @buffer to @script.
	//
	// Script is crucial for choosing the proper shaping behaviour for scripts that
	// require it (e.g. Arabic) and the which OpenType features defined in the font
	// to be applied.
	//
	// You can pass one of the predefined #hb_script_t values, or use
	// hb_script_from_string() or hb_script_from_iso15924_tag() to get the
	// corresponding script from an ISO 15924 script tag.
	@(link_name = "hb_buffer_set_script")
	buffer_set_script :: proc(buffer: ^buffer_t, script: script_t) ---
	// Sets the segment properties of the buffer, a shortcut for calling
	// hb_buffer_set_direction(), hb_buffer_set_script() and
	// hb_buffer_set_language() individually.
	@(link_name = "hb_buffer_set_segment_properties")
	buffer_set_segment_properties :: proc(buffer: ^buffer_t, props: ^segment_properties_t) ---
	// Sets the Unicode-functions structure of a buffer to
	// @unicode_funcs.
	@(link_name = "hb_buffer_set_unicode_funcs")
	buffer_set_unicode_funcs :: proc(buffer: ^buffer_t, unicode_funcs: ^unicode_funcs_t) ---
	// Allocates @nmemb elements of @size bytes each, initialized to zero,
	// using the allocator set at compile-time. Typically just calloc().
	// return transfer: none, nullable: true
	@(link_name = "hb_calloc")
	calloc :: proc(nmemb: c.size_t, size: c.size_t) -> ^rawptr ---
	// Fetches the alpha channel of the given @color.
	@(link_name = "hb_color_get_alpha")
	color_get_alpha :: proc(color: color_t) -> u8 ---
	// Fetches the blue channel of the given @color.
	@(link_name = "hb_color_get_blue")
	color_get_blue :: proc(color: color_t) -> u8 ---
	// Fetches the green channel of the given @color.
	@(link_name = "hb_color_get_green")
	color_get_green :: proc(color: color_t) -> u8 ---
	// Fetches the red channel of the given @color.
	@(link_name = "hb_color_get_red")
	color_get_red :: proc(color: color_t) -> u8 ---
	// Fetches a list of color stops from the given color line object.
	//
	// Note that due to variations being applied, the returned color stops
	// may be out of order. It is the callers responsibility to ensure that
	// color stops are sorted by their offset before they are used.
	@(link_name = "hb_color_line_get_color_stops")
	color_line_get_color_stops :: proc(color_line: ^color_line_t, start: c.uint, count: ^c.uint, color_stops: [^]color_stop_t) -> c.uint ---
	// Fetches the extend mode of the color line object.
	@(link_name = "hb_color_line_get_extend")
	color_line_get_extend :: proc(color_line: ^color_line_t) -> paint_extend_t ---
	// Converts a string to an #hb_direction_t.
	//
	// Matching is loose and applies only to the first letter. For
	// examples, "LTR" and "left-to-right" will both return #HB_DIRECTION_LTR.
	//
	// Unmatched strings will return #HB_DIRECTION_INVALID.
	@(link_name = "hb_direction_from_string")
	direction_from_string_c :: proc(str: [^]u8, len_: c.int) -> direction_t ---
	// Converts an #hb_direction_t to a string.
	@(link_name = "hb_direction_to_string")
	direction_to_string :: proc(direction: direction_t) -> cstring ---
	// Emits a circle approximated by four cubic Bezier curves.  If
	// @stroke_width is a finite positive value, the circle is
	// rendered as an outlined ring of that thickness centered on
	// the nominal radius; if @stroke_width is `NaN`, the circle is
	// rendered as a filled disc.
	@(link_name = "hb_draw_circle")
	draw_circle :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, cx: c.float, cy: c.float, r: c.float, stroke_width: c.float) ---
	// Perform a "close-path" draw operation.
	@(link_name = "hb_draw_close_path")
	draw_close_path :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t) ---
	// Perform a "cubic-to" draw operation.
	@(link_name = "hb_draw_cubic_to")
	draw_cubic_to :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, control1_x: c.float, control1_y: c.float, control2_x: c.float, control2_y: c.float, to_x: c.float, to_y: c.float) ---
	// Creates a new draw callbacks object.
	// return transfer: full, nullable: false
	@(link_name = "hb_draw_funcs_create")
	draw_funcs_create :: proc() -> ^draw_funcs_t ---
	// Fetches the singleton empty draw-functions structure.
	// return transfer: full, nullable: false
	@(link_name = "hb_draw_funcs_get_empty")
	draw_funcs_get_empty :: proc() -> ^draw_funcs_t ---
	// Checks whether @dfuncs is immutable.
	@(link_name = "hb_draw_funcs_is_immutable")
	draw_funcs_is_immutable :: proc(dfuncs: ^draw_funcs_t) -> bool_t ---
	// Makes @dfuncs object immutable.
	@(link_name = "hb_draw_funcs_make_immutable")
	draw_funcs_make_immutable :: proc(dfuncs: ^draw_funcs_t) ---
	// Sets close-path callback to the draw functions object.
	@(link_name = "hb_draw_funcs_set_close_path_func")
	draw_funcs_set_close_path_func :: proc(dfuncs: ^draw_funcs_t, func: draw_close_path_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets cubic-to callback to the draw functions object.
	@(link_name = "hb_draw_funcs_set_cubic_to_func")
	draw_funcs_set_cubic_to_func :: proc(dfuncs: ^draw_funcs_t, func: draw_cubic_to_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets line-to callback to the draw functions object.
	@(link_name = "hb_draw_funcs_set_line_to_func")
	draw_funcs_set_line_to_func :: proc(dfuncs: ^draw_funcs_t, func: draw_line_to_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets move-to callback to the draw functions object.
	@(link_name = "hb_draw_funcs_set_move_to_func")
	draw_funcs_set_move_to_func :: proc(dfuncs: ^draw_funcs_t, func: draw_move_to_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets quadratic-to callback to the draw functions object.
	@(link_name = "hb_draw_funcs_set_quadratic_to_func")
	draw_funcs_set_quadratic_to_func :: proc(dfuncs: ^draw_funcs_t, func: draw_quadratic_to_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Emits a tapered line segment as a filled trapezoid.  @w0 and
	// @w1 are the full stroke widths at the start and end points
	// respectively; they may differ for a tapered stroke or match
	// for a uniform one.  Pass `NaN` for @w1 to use @w0 (uniform
	// stroke) without repeating the value.
	//
	// With #HB_DRAW_LINE_CAP_SQUARE each endpoint is extended along
	// the line direction by half its local stroke width, so four
	// `hb_draw_line()` calls form a closed rectangle without gaps
	// at the corners.
	@(link_name = "hb_draw_line")
	draw_line :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, x0: c.float, y0: c.float, w0: c.float, x1: c.float, y1: c.float, w1: c.float, cap_: draw_line_cap_t) ---
	// Perform a "line-to" draw operation.
	@(link_name = "hb_draw_line_to")
	draw_line_to :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, to_x: c.float, to_y: c.float) ---
	// Perform a "move-to" draw operation.
	@(link_name = "hb_draw_move_to")
	draw_move_to :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, to_x: c.float, to_y: c.float) ---
	// Perform a "quadratic-to" draw operation.
	@(link_name = "hb_draw_quadratic_to")
	draw_quadratic_to :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, control_x: c.float, control_y: c.float, to_x: c.float, to_y: c.float) ---
	// Emits an axis-aligned rectangle.  If @stroke_width is a finite
	// positive value, the rectangle is rendered as an outlined ring
	// of that thickness centered on the edges; if @stroke_width is
	// `NaN`, the rectangle is rendered filled.
	//
	// Note: stroked rectangles produce a bounding box covering the
	// full outer rectangle, so if the pen is a GPU fragment-shader
	// backend, the shader runs for every interior pixel even though
	// only the outline contributes coverage.  For very thin
	// outlines where the interior is much larger than the stroke,
	// emitting four hb_draw_line() segments (one per edge) is
	// considerably cheaper per frame.
	@(link_name = "hb_draw_rectangle")
	draw_rectangle :: proc(dfuncs: ^draw_funcs_t, draw_data: ^rawptr, st: ^draw_state_t, x: c.float, y: c.float, w: c.float, h: c.float, stroke_width: c.float) ---
	// Add table for @tag with data provided by @blob to the face.  @face must
	// be created using hb_face_builder_create().
	@(link_name = "hb_face_builder_add_table")
	face_builder_add_table :: proc(face: ^face_t, tag: tag_t, blob: ^blob_t) -> bool_t ---
	// Creates a #hb_face_t that can be used with hb_face_builder_add_table().
	// After tables are added to the face, it can be compiled to a binary
	// font file by calling hb_face_reference_blob().
	// return transfer: full, nullable: false
	@(link_name = "hb_face_builder_create")
	face_builder_create :: proc() -> ^face_t ---
	// Set the ordering of tables for serialization. Any tables not
	// specified in the tags list will be ordered after the tables in
	// tags, ordered by the default sort ordering.
	@(link_name = "hb_face_builder_sort_tables")
	face_builder_sort_tables :: proc(face: ^face_t, tags: [^]tag_t) ---
	// Collects the mapping from Unicode characters to nominal glyphs of the @face,
	// and optionally all of the Unicode characters covered by @face.
	@(link_name = "hb_face_collect_nominal_glyph_mapping")
	face_collect_nominal_glyph_mapping_c :: proc(face: ^face_t, mapping: ^map_t, unicodes: ^set_t) ---
	// Collects all of the Unicode characters covered by @face and adds
	// them to the #hb_set_t set @out.
	@(link_name = "hb_face_collect_unicodes")
	face_collect_unicodes_c :: proc(face: ^face_t, out: ^set_t) ---
	// Collects all Unicode "Variation Selector" characters covered by @face and adds
	// them to the #hb_set_t set @out.
	@(link_name = "hb_face_collect_variation_selectors")
	face_collect_variation_selectors_c :: proc(face: ^face_t, out: ^set_t) ---
	// Collects all Unicode characters for @variation_selector covered by @face and adds
	// them to the #hb_set_t set @out.
	@(link_name = "hb_face_collect_variation_unicodes")
	face_collect_variation_unicodes_c :: proc(face: ^face_t, variation_selector: codepoint_t, out: ^set_t) ---
	// Fetches the number of faces in a blob.
	@(link_name = "hb_face_count")
	face_count :: proc(blob: ^blob_t) -> c.uint ---
	// Constructs a new face object from the specified blob and
	// a face index into that blob.
	//
	// The face index is used for blobs of file formats such as TTC and
	// DFont that can contain more than one face.  Face indices within
	// such collections are zero-based.
	//
	// <note>Note: If the blob font format is not a collection, @index
	// is ignored.  Otherwise, only the lower 16-bits of @index are used.
	// The unmodified @index can be accessed via hb_face_get_index().</note>
	//
	// <note>Note: The high 16-bits of @index, if non-zero, are used by
	// hb_font_create() to load named-instances in variable fonts.  See
	// hb_font_create() for details.</note>
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create")
	face_create :: proc(blob: ^blob_t, index: c.uint) -> ^face_t ---
	// Variant of hb_face_create(), built for those cases where it is more
	// convenient to provide data for individual tables instead of the whole font
	// data. With the caveat that hb_face_get_table_tags() would not work
	// with faces created this way. You can address that by calling the
	// hb_face_set_get_table_tags_func() function and setting the appropriate callback.
	//
	// Creates a new face object from the specified @user_data and @reference_table_func,
	// with the @destroy callback.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create_for_tables")
	face_create_for_tables :: proc(reference_table_func: reference_table_func_t, user_data: ^rawptr, destroy: destroy_func_t) -> ^face_t ---
	// A thin wrapper around hb_blob_create_from_file_or_fail()
	// followed by hb_face_create_or_fail().
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create_from_file_or_fail")
	face_create_from_file_or_fail :: proc(file_name: cstring, index: c.uint) -> ^face_t ---
	// A thin wrapper around the face loader functions registered with HarfBuzz.
	// If @loader_name is `NULL` or the empty string, the first available loader
	// is used.
	//
	// For example, the FreeType ("ft") loader might be able to load
	// WOFF and WOFF2 files if FreeType is built with those features,
	// whereas the OpenType ("ot") loader will not.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create_from_file_or_fail_using")
	face_create_from_file_or_fail_using :: proc(file_name: cstring, index: c.uint, loader_name: cstring) -> ^face_t ---
	// Like hb_face_create(), but returns `NULL` if the blob data
	// contains no usable font face at the specified index.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create_or_fail")
	face_create_or_fail :: proc(blob: ^blob_t, index: c.uint) -> ^face_t ---
	// A thin wrapper around the face loader functions registered with HarfBuzz.
	// If @loader_name is `NULL` or the empty string, the first available loader
	// is used.
	//
	// For example, the FreeType ("ft") loader might be able to load
	// WOFF and WOFF2 files if FreeType is built with those features,
	// whereas the OpenType ("ot") loader will not.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_create_or_fail_using")
	face_create_or_fail_using :: proc(blob: ^blob_t, index: c.uint, loader_name: cstring) -> ^face_t ---
	// Fetches the singleton empty face object.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_get_empty")
	face_get_empty :: proc() -> ^face_t ---
	// Fetches the glyph-count value of the specified face object.
	@(link_name = "hb_face_get_glyph_count")
	face_get_glyph_count :: proc(face: ^face_t) -> c.uint ---
	// Fetches the face-index corresponding to the given face.
	//
	// <note>Note: face indices within a collection are zero-based.</note>
	@(link_name = "hb_face_get_index")
	face_get_index :: proc(face: ^face_t) -> c.uint ---
	// Fetches a list of all table tags for a face, if possible. The list returned will
	// begin at the offset provided
	@(link_name = "hb_face_get_table_tags")
	face_get_table_tags :: proc(face: ^face_t, start_offset: c.uint, table_count: ^c.uint, table_tags: [^]tag_t) -> c.uint ---
	// Fetches the units-per-em (UPEM) value of the specified face object.
	//
	// Typical UPEM values for fonts are 1000, or 2048, but any value
	// in between 16 and 16,384 is allowed for OpenType fonts.
	@(link_name = "hb_face_get_upem")
	face_get_upem :: proc(face: ^face_t) -> c.uint ---
	// Tests whether the given face object is immutable.
	@(link_name = "hb_face_is_immutable")
	face_is_immutable :: proc(face: ^face_t) -> bool_t ---
	// Retrieves the list of face loaders supported by HarfBuzz.
	@(link_name = "hb_face_list_loaders")
	face_list_loaders :: proc() -> [^]cstring ---
	// Makes the given face object immutable.
	@(link_name = "hb_face_make_immutable")
	face_make_immutable :: proc(face: ^face_t) ---
	// Fetches a pointer to the binary blob that contains the specified face.
	// If referencing the face data is not possible, this function creates a blob
	// out of individual table blobs if hb_face_get_table_tags() works with this
	// face, otherwise it returns an empty blob.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_reference_blob")
	face_reference_blob :: proc(face: ^face_t) -> ^blob_t ---
	// Fetches a reference to the specified table within
	// the specified face. Returns an empty blob if referencing table data is not
	// possible.
	// return transfer: full, nullable: false
	@(link_name = "hb_face_reference_table")
	face_reference_table :: proc(face: ^face_t, tag: tag_t) -> ^blob_t ---
	// Sets the table-tag-fetching function for the specified face object.
	@(link_name = "hb_face_set_get_table_tags_func")
	face_set_get_table_tags_func :: proc(face: ^face_t, func: get_table_tags_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the glyph count for a face object to the specified value.
	//
	// This API is used in rare circumstances.
	@(link_name = "hb_face_set_glyph_count")
	face_set_glyph_count :: proc(face: ^face_t, glyph_count: c.uint) ---
	// Assigns the specified face-index to @face. Fails if the
	// face is immutable.
	//
	// <note>Note: changing the index has no effect on the face itself
	// This only changes the value returned by hb_face_get_index().</note>
	@(link_name = "hb_face_set_index")
	face_set_index :: proc(face: ^face_t, index: c.uint) ---
	// Sets the units-per-em (upem) for a face object to the specified value.
	//
	// This API is used in rare circumstances.
	@(link_name = "hb_face_set_upem")
	face_set_upem :: proc(face: ^face_t, upem: c.uint) ---
	// Parses a string into a #hb_feature_t.
	//
	// The format for specifying feature strings follows. All valid CSS
	// font-feature-settings values other than 'normal' and the global values are
	// also accepted, though not documented below. CSS string escapes are not
	// supported.
	//
	// The range indices refer to the positions between Unicode characters. The
	// position before the first character is always 0.
	//
	// The format is Python-esque.  Here is how it all works:
	//
	// <informaltable pgwide='1' align='left' frame='none'>
	// <tgroup cols='5'>
	// <thead>
	// <row><entry>Syntax</entry>    <entry>Value</entry> <entry>Start</entry> <entry>End</entry></row>
	// </thead>
	// <tbody>
	// <row><entry>Setting value:</entry></row>
	// <row><entry>kern</entry>      <entry>1</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature on</entry></row>
	// <row><entry>+kern</entry>     <entry>1</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature on</entry></row>
	// <row><entry>-kern</entry>     <entry>0</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature off</entry></row>
	// <row><entry>kern=0</entry>    <entry>0</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature off</entry></row>
	// <row><entry>kern=1</entry>    <entry>1</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature on</entry></row>
	// <row><entry>aalt=2</entry>    <entry>2</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Choose 2nd alternate</entry></row>
	// <row><entry>Setting index:</entry></row>
	// <row><entry>kern[]</entry>    <entry>1</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature on</entry></row>
	// <row><entry>kern[:]</entry>   <entry>1</entry>     <entry>0</entry>      <entry>∞</entry>   <entry>Turn feature on</entry></row>
	// <row><entry>kern[5:]</entry>  <entry>1</entry>     <entry>5</entry>      <entry>∞</entry>   <entry>Turn feature on, partial</entry></row>
	// <row><entry>kern[:5]</entry>  <entry>1</entry>     <entry>0</entry>      <entry>5</entry>   <entry>Turn feature on, partial</entry></row>
	// <row><entry>kern[3:5]</entry> <entry>1</entry>     <entry>3</entry>      <entry>5</entry>   <entry>Turn feature on, range</entry></row>
	// <row><entry>kern[3]</entry>   <entry>1</entry>     <entry>3</entry>      <entry>3+1</entry> <entry>Turn feature on, single char</entry></row>
	// <row><entry>Mixing it all:</entry></row>
	// <row><entry>aalt[3:5]=2</entry> <entry>2</entry>   <entry>3</entry>      <entry>5</entry>   <entry>Turn 2nd alternate on for range</entry></row>
	// </tbody>
	// </tgroup>
	// </informaltable>
	@(link_name = "hb_feature_from_string")
	feature_from_string_c :: proc(str: [^]u8, len_: c.int, feature: ^feature_t) -> bool_t ---
	// Converts a #hb_feature_t into a `NULL`-terminated string in the format
	// understood by hb_feature_from_string(). The client in responsible for
	// allocating big enough size for @buf, 128 bytes is more than enough.
	//
	// Note that the feature value will be omitted if it is '1', but the
	// string won't include any whitespace.
	@(link_name = "hb_feature_to_string")
	feature_to_string :: proc(feature: ^feature_t, buf: [^]cstring, size: ^c.uint) ---
	// Adds the origin coordinates to an (X,Y) point coordinate, in
	// the specified glyph ID in the specified font.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_add_glyph_origin_for_direction")
	font_add_glyph_origin_for_direction :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, x: ^position_t, y: ^position_t) ---
	// Notifies the @font that underlying font data has changed.
	// This has the effect of increasing the serial as returned
	// by hb_font_get_serial(), which invalidates internal caches.
	@(link_name = "hb_font_changed")
	font_changed :: proc(font: ^font_t) ---
	// Constructs a new font object from the specified face.
	//
	// <note>Note: If @face's index value (as passed to hb_face_create()
	// has non-zero top 16-bits, those bits minus one are passed to
	// hb_font_set_var_named_instance(), effectively loading a named-instance
	// of a variable font, instead of the default-instance.  This allows
	// specifying which named-instance to load by default when creating the
	// face.</note>
	// return transfer: full, nullable: false
	@(link_name = "hb_font_create")
	font_create :: proc(face: ^face_t) -> ^font_t ---
	// Constructs a sub-font font object from the specified @parent font,
	// replicating the parent's properties.
	// return transfer: full, nullable: false
	@(link_name = "hb_font_create_sub_font")
	font_create_sub_font :: proc(parent: ^font_t) -> ^font_t ---
	// Draws the outline that corresponds to a glyph in the specified @font.
	//
	// This is an older name for hb_font_draw_glyph_or_fail(), with no
	// return value.
	//
	// The outline is returned by way of calls to the callbacks of the @dfuncs
	// objects, with @draw_data passed to them.
	@(link_name = "hb_font_draw_glyph")
	font_draw_glyph :: proc(font: ^font_t, glyph: codepoint_t, dfuncs: ^draw_funcs_t, draw_data: ^rawptr) ---
	// Draws the outline that corresponds to a glyph in the specified @font.
	//
	// This is a newer name for hb_font_draw_glyph(), that returns `false`
	// if the font has no outlines for the glyph.
	//
	// The outline is returned by way of calls to the callbacks of the @dfuncs
	// objects, with @draw_data passed to them.
	@(link_name = "hb_font_draw_glyph_or_fail")
	font_draw_glyph_or_fail :: proc(font: ^font_t, glyph: codepoint_t, dfuncs: ^draw_funcs_t, draw_data: ^rawptr) -> bool_t ---
	// Creates a new #hb_font_funcs_t structure of font functions.
	// return transfer: full, nullable: false
	@(link_name = "hb_font_funcs_create")
	font_funcs_create :: proc() -> ^font_funcs_t ---
	// Fetches an empty font-functions structure.
	// return transfer: full, nullable: false
	@(link_name = "hb_font_funcs_get_empty")
	font_funcs_get_empty :: proc() -> ^font_funcs_t ---
	// Tests whether a font-functions structure is immutable.
	@(link_name = "hb_font_funcs_is_immutable")
	font_funcs_is_immutable :: proc(ffuncs: ^font_funcs_t) -> bool_t ---
	// Makes a font-functions structure immutable.
	@(link_name = "hb_font_funcs_make_immutable")
	font_funcs_make_immutable :: proc(ffuncs: ^font_funcs_t) ---
	// Sets the implementation function for #hb_font_draw_glyph_func_t.
	@(link_name = "hb_font_funcs_set_draw_glyph_func")
	font_funcs_set_draw_glyph_func :: proc(ffuncs: ^font_funcs_t, func: font_draw_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_draw_glyph_or_fail_func_t.
	@(link_name = "hb_font_funcs_set_draw_glyph_or_fail_func")
	font_funcs_set_draw_glyph_or_fail_func :: proc(ffuncs: ^font_funcs_t, func: font_draw_glyph_or_fail_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_font_h_extents_func_t.
	@(link_name = "hb_font_funcs_set_font_h_extents_func")
	font_funcs_set_font_h_extents_func :: proc(ffuncs: ^font_funcs_t, func: font_get_font_h_extents_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_font_v_extents_func_t.
	@(link_name = "hb_font_funcs_set_font_v_extents_func")
	font_funcs_set_font_v_extents_func :: proc(ffuncs: ^font_funcs_t, func: font_get_font_v_extents_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_contour_point_func_t.
	@(link_name = "hb_font_funcs_set_glyph_contour_point_func")
	font_funcs_set_glyph_contour_point_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_contour_point_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_extents_func_t.
	@(link_name = "hb_font_funcs_set_glyph_extents_func")
	font_funcs_set_glyph_extents_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_extents_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_from_name_func_t.
	@(link_name = "hb_font_funcs_set_glyph_from_name_func")
	font_funcs_set_glyph_from_name_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_from_name_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Deprecated.  Use hb_font_funcs_set_nominal_glyph_func() and
	// hb_font_funcs_set_variation_glyph_func() instead.
	@(link_name = "hb_font_funcs_set_glyph_func")
	font_funcs_set_glyph_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_h_advance_func_t.
	@(link_name = "hb_font_funcs_set_glyph_h_advance_func")
	font_funcs_set_glyph_h_advance_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_h_advance_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_h_advances_func_t.
	@(link_name = "hb_font_funcs_set_glyph_h_advances_func")
	font_funcs_set_glyph_h_advances_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_h_advances_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_h_kerning_func_t.
	@(link_name = "hb_font_funcs_set_glyph_h_kerning_func")
	font_funcs_set_glyph_h_kerning_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_h_kerning_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_h_origin_func_t.
	@(link_name = "hb_font_funcs_set_glyph_h_origin_func")
	font_funcs_set_glyph_h_origin_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_h_origin_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_h_origins_func_t.
	@(link_name = "hb_font_funcs_set_glyph_h_origins_func")
	font_funcs_set_glyph_h_origins_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_h_origins_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_name_func_t.
	@(link_name = "hb_font_funcs_set_glyph_name_func")
	font_funcs_set_glyph_name_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_name_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_shape_func_t,
	// which is the same as #hb_font_draw_glyph_func_t.
	@(link_name = "hb_font_funcs_set_glyph_shape_func")
	font_funcs_set_glyph_shape_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_shape_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_v_advance_func_t.
	@(link_name = "hb_font_funcs_set_glyph_v_advance_func")
	font_funcs_set_glyph_v_advance_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_v_advance_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_v_advances_func_t.
	@(link_name = "hb_font_funcs_set_glyph_v_advances_func")
	font_funcs_set_glyph_v_advances_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_v_advances_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_v_kerning_func_t.
	@(link_name = "hb_font_funcs_set_glyph_v_kerning_func")
	font_funcs_set_glyph_v_kerning_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_v_kerning_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_v_origin_func_t.
	@(link_name = "hb_font_funcs_set_glyph_v_origin_func")
	font_funcs_set_glyph_v_origin_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_v_origin_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_glyph_v_origins_func_t.
	@(link_name = "hb_font_funcs_set_glyph_v_origins_func")
	font_funcs_set_glyph_v_origins_func :: proc(ffuncs: ^font_funcs_t, func: font_get_glyph_v_origins_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_nominal_glyph_func_t.
	@(link_name = "hb_font_funcs_set_nominal_glyph_func")
	font_funcs_set_nominal_glyph_func :: proc(ffuncs: ^font_funcs_t, func: font_get_nominal_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_nominal_glyphs_func_t.
	@(link_name = "hb_font_funcs_set_nominal_glyphs_func")
	font_funcs_set_nominal_glyphs_func :: proc(ffuncs: ^font_funcs_t, func: font_get_nominal_glyphs_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_paint_glyph_func_t.
	@(link_name = "hb_font_funcs_set_paint_glyph_func")
	font_funcs_set_paint_glyph_func :: proc(ffuncs: ^font_funcs_t, func: font_paint_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_paint_glyph_or_fail_func_t.
	@(link_name = "hb_font_funcs_set_paint_glyph_or_fail_func")
	font_funcs_set_paint_glyph_or_fail_func :: proc(ffuncs: ^font_funcs_t, func: font_paint_glyph_or_fail_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_font_get_variation_glyph_func_t.
	@(link_name = "hb_font_funcs_set_variation_glyph_func")
	font_funcs_set_variation_glyph_func :: proc(ffuncs: ^font_funcs_t, func: font_get_variation_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Fetches the empty font object.
	// return transfer: full, nullable: false
	@(link_name = "hb_font_get_empty")
	font_get_empty :: proc() -> ^font_t ---
	// Fetches the extents for a font in a text segment of the
	// specified direction.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_extents_for_direction")
	font_get_extents_for_direction_c :: proc(font: ^font_t, direction: direction_t, extents: ^font_extents_t) ---
	// Fetches the face associated with the specified font object.
	@(link_name = "hb_font_get_face")
	font_get_face :: proc(font: ^font_t) -> ^face_t ---
	// Fetches the glyph ID for a Unicode code point in the specified
	// font, with an optional variation selector.
	//
	// If @variation_selector is 0, calls hb_font_get_nominal_glyph();
	// otherwise calls hb_font_get_variation_glyph().
	@(link_name = "hb_font_get_glyph")
	font_get_glyph_c :: proc(font: ^font_t, unicode: codepoint_t, variation_selector: codepoint_t, glyph: ^codepoint_t) -> bool_t ---
	// Fetches the advance for a glyph ID from the specified font,
	// in a text segment of the specified direction.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_advance_for_direction")
	font_get_glyph_advance_for_direction_c :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, x: ^position_t, y: ^position_t) ---
	// Fetches the advances for a sequence of glyph IDs in the specified
	// font, in a text segment of the specified direction.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_advances_for_direction")
	font_get_glyph_advances_for_direction_c :: proc(font: ^font_t, direction: direction_t, count: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint, first_advance: ^position_t, advance_stride: ^c.uint) ---
	// Fetches the (x,y) coordinates of a specified contour-point index
	// in the specified glyph, within the specified font.
	@(link_name = "hb_font_get_glyph_contour_point")
	font_get_glyph_contour_point_c :: proc(font: ^font_t, glyph: codepoint_t, point_index: c.uint, x: ^position_t, y: ^position_t) -> bool_t ---
	// Fetches the (X,Y) coordinates of a specified contour-point index
	// in the specified glyph ID in the specified font, with respect
	// to the origin in a text segment in the specified direction.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_contour_point_for_origin")
	font_get_glyph_contour_point_for_origin_c :: proc(font: ^font_t, glyph: codepoint_t, point_index: c.uint, direction: direction_t, x: ^position_t, y: ^position_t) -> bool_t ---
	// Fetches the #hb_glyph_extents_t data for a glyph ID
	// in the specified font.
	@(link_name = "hb_font_get_glyph_extents")
	font_get_glyph_extents_c :: proc(font: ^font_t, glyph: codepoint_t, extents: ^glyph_extents_t) -> bool_t ---
	// Fetches the #hb_glyph_extents_t data for a glyph ID
	// in the specified font, with respect to the origin in
	// a text segment in the specified direction.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_extents_for_origin")
	font_get_glyph_extents_for_origin_c :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, extents: ^glyph_extents_t) -> bool_t ---
	// Fetches the glyph ID that corresponds to a name string in the specified @font.
	//
	// <note>Note: @len == -1 means the name string is null-terminated.</note>
	@(link_name = "hb_font_get_glyph_from_name")
	font_get_glyph_from_name_c :: proc(font: ^font_t, name: [^]cstring, len_: c.int, glyph: ^codepoint_t) -> bool_t ---
	// Fetches the advance for a glyph ID in the specified font,
	// for horizontal text segments.
	@(link_name = "hb_font_get_glyph_h_advance")
	font_get_glyph_h_advance :: proc(font: ^font_t, glyph: codepoint_t) -> position_t ---
	// Fetches the advances for a sequence of glyph IDs in the specified
	// font, for horizontal text segments.
	@(link_name = "hb_font_get_glyph_h_advances")
	font_get_glyph_h_advances_c :: proc(font: ^font_t, count: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint, first_advance: ^position_t, advance_stride: c.uint) ---
	// Fetches the kerning-adjustment value for a glyph-pair in
	// the specified font, for horizontal text segments.
	//
	// <note>It handles legacy kerning only (as returned by the corresponding
	// #hb_font_funcs_t function).</note>
	@(link_name = "hb_font_get_glyph_h_kerning")
	font_get_glyph_h_kerning :: proc(font: ^font_t, left_glyph: codepoint_t, right_glyph: codepoint_t) -> position_t ---
	// Fetches the (X,Y) coordinates of the origin for a glyph ID
	// in the specified font, for horizontal text segments.
	@(link_name = "hb_font_get_glyph_h_origin")
	font_get_glyph_h_origin_c :: proc(font: ^font_t, glyph: codepoint_t, x: ^position_t, y: ^position_t) -> bool_t ---
	// Fetches the (X,Y) coordinates of the origin for requested glyph IDs
	// in the specified font, for horizontal text segments.
	@(link_name = "hb_font_get_glyph_h_origins")
	font_get_glyph_h_origins_c :: proc(font: ^font_t, count: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint, first_x: ^position_t, x_stride: c.uint, first_y: ^position_t, y_stride: c.uint) -> bool_t ---
	// Fetches the kerning-adjustment value for a glyph-pair in the specified font.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_kerning_for_direction")
	font_get_glyph_kerning_for_direction_c :: proc(font: ^font_t, first_glyph: codepoint_t, second_glyph: codepoint_t, direction: direction_t, x: ^position_t, y: ^position_t) ---
	// Fetches the glyph-name string for a glyph ID in the specified @font.
	//
	// According to the OpenType specification, glyph names are limited to 63
	// characters and can only contain (a subset of) ASCII.
	@(link_name = "hb_font_get_glyph_name")
	font_get_glyph_name :: proc(font: ^font_t, glyph: codepoint_t, name: [^]cstring, size: ^c.uint) -> bool_t ---
	// Fetches the (X,Y) coordinates of the origin for a glyph in
	// the specified font.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_get_glyph_origin_for_direction")
	font_get_glyph_origin_for_direction_c :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, x: ^position_t, y: ^position_t) ---
	// Fetches the glyph shape that corresponds to a glyph in the specified @font.
	// The shape is returned by way of calls to the callbacks of the @dfuncs
	// objects, with @draw_data passed to them.
	@(link_name = "hb_font_get_glyph_shape")
	font_get_glyph_shape :: proc(font: ^font_t, glyph: codepoint_t, dfuncs: ^draw_funcs_t, draw_data: ^rawptr) ---
	// Fetches the advance for a glyph ID in the specified font,
	// for vertical text segments.
	@(link_name = "hb_font_get_glyph_v_advance")
	font_get_glyph_v_advance :: proc(font: ^font_t, glyph: codepoint_t) -> position_t ---
	// Fetches the advances for a sequence of glyph IDs in the specified
	// font, for vertical text segments.
	@(link_name = "hb_font_get_glyph_v_advances")
	font_get_glyph_v_advances_c :: proc(font: ^font_t, count: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint, first_advance: ^position_t, advance_stride: ^c.uint) ---
	// Fetches the kerning-adjustment value for a glyph-pair in
	// the specified font, for vertical text segments.
	//
	// <note>It handles legacy kerning only (as returned by the corresponding
	// #hb_font_funcs_t function).</note>
	@(link_name = "hb_font_get_glyph_v_kerning")
	font_get_glyph_v_kerning :: proc(font: ^font_t, top_glyph: codepoint_t, bottom_glyph: codepoint_t) -> position_t ---
	// Fetches the (X,Y) coordinates of the origin for a glyph ID
	// in the specified font, for vertical text segments.
	@(link_name = "hb_font_get_glyph_v_origin")
	font_get_glyph_v_origin_c :: proc(font: ^font_t, glyph: codepoint_t, x: ^position_t, y: ^position_t) -> bool_t ---
	// Fetches the (X,Y) coordinates of the origin for requested glyph IDs
	// in the specified font, for vertical text segments.
	@(link_name = "hb_font_get_glyph_v_origins")
	font_get_glyph_v_origins_c :: proc(font: ^font_t, count: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint, first_x: ^position_t, x_stride: c.uint, first_y: ^position_t, y_stride: c.uint) -> bool_t ---
	// Fetches the extents for a specified font, for horizontal
	// text segments.
	@(link_name = "hb_font_get_h_extents")
	font_get_h_extents_c :: proc(font: ^font_t, extents: ^font_extents_t) -> bool_t ---
	// Fetches the nominal glyph ID for a Unicode code point in the
	// specified font.
	//
	// This version of the function should not be used to fetch glyph IDs
	// for code points modified by variation selectors. For variation-selector
	// support, user hb_font_get_variation_glyph() or use hb_font_get_glyph().
	@(link_name = "hb_font_get_nominal_glyph")
	font_get_nominal_glyph_c :: proc(font: ^font_t, unicode: codepoint_t, glyph: ^codepoint_t) -> bool_t ---
	// Fetches the nominal glyph IDs for a sequence of Unicode code points. Glyph
	// IDs must be returned in a #hb_codepoint_t output parameter. Stops at the
	// first unsupported glyph ID.
	@(link_name = "hb_font_get_nominal_glyphs")
	font_get_nominal_glyphs_c :: proc(font: ^font_t, count: c.uint, first_unicode: ^codepoint_t, unicode_stride: c.uint, first_glyph: ^codepoint_t, glyph_stride: c.uint) -> c.uint ---
	// Fetches the parent font of @font.
	@(link_name = "hb_font_get_parent")
	font_get_parent :: proc(font: ^font_t) -> ^font_t ---
	// Fetches the horizontal and vertical points-per-em (ppem) of a font.
	@(link_name = "hb_font_get_ppem")
	font_get_ppem_c :: proc(font: ^font_t, x_ppem: ^c.uint, y_ppem: ^c.uint) ---
	// Fetches the "point size" of a font. Used in CoreText to
	// implement optical sizing.
	@(link_name = "hb_font_get_ptem")
	font_get_ptem :: proc(font: ^font_t) -> c.float ---
	// Fetches the horizontal and vertical scale of a font.
	@(link_name = "hb_font_get_scale")
	font_get_scale_c :: proc(font: ^font_t, x_scale: ^c.int, y_scale: ^c.int) ---
	// Returns the internal serial number of the font. The serial
	// number is increased every time a setting on the font is
	// changed, using a setter function.
	@(link_name = "hb_font_get_serial")
	font_get_serial :: proc(font: ^font_t) -> c.uint ---
	// Fetches the "synthetic boldness" parameters of a font.
	@(link_name = "hb_font_get_synthetic_bold")
	font_get_synthetic_bold_c :: proc(font: ^font_t, x_embolden: ^c.float, y_embolden: ^c.float, in_place: ^bool_t) ---
	// Fetches the "synthetic slant" of a font.
	@(link_name = "hb_font_get_synthetic_slant")
	font_get_synthetic_slant :: proc(font: ^font_t) -> c.float ---
	// Fetches the extents for a specified font, for vertical
	// text segments.
	@(link_name = "hb_font_get_v_extents")
	font_get_v_extents_c :: proc(font: ^font_t, extents: ^font_extents_t) -> bool_t ---
	// Fetches the list of variation coordinates (in design-space units) currently
	// set on a font.
	//
	// <note>Note that if no variation coordinates are set, this function may
	// return %NULL.</note>
	//
	// <note>If variations have been set on the font using normalized coordinates
	// (i.e. via hb_font_set_var_coords_normalized()), the design coordinates will
	// have NaN (Not a Number) values.</note>
	//
	// Return value is valid as long as variation coordinates of the font
	// are not modified.
	@(link_name = "hb_font_get_var_coords_design")
	font_get_var_coords_design_c :: proc(font: ^font_t, length: ^c.uint) -> ^c.float ---
	// Fetches the list of normalized variation coordinates currently
	// set on a font.
	//
	// <note>Note that if no variation coordinates are set, this function may
	// return %NULL.</note>
	//
	// Return value is valid as long as variation coordinates of the font
	// are not modified.
	@(link_name = "hb_font_get_var_coords_normalized")
	font_get_var_coords_normalized_c :: proc(font: ^font_t, length: ^c.uint) -> ^c.int ---
	// Returns the currently-set named-instance index of the font.
	@(link_name = "hb_font_get_var_named_instance")
	font_get_var_named_instance :: proc(font: ^font_t) -> c.uint ---
	// Fetches the glyph ID for a Unicode code point when followed by
	// by the specified variation-selector code point, in the specified
	// font.
	@(link_name = "hb_font_get_variation_glyph")
	font_get_variation_glyph_c :: proc(font: ^font_t, unicode: codepoint_t, variation_selector: codepoint_t, glyph: ^codepoint_t) -> bool_t ---
	// Fetches the glyph ID from @font that matches the specified string.
	// Strings of the format `gidDDD` or `uniUUUU` are parsed automatically.
	//
	// <note>Note: @len == -1 means the string is null-terminated.</note>
	@(link_name = "hb_font_glyph_from_string")
	font_glyph_from_string_c :: proc(font: ^font_t, s: [^]u8, len_: c.int, glyph: ^codepoint_t) -> bool_t ---
	// Fetches the name of the specified glyph ID in @font and returns
	// it in string @s.
	//
	// If the glyph ID has no name in @font, a string of the form `gidDDD` is
	// generated, with `DDD` being the glyph ID.
	//
	// According to the OpenType specification, glyph names are limited to 63
	// characters and can only contain (a subset of) ASCII.
	@(link_name = "hb_font_glyph_to_string")
	font_glyph_to_string :: proc(font: ^font_t, glyph: codepoint_t, s: [^]cstring, size: ^c.uint) ---
	// Tests whether a font object is immutable.
	@(link_name = "hb_font_is_immutable")
	font_is_immutable :: proc(font: ^font_t) -> bool_t ---
	// Tests whether a font is synthetic. A synthetic font is one
	// that has either synthetic slant or synthetic bold set on it.
	@(link_name = "hb_font_is_synthetic")
	font_is_synthetic :: proc(font: ^font_t) -> bool_t ---
	// Retrieves the list of font functions supported by HarfBuzz.
	@(link_name = "hb_font_list_funcs")
	font_list_funcs :: proc() -> [^]cstring ---
	// Makes @font immutable.
	@(link_name = "hb_font_make_immutable")
	font_make_immutable :: proc(font: ^font_t) ---
	// Paints the glyph. This function is similar to
	// hb_font_paint_glyph_or_fail(), but if painting a color glyph
	// failed, it will fall back to painting an outline monochrome
	// glyph.
	//
	// The painting instructions are returned by way of calls to
	// the callbacks of the @funcs object, with @paint_data passed
	// to them.
	//
	// If the font has color palettes (see hb_ot_color_has_palettes()),
	// then @palette_index selects the palette to use. If the font only
	// has one palette, this will be 0.
	@(link_name = "hb_font_paint_glyph")
	font_paint_glyph :: proc(font: ^font_t, glyph: codepoint_t, pfuncs: ^paint_funcs_t, paint_data: ^rawptr, palette_index: c.uint, foreground: color_t) ---
	// Paints a color glyph.
	//
	// Succeeds if @glyph has color paint layers (COLRv0),
	// a color paint graph (COLRv1), or a bitmap image that the
	// font's callbacks render successfully.  Returns `false` if
	// the font has no color data for @glyph; the client can then
	// fall back to hb_font_draw_glyph_or_fail() for the monochrome
	// outline.
	//
	// The painting instructions are returned by way of calls to
	// the callbacks of the @funcs object, with @paint_data passed
	// to them.
	//
	// If the font has color palettes (see hb_ot_color_has_palettes()),
	// then @palette_index selects the palette to use. If the font only
	// has one palette, this will be 0.
	@(link_name = "hb_font_paint_glyph_or_fail")
	font_paint_glyph_or_fail :: proc(font: ^font_t, glyph: codepoint_t, pfuncs: ^paint_funcs_t, paint_data: ^rawptr, palette_index: c.uint, foreground: color_t) -> bool_t ---
	// Sets @face as the font-face value of @font.
	@(link_name = "hb_font_set_face")
	font_set_face :: proc(font: ^font_t, face: ^face_t) ---
	// Replaces the font-functions structure attached to a font, updating
	// the font's user-data with @font-data and the @destroy callback.
	@(link_name = "hb_font_set_funcs")
	font_set_funcs :: proc(font: ^font_t, klass: ^font_funcs_t, font_data: ^rawptr, destroy: destroy_func_t) ---
	// Replaces the user data attached to a font, updating the font's
	// @destroy callback.
	@(link_name = "hb_font_set_funcs_data")
	font_set_funcs_data :: proc(font: ^font_t, font_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the font-functions structure to use for a font, based on the
	// specified name.
	//
	// If @name is `NULL` or the empty string, the default (first) functioning font-functions
	// are used.  This default can be changed by setting the `HB_FONT_FUNCS` environment
	// variable to the name of the desired font-functions.
	@(link_name = "hb_font_set_funcs_using")
	font_set_funcs_using :: proc(font: ^font_t, name: cstring) -> bool_t ---
	// Sets the parent font of @font.
	@(link_name = "hb_font_set_parent")
	font_set_parent :: proc(font: ^font_t, parent: ^font_t) ---
	// Sets the horizontal and vertical pixels-per-em (PPEM) of a font.
	//
	// These values are used for pixel-size-specific adjustment to
	// shaping and draw results, though for the most part they are
	// unused and can be left unset.
	@(link_name = "hb_font_set_ppem")
	font_set_ppem :: proc(font: ^font_t, x_ppem: c.uint, y_ppem: c.uint) ---
	// Sets the "point size" of a font. Set to zero to unset.
	// Used in CoreText to implement optical sizing.
	//
	// <note>Note: There are 72 points in an inch.</note>
	@(link_name = "hb_font_set_ptem")
	font_set_ptem :: proc(font: ^font_t, ptem: c.float) ---
	// Sets the horizontal and vertical scale of a font.
	//
	// The font scale is a number related to, but not the same as,
	// font size. Typically the client establishes a scale factor
	// to be used between the two. For example, 64, or 256, which
	// would be the fractional-precision part of the font scale.
	// This is necessary because #hb_position_t values are integer
	// types and you need to leave room for fractional values
	// in there.
	//
	// For example, to set the font size to 20, with 64
	// levels of fractional precision you would call
	// `hb_font_set_scale(font, 20 * 64, 20 * 64)`.
	//
	// In the example above, even what font size 20 means is up to
	// you. It might be 20 pixels, or 20 points, or 20 millimeters.
	// HarfBuzz does not care about that.  You can set the point
	// size of the font using hb_font_set_ptem(), and the pixel
	// size using hb_font_set_ppem().
	//
	// The choice of scale is yours but needs to be consistent between
	// what you set here, and what you expect out of #hb_position_t
	// as well has draw / paint API output values.
	//
	// Fonts default to a scale equal to the UPEM value of their face.
	// A font with this setting is sometimes called an "unscaled" font.
	@(link_name = "hb_font_set_scale")
	font_set_scale :: proc(font: ^font_t, x_scale: c.int, y_scale: c.int) ---
	// Sets the "synthetic boldness" of a font.
	//
	// Positive values for @x_embolden / @y_embolden make a font
	// bolder, negative values thinner. Typical values are in the
	// 0.01 to 0.05 range. The default value is zero.
	//
	// Synthetic boldness is applied by offsetting the contour
	// points of the glyph shape.
	//
	// Synthetic boldness is applied when rendering a glyph via
	// hb_font_draw_glyph_or_fail().
	//
	// If @in_place is `false`, then glyph advance-widths are also
	// adjusted, otherwise they are not.  The in-place mode is
	// useful for simulating [font grading](https://fonts.google.com/knowledge/glossary/grade).
	@(link_name = "hb_font_set_synthetic_bold")
	font_set_synthetic_bold :: proc(font: ^font_t, x_embolden: c.float, y_embolden: c.float, in_place: bool_t) ---
	// Sets the "synthetic slant" of a font.  By default is zero.
	// Synthetic slant is the graphical skew applied to the font
	// at rendering time.
	//
	// HarfBuzz needs to know this value to adjust shaping results,
	// metrics, and style values to match the slanted rendering.
	//
	// <note>Note: The glyph shape fetched via the hb_font_draw_glyph_or_fail()
	// function is slanted to reflect this value as well.</note>
	//
	// <note>Note: The slant value is a ratio.  For example, a
	// 20% slant would be represented as a 0.2 value.</note>
	@(link_name = "hb_font_set_synthetic_slant")
	font_set_synthetic_slant :: proc(font: ^font_t, slant: c.float) ---
	// Applies a list of variation coordinates (in design-space units)
	// to a font.
	//
	// Note that this overrides all existing variations set on @font.
	// Axes not included in @coords will be effectively set to their
	// default values.
	@(link_name = "hb_font_set_var_coords_design")
	font_set_var_coords_design_c :: proc(font: ^font_t, coords: [^]c.float, coords_length: c.uint) ---
	// Applies a list of variation coordinates (in normalized units)
	// to a font.
	//
	// Note that this overrides all existing variations set on @font.
	// Axes not included in @coords will be effectively set to their
	// default values.
	//
	// <note>Note: Coordinates should be normalized to 2.14.</note>
	@(link_name = "hb_font_set_var_coords_normalized")
	font_set_var_coords_normalized_c :: proc(font: ^font_t, coords: [^]c.int, coords_length: c.uint) ---
	// Sets design coords of a font from a named-instance index.
	@(link_name = "hb_font_set_var_named_instance")
	font_set_var_named_instance :: proc(font: ^font_t, instance_index: c.uint) ---
	// Change the value of one variation axis on the font.
	//
	// Note: This function is expensive to be called repeatedly.
	//   If you want to set multiple variation axes at the same time,
	//   use hb_font_set_variations() instead.
	@(link_name = "hb_font_set_variation")
	font_set_variation :: proc(font: ^font_t, tag: tag_t, value: c.float) ---
	// Applies a list of font-variation settings to a font.
	//
	// Note that this overrides all existing variations set on @font.
	// Axes not included in @variations will be effectively set to their
	// default values.
	@(link_name = "hb_font_set_variations")
	font_set_variations_c :: proc(font: ^font_t, variations: [^]variation_t, variations_length: c.uint) ---
	// Subtracts the origin coordinates from an (X,Y) point coordinate,
	// in the specified glyph ID in the specified font.
	//
	// Calls the appropriate direction-specific variant (horizontal
	// or vertical) depending on the value of @direction.
	@(link_name = "hb_font_subtract_glyph_origin_for_direction")
	font_subtract_glyph_origin_for_direction :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, x: ^position_t, y: ^position_t) ---
	// Frees the memory pointed to by @ptr, using the allocator set at
	// compile-time. Typically just free().
	@(link_name = "hb_free")
	free :: proc(ptr: ^rawptr) ---
	// Creates an #hb_face_t face object from the specified FT_Face.
	//
	// Note that this is using the FT_Face object just to get at the underlying
	// font data, and fonts created from the returned #hb_face_t will use the native
	// HarfBuzz font implementation, unless you call hb_ft_font_set_funcs() on them.
	//
	// This variant of the function does not provide any life-cycle management.
	//
	// Most client programs should use hb_ft_face_create_referenced()
	// (or, perhaps, hb_ft_face_create_cached()) instead.
	//
	// If you know you have valid reasons not to use hb_ft_face_create_referenced(),
	// then it is the client program's responsibility to destroy @ft_face
	// after the #hb_face_t face object has been destroyed.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_face_create")
	ft_face_create :: proc(ft_face: freetype2.Face, destroy: destroy_func_t) -> ^face_t ---
	// Creates an #hb_face_t face object from the specified FT_Face.
	//
	// Note that this is using the FT_Face object just to get at the underlying
	// font data, and fonts created from the returned #hb_face_t will use the native
	// HarfBuzz font implementation, unless you call hb_ft_font_set_funcs() on them.
	//
	// This variant of the function caches the newly created #hb_face_t
	// face object, using the @generic pointer of @ft_face. Subsequent function
	// calls that are passed the same @ft_face parameter will have the same
	// #hb_face_t returned to them, and that #hb_face_t will be correctly
	// reference counted.
	//
	// However, client programs are still responsible for destroying
	// @ft_face after the last #hb_face_t face object has been destroyed.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_face_create_cached")
	ft_face_create_cached :: proc(ft_face: freetype2.Face) -> ^face_t ---
	// Creates an #hb_face_t face object from the specified
	// font blob and face index.
	//
	// This is similar in functionality to hb_face_create_or_fail(),
	// but uses the FreeType library for loading the font blob. This can
	// be useful, for example, to load WOFF and WOFF2 font data.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_face_create_from_blob_or_fail")
	ft_face_create_from_blob_or_fail :: proc(blob: ^blob_t, index: c.uint) -> ^face_t ---
	// Creates an #hb_face_t face object from the specified
	// font file and face index.
	//
	// This is similar in functionality to hb_face_create_from_file_or_fail(),
	// but uses the FreeType library for loading the font file. This can
	// be useful, for example, to load WOFF and WOFF2 font data.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_face_create_from_file_or_fail")
	ft_face_create_from_file_or_fail :: proc(file_name: cstring, index: c.uint) -> ^face_t ---
	// Creates an #hb_face_t face object from the specified FT_Face.
	//
	// Note that this is using the FT_Face object just to get at the underlying
	// font data, and fonts created from the returned #hb_face_t will use the native
	// HarfBuzz font implementation, unless you call hb_ft_font_set_funcs() on them.
	//
	// This is the preferred variant of the hb_ft_face_create*
	// function family, because it calls FT_Reference_Face() on @ft_face,
	// ensuring that @ft_face remains alive as long as the resulting
	// #hb_face_t face object remains alive. Also calls FT_Done_Face()
	// when the #hb_face_t face object is destroyed.
	//
	// Use this version unless you know you have good reasons not to.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_face_create_referenced")
	ft_face_create_referenced :: proc(ft_face: freetype2.Face) -> ^face_t ---
	// Refreshes the state of @font when the underlying FT_Face has changed.
	// This function should be called after changing the size or
	// variation-axis settings on the FT_Face.
	@(link_name = "hb_ft_font_changed")
	ft_font_changed :: proc(font: ^font_t) ---
	// Creates an #hb_font_t font object from the specified FT_Face.
	//
	// <note>Note: You must set the face size on @ft_face before calling
	// hb_ft_font_create() on it. HarfBuzz assumes size is always set and will
	// access `size` member of FT_Face unconditionally.</note>
	//
	// This variant of the function does not provide any life-cycle management.
	//
	// Most client programs should use hb_ft_font_create_referenced()
	// instead.
	//
	// If you know you have valid reasons not to use hb_ft_font_create_referenced(),
	// then it is the client program's responsibility to destroy @ft_face
	// only after the #hb_font_t font object has been destroyed.
	//
	// HarfBuzz will use the @destroy callback on the #hb_font_t font object
	// if it is supplied when you use this function. However, even if @destroy
	// is provided, it is the client program's responsibility to destroy @ft_face,
	// and it is the client program's responsibility to ensure that @ft_face is
	// destroyed only after the #hb_font_t font object has been destroyed.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_font_create")
	ft_font_create :: proc(ft_face: freetype2.Face, destroy: destroy_func_t) -> ^font_t ---
	// Creates an #hb_font_t font object from the specified FT_Face.
	//
	// <note>Note: You must set the face size on @ft_face before calling
	// hb_ft_font_create_referenced() on it. HarfBuzz assumes size is always set
	// and will access `size` member of FT_Face unconditionally.</note>
	//
	// This is the preferred variant of the hb_ft_font_create*
	// function family, because it calls FT_Reference_Face() on @ft_face,
	// ensuring that @ft_face remains alive as long as the resulting
	// #hb_font_t font object remains alive.
	//
	// Use this version unless you know you have good reasons not to.
	// return transfer: full, nullable: false
	@(link_name = "hb_ft_font_create_referenced")
	ft_font_create_referenced :: proc(ft_face: freetype2.Face) -> ^font_t ---
	// Fetches the FT_Load_Glyph load flags of the specified #hb_font_t.
	//
	// For more information, see
	// <https://freetype.org/freetype2/docs/reference/ft2-glyph_retrieval.html#ft_load_xxx>
	//
	// This function works with #hb_font_t objects created by
	// hb_ft_font_create() or hb_ft_font_create_referenced().
	@(link_name = "hb_ft_font_get_load_flags")
	ft_font_get_load_flags :: proc(font: ^font_t) -> c.int ---
	// Configures the font-functions structure of the specified
	// #hb_font_t font object to use FreeType font functions.
	//
	// In particular, you can use this function to configure an
	// existing #hb_face_t face object for use with FreeType font
	// functions even if that #hb_face_t face object was initially
	// created with hb_face_create(), and therefore was not
	// initially configured to use FreeType font functions.
	//
	// An #hb_font_t object created with hb_ft_font_create()
	// is preconfigured for FreeType font functions and does not
	// require this function to be used.
	//
	// Note that if you modify the underlying #hb_font_t after
	// calling this function, you need to call hb_ft_hb_font_changed()
	// to update the underlying FT_Face.
	//
	// <note>Note: Internally, this function creates an FT_Face.
	// </note>
	@(link_name = "hb_ft_font_set_funcs")
	ft_font_set_funcs :: proc(font: ^font_t) ---
	// Sets the FT_Load_Glyph load flags for the specified #hb_font_t.
	//
	// For more information, see
	// <https://freetype.org/freetype2/docs/reference/ft2-glyph_retrieval.html#ft_load_xxx>
	//
	// This function works with #hb_font_t objects created by
	// hb_ft_font_create() or hb_ft_font_create_referenced().
	@(link_name = "hb_ft_font_set_load_flags")
	ft_font_set_load_flags :: proc(font: ^font_t, load_flags: c.int) ---
	// Refreshes the state of the underlying FT_Face of @font when the hb_font_t
	// @font has changed.
	// This function should be called after changing the size or
	// variation-axis settings on the @font.
	// This call is fast if nothing has changed on @font.
	//
	// Note that as of version 11.0.0, calling this function is not necessary,
	// as HarfBuzz will automatically detect changes to the font and update
	// the underlying FT_Face as needed.
	@(link_name = "hb_ft_hb_font_changed")
	ft_hb_font_changed :: proc(font: ^font_t) -> bool_t ---
	// Creates an #hb_blob_t blob from the specified
	// GBytes data structure.
	// return transfer: full, nullable: false
	@(link_name = "hb_glib_blob_create")
	glib_blob_create :: proc(gbytes: ^glib.Bytes) -> ^blob_t ---
	// Fetches a Unicode-functions structure that is populated
	// with the appropriate GLib function for each method.
	@(link_name = "hb_glib_get_unicode_funcs")
	glib_get_unicode_funcs :: proc() -> ^unicode_funcs_t ---
	// Fetches the GUnicodeScript identifier that corresponds to the
	// specified #hb_script_t script.
	@(link_name = "hb_glib_script_from_script")
	glib_script_from_script :: proc(script: script_t) -> glib.UnicodeScript ---
	// Fetches the #hb_script_t script that corresponds to the
	// specified GUnicodeScript identifier.
	@(link_name = "hb_glib_script_to_script")
	glib_script_to_script :: proc(script: glib.UnicodeScript) -> script_t ---
	// Returns glyph flags encoded within a #hb_glyph_info_t.
	@(link_name = "hb_glyph_info_get_glyph_flags")
	glyph_info_get_glyph_flags :: proc(info: ^glyph_info_t) -> glyph_flags_t ---
	// Converts @str representing a BCP 47 language tag to the corresponding
	// #hb_language_t.
	@(link_name = "hb_language_from_string")
	language_from_string_c :: proc(str: [^]u8, len_: c.int) -> language_t ---
	// Fetch the default language from current locale.
	//
	// <note>Note that the first time this function is called, it calls
	// "setlocale (LC_CTYPE, nullptr)" to fetch current locale.  The underlying
	// setlocale function is, in many implementations, NOT threadsafe.  To avoid
	// problems, call this function once before multiple threads can call it.
	// This function is only used from hb_buffer_guess_segment_properties() by
	// HarfBuzz itself.</note>
	@(link_name = "hb_language_get_default")
	language_get_default :: proc() -> language_t ---
	// Check whether a second language tag is the same or a more
	// specific version of the provided language tag.  For example,
	// "fa_IR.utf8" is a more specific tag for "fa" or for "fa_IR".
	@(link_name = "hb_language_matches")
	language_matches :: proc(language: language_t, specific: language_t) -> bool_t ---
	// Converts an #hb_language_t to a string.
	@(link_name = "hb_language_to_string")
	language_to_string :: proc(language: language_t) -> cstring ---
	// Allocates @size bytes of memory, using the allocator set at
	// compile-time. Typically just malloc().
	// return transfer: none, nullable: true
	@(link_name = "hb_malloc")
	malloc :: proc(size: c.size_t) -> ^rawptr ---
	// Tests whether memory allocation for a set was successful.
	@(link_name = "hb_map_allocation_successful")
	map_allocation_successful :: proc(map_: ^map_t) -> bool_t ---
	// Clears out the contents of @map.
	@(link_name = "hb_map_clear")
	map_clear :: proc(map_: ^map_t) ---
	// Allocate a copy of @map.
	// return transfer: full, nullable: false
	@(link_name = "hb_map_copy")
	map_copy :: proc(map_: ^map_t) -> ^map_t ---
	// Creates a new, initially empty map.
	// return transfer: full, nullable: false
	@(link_name = "hb_map_create")
	map_create :: proc() -> ^map_t ---
	// Removes @key and its stored value from @map.
	@(link_name = "hb_map_del")
	map_del :: proc(map_: ^map_t, key: codepoint_t) ---
	// Fetches the value stored for @key in @map.
	@(link_name = "hb_map_get")
	map_get :: proc(map_: ^map_t, key: codepoint_t) -> codepoint_t ---
	// Fetches the singleton empty #hb_map_t.
	// return transfer: full, nullable: false
	@(link_name = "hb_map_get_empty")
	map_get_empty :: proc() -> ^map_t ---
	// Returns the number of key-value pairs in the map.
	@(link_name = "hb_map_get_population")
	map_get_population :: proc(map_: ^map_t) -> c.uint ---
	// Tests whether @key is an element of @map.
	@(link_name = "hb_map_has")
	map_has :: proc(map_: ^map_t, key: codepoint_t) -> bool_t ---
	// Creates a hash representing @map.
	@(link_name = "hb_map_hash")
	map_hash :: proc(map_: ^map_t) -> c.uint ---
	// Tests whether @map is empty (contains no elements).
	@(link_name = "hb_map_is_empty")
	map_is_empty :: proc(map_: ^map_t) -> bool_t ---
	// Tests whether @map and @other are equal (contain the same
	// elements).
	@(link_name = "hb_map_is_equal")
	map_is_equal :: proc(map_: ^map_t, other: ^map_t) -> bool_t ---
	// Add the keys of @map to @keys.
	@(link_name = "hb_map_keys")
	map_keys :: proc(map_: ^map_t, keys: ^set_t) ---
	// Fetches the next key/value pair in @map.
	//
	// Set @idx to -1 to get started.
	//
	// If the map is modified during iteration, the behavior is undefined.
	//
	// The order in which the key/values are returned is undefined.
	@(link_name = "hb_map_next")
	map_next :: proc(map_: ^map_t, idx: ^c.int, key: ^codepoint_t, value: ^codepoint_t) -> bool_t ---
	// Stores @key:@value in the map.
	@(link_name = "hb_map_set")
	map_set :: proc(map_: ^map_t, key: codepoint_t, value: codepoint_t) ---
	// Add the contents of @other to @map.
	@(link_name = "hb_map_update")
	map_update :: proc(map_: ^map_t, other: ^map_t) ---
	// Add the values of @map to @values.
	@(link_name = "hb_map_values")
	map_values :: proc(map_: ^map_t, values: ^set_t) ---
	// Gets the number of SVG documents in the face `SVG` table.
	@(link_name = "hb_ot_color_get_svg_document_count")
	ot_color_get_svg_document_count :: proc(face: ^face_t) -> c.uint ---
	// Gets the glyph range covered by an `SVG`-table document index.
	@(link_name = "hb_ot_color_get_svg_document_glyph_range")
	ot_color_get_svg_document_glyph_range_c :: proc(face: ^face_t, svg_document_index: c.uint, start_glyph_id: ^codepoint_t, end_glyph_id: ^codepoint_t) -> bool_t ---
	// Fetches a list of all color layers for the specified glyph index in the specified
	// face. The list returned will begin at the offset provided.
	@(link_name = "hb_ot_color_glyph_get_layers")
	ot_color_glyph_get_layers :: proc(face: ^face_t, glyph: codepoint_t, start_offset: c.uint, layer_count: ^c.uint, layers: [^]ot_color_layer_t) -> c.uint ---
	// Gets the `SVG`-table document index associated with a glyph.
	@(link_name = "hb_ot_color_glyph_get_svg_document_index")
	ot_color_glyph_get_svg_document_index_c :: proc(face: ^face_t, glyph: codepoint_t, svg_document_index: ^c.uint) -> bool_t ---
	// Tests where a face includes COLRv1 paint
	// data for @glyph.
	@(link_name = "hb_ot_color_glyph_has_paint")
	ot_color_glyph_has_paint :: proc(face: ^face_t, glyph: codepoint_t) -> bool_t ---
	// Fetches the PNG image for a glyph. This function takes a font object, not a face object,
	// as input. To get an optimally sized PNG blob, the PPEM values must be set on the @font
	// object. If PPEM is unset, the blob returned will be the largest PNG available.
	//
	// If the glyph has no PNG image, the singleton empty blob is returned.
	// return transfer: full, nullable: false
	@(link_name = "hb_ot_color_glyph_reference_png")
	ot_color_glyph_reference_png :: proc(font: ^font_t, glyph: codepoint_t) -> ^blob_t ---
	// Fetches the SVG document for a glyph. The blob may be either plain text or gzip-encoded.
	//
	// If the glyph has no SVG document, the singleton empty blob is returned.
	// return transfer: full, nullable: false
	@(link_name = "hb_ot_color_glyph_reference_svg")
	ot_color_glyph_reference_svg :: proc(face: ^face_t, glyph: codepoint_t) -> ^blob_t ---
	// Tests whether a face includes a `COLR` table
	// with data according to COLRv0.
	@(link_name = "hb_ot_color_has_layers")
	ot_color_has_layers :: proc(face: ^face_t) -> bool_t ---
	// Tests where a face includes a `COLR` table
	// with data according to COLRv1.
	@(link_name = "hb_ot_color_has_paint")
	ot_color_has_paint :: proc(face: ^face_t) -> bool_t ---
	// Tests whether a face includes a `CPAL` color-palette table.
	@(link_name = "hb_ot_color_has_palettes")
	ot_color_has_palettes :: proc(face: ^face_t) -> bool_t ---
	// Tests whether a face has PNG glyph images (either in `CBDT` or `sbix` tables).
	@(link_name = "hb_ot_color_has_png")
	ot_color_has_png :: proc(face: ^face_t) -> bool_t ---
	// Tests whether a face includes any `SVG` glyph images.
	@(link_name = "hb_ot_color_has_svg")
	ot_color_has_svg :: proc(face: ^face_t) -> bool_t ---
	// Fetches the `name` table Name ID that provides display names for
	// the specified color in a face's `CPAL` color palette.
	//
	// Display names can be generic (e.g., "Background") or specific
	// (e.g., "Eye color").
	@(link_name = "hb_ot_color_palette_color_get_name_id")
	ot_color_palette_color_get_name_id :: proc(face: ^face_t, color_index: c.uint) -> ot_name_id_t ---
	// Fetches a list of the colors in a color palette.
	//
	// After calling this function, @colors will be filled with the palette
	// colors. If @colors is NULL, the function will just return the number
	// of total colors without storing any actual colors; this can be used
	// for allocating a buffer of suitable size before calling
	// hb_ot_color_palette_get_colors() a second time.
	//
	// The RGBA values in the palette are unpremultiplied. See the
	// OpenType spec [CPAL](https://learn.microsoft.com/en-us/typography/opentype/spec/cpal)
	// section for details.
	@(link_name = "hb_ot_color_palette_get_colors")
	ot_color_palette_get_colors :: proc(face: ^face_t, palette_index: c.uint, start_offset: c.uint, color_count: ^c.uint, colors: [^]color_t) -> c.uint ---
	// Fetches the number of color palettes in a face.
	@(link_name = "hb_ot_color_palette_get_count")
	ot_color_palette_get_count :: proc(face: ^face_t) -> c.uint ---
	// Fetches the flags defined for a color palette.
	@(link_name = "hb_ot_color_palette_get_flags")
	ot_color_palette_get_flags :: proc(face: ^face_t, palette_index: c.uint) -> ot_color_palette_flags_t ---
	// Fetches the `name` table Name ID that provides display names for
	// a `CPAL` color palette.
	//
	// Palette display names can be generic (e.g., "Default") or provide
	// specific, themed names (e.g., "Spring", "Summer", "Fall", and "Winter").
	@(link_name = "hb_ot_color_palette_get_name_id")
	ot_color_palette_get_name_id :: proc(face: ^face_t, palette_index: c.uint) -> ot_name_id_t ---
	// Fetches a bit field of @face.
	@(link_name = "hb_ot_fetch_bits")
	ot_fetch_bits :: proc(face: ^face_t, tag: ot_bits_tag_t) -> u32 ---
	// Fetches a number of @face in font units.
	@(link_name = "hb_ot_fetch_number")
	ot_fetch_number :: proc(face: ^face_t, tag: ot_number_tag_t) -> i32 ---
	// Sets the font functions to use when working with @font to
	// the HarfBuzz's native implementation. This is the default
	// for fonts newly created.
	@(link_name = "hb_ot_font_set_funcs")
	ot_font_set_funcs :: proc(font: ^font_t) ---
	// Fetches a list of all feature indexes in the specified face's GSUB table
	// or GPOS table, underneath the specified scripts, languages, and features.
	// If no list of scripts is provided, all scripts will be queried. If no list
	// of languages is provided, all languages will be queried. If no list of
	// features is provided, all features will be queried.
	@(link_name = "hb_ot_layout_collect_features")
	ot_layout_collect_features_c :: proc(face: ^face_t, table_tag: tag_t, scripts: [^]tag_t, languages: [^]tag_t, features: [^]tag_t, feature_indexes: ^set_t) ---
	// Fetches the mapping from feature tags to feature indexes for
	// the specified script and language.
	@(link_name = "hb_ot_layout_collect_features_map")
	ot_layout_collect_features_map_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, feature_map: ^map_t) ---
	// Fetches a list of all feature-lookup indexes in the specified face's GSUB
	// table or GPOS table, underneath the specified scripts, languages, and
	// features. If no list of scripts is provided, all scripts will be queried.
	// If no list of languages is provided, all languages will be queried. If no
	// list of features is provided, all features will be queried.
	@(link_name = "hb_ot_layout_collect_lookups")
	ot_layout_collect_lookups_c :: proc(face: ^face_t, table_tag: tag_t, scripts: [^]tag_t, languages: [^]tag_t, features: [^]tag_t, lookup_indexes: ^set_t) ---
	// Fetches a list of the characters defined as having a variant under the specified
	// "Character Variant" ("cvXX") feature tag.
	@(link_name = "hb_ot_layout_feature_get_characters")
	ot_layout_feature_get_characters :: proc(face: ^face_t, table_tag: tag_t, feature_index: c.uint, start_offset: c.uint, char_count: ^c.uint, characters: [^]codepoint_t) -> c.uint ---
	// Fetches a list of all lookups enumerated for the specified feature, in
	// the specified face's GSUB table or GPOS table. The list returned will
	// begin at the offset provided.
	@(link_name = "hb_ot_layout_feature_get_lookups")
	ot_layout_feature_get_lookups :: proc(face: ^face_t, table_tag: tag_t, feature_index: c.uint, start_offset: c.uint, lookup_count: ^c.uint, lookup_indexes: [^]c.uint) -> c.uint ---
	// Fetches name indices from feature parameters for "Stylistic Set" ('ssXX') or
	// "Character Variant" ('cvXX') features.
	@(link_name = "hb_ot_layout_feature_get_name_ids")
	ot_layout_feature_get_name_ids_c :: proc(face: ^face_t, table_tag: tag_t, feature_index: c.uint, label_id: ^ot_name_id_t, tooltip_id: ^ot_name_id_t, sample_id: ^ot_name_id_t, num_named_parameters: ^c.uint, first_param_id: ^ot_name_id_t) -> bool_t ---
	// Fetches a list of all lookups enumerated for the specified feature, in
	// the specified face's GSUB table or GPOS table, enabled at the specified
	// variations index. The list returned will begin at the offset provided.
	@(link_name = "hb_ot_layout_feature_with_variations_get_lookups")
	ot_layout_feature_with_variations_get_lookups :: proc(face: ^face_t, table_tag: tag_t, feature_index: c.uint, variations_index: c.uint, start_offset: c.uint, lookup_count: ^c.uint, lookup_indexes: [^]c.uint) -> c.uint ---
	// Fetches a list of all attachment points for the specified glyph in the GDEF
	// table of the face. The list returned will begin at the offset provided.
	//
	// Useful if the client program wishes to cache the list.
	@(link_name = "hb_ot_layout_get_attach_points")
	ot_layout_get_attach_points :: proc(face: ^face_t, glyph: codepoint_t, start_offset: c.uint, point_count: ^c.uint, point_array: [^]c.uint) -> c.uint ---
	// Fetches a baseline value from the font.
	@(link_name = "hb_ot_layout_get_baseline")
	ot_layout_get_baseline_c :: proc(font: ^font_t, baseline_tag: ot_layout_baseline_tag_t, direction: direction_t, script_tag: tag_t, language_tag: tag_t, coord: ^position_t) -> bool_t ---
	// Fetches a baseline value from the font.
	//
	// This function is like hb_ot_layout_get_baseline() but takes
	// #hb_script_t and #hb_language_t instead of OpenType #hb_tag_t.
	@(link_name = "hb_ot_layout_get_baseline2")
	ot_layout_get_baseline2_c :: proc(font: ^font_t, baseline_tag: ot_layout_baseline_tag_t, direction: direction_t, script: script_t, language: language_t, coord: ^position_t) -> bool_t ---
	// Fetches a baseline value from the font, and synthesizes
	// it if the font does not have it.
	@(link_name = "hb_ot_layout_get_baseline_with_fallback")
	ot_layout_get_baseline_with_fallback_c :: proc(font: ^font_t, baseline_tag: ot_layout_baseline_tag_t, direction: direction_t, script_tag: tag_t, language_tag: tag_t, coord: ^position_t) ---
	// Fetches a baseline value from the font, and synthesizes
	// it if the font does not have it.
	//
	// This function is like hb_ot_layout_get_baseline_with_fallback() but takes
	// #hb_script_t and #hb_language_t instead of OpenType #hb_tag_t.
	@(link_name = "hb_ot_layout_get_baseline_with_fallback2")
	ot_layout_get_baseline_with_fallback2_c :: proc(font: ^font_t, baseline_tag: ot_layout_baseline_tag_t, direction: direction_t, script: script_t, language: language_t, coord: ^position_t) ---
	// Fetches script/language-specific font extents.  These values are
	// looked up in the `BASE` table's `MinMax` records.
	//
	// If no such extents are found, the default extents for the font are
	// fetched. As such, the return value of this function can for the
	// most part be ignored.  Note that the per-script/language extents
	// do not have a line-gap value, and the line-gap is set to zero in
	// that case.
	@(link_name = "hb_ot_layout_get_font_extents")
	ot_layout_get_font_extents_c :: proc(font: ^font_t, direction: direction_t, script_tag: tag_t, language_tag: tag_t, extents: ^font_extents_t) -> bool_t ---
	// Fetches script/language-specific font extents.  These values are
	// looked up in the `BASE` table's `MinMax` records.
	//
	// If no such extents are found, the default extents for the font are
	// fetched. As such, the return value of this function can for the
	// most part be ignored.  Note that the per-script/language extents
	// do not have a line-gap value, and the line-gap is set to zero in
	// that case.
	//
	// This function is like hb_ot_layout_get_font_extents() but takes
	// #hb_script_t and #hb_language_t instead of OpenType #hb_tag_t.
	@(link_name = "hb_ot_layout_get_font_extents2")
	ot_layout_get_font_extents2_c :: proc(font: ^font_t, direction: direction_t, script: script_t, language: language_t, extents: ^font_extents_t) -> bool_t ---
	// Fetches the GDEF class of the requested glyph in the specified face.
	@(link_name = "hb_ot_layout_get_glyph_class")
	ot_layout_get_glyph_class :: proc(face: ^face_t, glyph: codepoint_t) -> ot_layout_glyph_class_t ---
	// Retrieves the set of all glyphs from the face that belong to the requested
	// glyph class in the face's GDEF table.
	@(link_name = "hb_ot_layout_get_glyphs_in_class")
	ot_layout_get_glyphs_in_class_c :: proc(face: ^face_t, klass: ot_layout_glyph_class_t, glyphs: ^set_t) ---
	// Fetches the dominant horizontal baseline tag used by @script.
	@(link_name = "hb_ot_layout_get_horizontal_baseline_tag_for_script")
	ot_layout_get_horizontal_baseline_tag_for_script :: proc(script: script_t) -> ot_layout_baseline_tag_t ---
	// Fetches a list of the caret positions defined for a ligature glyph in the GDEF
	// table of the font. The list returned will begin at the offset provided.
	//
	// Note that a ligature that is formed from n characters will have n-1
	// caret positions. The first character is not represented in the array,
	// since its caret position is the glyph position.
	//
	// The positions returned by this function are 'unshaped', and will have to
	// be fixed up for kerning that may be applied to the ligature glyph.
	@(link_name = "hb_ot_layout_get_ligature_carets")
	ot_layout_get_ligature_carets :: proc(font: ^font_t, direction: direction_t, glyph: codepoint_t, start_offset: c.uint, caret_count: ^c.uint, caret_array: [^]position_t) -> c.uint ---
	// Fetches optical-size feature data (i.e., the `size` feature from GPOS). Note that
	// the subfamily_id and the subfamily name string (accessible via the subfamily_name_id)
	// as used here are defined as pertaining only to fonts within a font family that differ
	// specifically in their respective size ranges; other ways to differentiate fonts within
	// a subfamily are not covered by the `size` feature.
	//
	// For more information on this distinction, see the [`size` feature documentation](
	// https://docs.microsoft.com/en-us/typography/opentype/spec/features_pt#tag-size).
	@(link_name = "hb_ot_layout_get_size_params")
	ot_layout_get_size_params_c :: proc(face: ^face_t, design_size: ^c.uint, subfamily_id: ^c.uint, subfamily_name_id: ^ot_name_id_t, range_start: ^c.uint, range_end: ^c.uint) -> bool_t ---
	// Tests whether a face has any glyph classes defined in its GDEF table.
	@(link_name = "hb_ot_layout_has_glyph_classes")
	ot_layout_has_glyph_classes :: proc(face: ^face_t) -> bool_t ---
	// Tests whether the specified face includes any GPOS positioning.
	@(link_name = "hb_ot_layout_has_positioning")
	ot_layout_has_positioning :: proc(face: ^face_t) -> bool_t ---
	// Tests whether the specified face includes any GSUB substitutions.
	@(link_name = "hb_ot_layout_has_substitution")
	ot_layout_has_substitution :: proc(face: ^face_t) -> bool_t ---
	// Fetches the index of a given feature tag in the specified face's GSUB table
	// or GPOS table, underneath the specified script and language.
	@(link_name = "hb_ot_layout_language_find_feature")
	ot_layout_language_find_feature_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, feature_tag: tag_t, feature_index: ^c.uint) -> bool_t ---
	// Fetches a list of all features in the specified face's GSUB table
	// or GPOS table, underneath the specified script and language. The list
	// returned will begin at the offset provided.
	@(link_name = "hb_ot_layout_language_get_feature_indexes")
	ot_layout_language_get_feature_indexes :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, start_offset: c.uint, feature_count: ^c.uint, feature_indexes: [^]c.uint) -> c.uint ---
	// Fetches a list of all features in the specified face's GSUB table
	// or GPOS table, underneath the specified script and language. The list
	// returned will begin at the offset provided.
	@(link_name = "hb_ot_layout_language_get_feature_tags")
	ot_layout_language_get_feature_tags :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, start_offset: c.uint, feature_count: ^c.uint, feature_tags: [^]tag_t) -> c.uint ---
	// Fetches the tag of a requested feature index in the given face's GSUB or GPOS table,
	// underneath the specified script and language.
	@(link_name = "hb_ot_layout_language_get_required_feature")
	ot_layout_language_get_required_feature_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, feature_index: ^c.uint, feature_tag: ^tag_t) -> bool_t ---
	// Fetches the index of a requested feature in the given face's GSUB or GPOS table,
	// underneath the specified script and language.
	@(link_name = "hb_ot_layout_language_get_required_feature_index")
	ot_layout_language_get_required_feature_index_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_index: c.uint, feature_index: ^c.uint) -> bool_t ---
	// Collects alternates of glyphs from a given GSUB lookup index.
	//
	// For one-to-one GSUB glyph substitutions, this function collects the
	// substituted glyph.
	//
	// For lookups that assign multiple alternates to a glyph, all alternate glyphs are collected.
	//
	// For other lookup types, nothing is performed and `false` is returned.
	//
	// The `alternate_count` mapping will contain the number of alternates for each glyph id.
	// Upon entry, this mapping should contain the glyph ids as keys, and the number of alternates
	// currently known for each glyph id as values.
	//
	// The `alternate_glyphs` mapping will contain the alternate glyph ids for each glyph id.
	// The mapping is encoded in the following way, upon entry and after processing:
	// If G is the glyph id, and A0, A1, ..., A(n-1) are the alternate glyph ids,
	// the mapping will contain the following entries: (G + (i << 24)) -> A(i)
	// for i = 0, 1, ..., n-1 where n is the number of alternates for G as per `alternate_count`.
	@(link_name = "hb_ot_layout_lookup_collect_glyph_alternates")
	ot_layout_lookup_collect_glyph_alternates :: proc(face: ^face_t, lookup_index: c.uint, alternate_count: ^map_t, alternate_glyphs: ^map_t) -> bool_t ---
	// Fetches a list of all glyphs affected by the specified lookup in the
	// specified face's GSUB table or GPOS table.
	@(link_name = "hb_ot_layout_lookup_collect_glyphs")
	ot_layout_lookup_collect_glyphs_c :: proc(face: ^face_t, table_tag: tag_t, lookup_index: c.uint, glyphs_before: ^set_t, glyphs_input: ^set_t, glyphs_after: ^set_t, glyphs_output: ^set_t) ---
	// Fetches alternates of a glyph from a given GSUB lookup index. Note that for one-to-one GSUB
	// glyph substitutions, this function fetches the substituted glyph.
	@(link_name = "hb_ot_layout_lookup_get_glyph_alternates")
	ot_layout_lookup_get_glyph_alternates :: proc(face: ^face_t, lookup_index: c.uint, glyph: codepoint_t, start_offset: c.uint, alternate_count: ^c.uint, alternate_glyphs: [^]codepoint_t) -> c.uint ---
	// Fetches the optical bound of a glyph positioned at the margin of text.
	// The direction identifies which edge of the glyph to query.
	@(link_name = "hb_ot_layout_lookup_get_optical_bound")
	ot_layout_lookup_get_optical_bound :: proc(font: ^font_t, lookup_index: c.uint, direction: direction_t, glyph: codepoint_t) -> position_t ---
	// Compute the transitive closure of glyphs needed for a
	// specified lookup.
	@(link_name = "hb_ot_layout_lookup_substitute_closure")
	ot_layout_lookup_substitute_closure_c :: proc(face: ^face_t, lookup_index: c.uint, glyphs: ^set_t) ---
	// Tests whether a specified lookup in the specified face would
	// trigger a substitution on the given glyph sequence.
	@(link_name = "hb_ot_layout_lookup_would_substitute")
	ot_layout_lookup_would_substitute :: proc(face: ^face_t, lookup_index: c.uint, glyphs: ^codepoint_t, glyphs_length: c.uint, zero_context: bool_t) -> bool_t ---
	// Compute the transitive closure of glyphs needed for all of the
	// provided lookups.
	@(link_name = "hb_ot_layout_lookups_substitute_closure")
	ot_layout_lookups_substitute_closure_c :: proc(face: ^face_t, lookups: ^set_t, glyphs: ^set_t) ---
	// Fetches the index of a given language tag in the specified face's GSUB table
	// or GPOS table, underneath the specified script tag.
	@(link_name = "hb_ot_layout_script_find_language")
	ot_layout_script_find_language :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_tag: tag_t, language_index: ^c.uint) -> bool_t ---
	// Fetches a list of language tags in the given face's GSUB or GPOS table, underneath
	// the specified script index. The list returned will begin at the offset provided.
	@(link_name = "hb_ot_layout_script_get_language_tags")
	ot_layout_script_get_language_tags :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, start_offset: c.uint, language_count: ^c.uint, language_tags: [^]tag_t) -> c.uint ---
	// Fetches the index of the first language tag fom @language_tags that is present
	// in the specified face's GSUB or GPOS table, underneath the specified script
	// index.
	//
	// If none of the given language tags is found, `false` is returned and
	// @language_index is set to the default language index.
	@(link_name = "hb_ot_layout_script_select_language")
	ot_layout_script_select_language_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_count: c.uint, language_tags: ^tag_t, language_index: ^c.uint) -> bool_t ---
	// Fetches the index of the first language tag fom @language_tags that is present
	// in the specified face's GSUB or GPOS table, underneath the specified script
	// index.
	//
	// If none of the given language tags is found, `false` is returned and
	// @language_index is set to #HB_OT_LAYOUT_DEFAULT_LANGUAGE_INDEX and
	// @chosen_language is set to #HB_TAG_NONE.
	@(link_name = "hb_ot_layout_script_select_language2")
	ot_layout_script_select_language2_c :: proc(face: ^face_t, table_tag: tag_t, script_index: c.uint, language_count: c.uint, language_tags: ^tag_t, language_index: ^c.uint, chosen_language: ^tag_t) -> bool_t ---
	// Deprecated since 2.0.0
	@(link_name = "hb_ot_layout_table_choose_script")
	ot_layout_table_choose_script_c :: proc(face: ^face_t, table_tag: tag_t, script_tags: ^tag_t, script_index: ^c.uint, chosen_script: ^tag_t) -> bool_t ---
	// Fetches a list of feature variations in the specified face's GSUB table
	// or GPOS table, at the specified variation coordinates.
	@(link_name = "hb_ot_layout_table_find_feature_variations")
	ot_layout_table_find_feature_variations_c :: proc(face: ^face_t, table_tag: tag_t, coords: ^c.int, num_coords: c.uint, variations_index: ^c.uint) -> bool_t ---
	// Fetches the index if a given script tag in the specified face's GSUB table
	// or GPOS table.
	@(link_name = "hb_ot_layout_table_find_script")
	ot_layout_table_find_script_c :: proc(face: ^face_t, table_tag: tag_t, script_tag: tag_t, script_index: ^c.uint) -> bool_t ---
	// Fetches a list of all feature tags in the given face's GSUB or GPOS table.
	// Note that there might be duplicate feature tags, belonging to different
	// script/language-system pairs of the table.
	@(link_name = "hb_ot_layout_table_get_feature_tags")
	ot_layout_table_get_feature_tags :: proc(face: ^face_t, table_tag: tag_t, start_offset: c.uint, feature_count: ^c.uint, feature_tags: [^]tag_t) -> c.uint ---
	// Fetches the total number of lookups enumerated in the specified
	// face's GSUB table or GPOS table.
	@(link_name = "hb_ot_layout_table_get_lookup_count")
	ot_layout_table_get_lookup_count :: proc(face: ^face_t, table_tag: tag_t) -> c.uint ---
	// Fetches a list of all scripts enumerated in the specified face's GSUB table
	// or GPOS table. The list returned will begin at the offset provided.
	@(link_name = "hb_ot_layout_table_get_script_tags")
	ot_layout_table_get_script_tags :: proc(face: ^face_t, table_tag: tag_t, start_offset: c.uint, script_count: ^c.uint, script_tags: [^]tag_t) -> c.uint ---
	// Selects an OpenType script for @table_tag from the @script_tags array.
	//
	// If the table does not have any of the requested scripts, then `DFLT`,
	// `dflt`, and `latn` tags are tried in that order. If the table still does not
	// have any of these scripts, @script_index is set to
	// #HB_OT_LAYOUT_NO_SCRIPT_INDEX and @chosen_script is set to #HB_TAG_NONE.
	@(link_name = "hb_ot_layout_table_select_script")
	ot_layout_table_select_script_c :: proc(face: ^face_t, table_tag: tag_t, script_count: c.uint, script_tags: ^tag_t, script_index: ^c.uint, chosen_script: ^tag_t) -> bool_t ---
	// Fetches the specified math constant. For most constants, the value returned
	// is an #hb_position_t.
	//
	// However, if the requested constant is #HB_OT_MATH_CONSTANT_SCRIPT_PERCENT_SCALE_DOWN,
	// #HB_OT_MATH_CONSTANT_SCRIPT_SCRIPT_PERCENT_SCALE_DOWN or
	// #HB_OT_MATH_CONSTANT_RADICAL_DEGREE_BOTTOM_RAISE_PERCENT, then the return value is
	// an integer between 0 and 100 representing that percentage.
	@(link_name = "hb_ot_math_get_constant")
	ot_math_get_constant :: proc(font: ^font_t, constant: ot_math_constant_t) -> position_t ---
	// Fetches the GlyphAssembly for the specified font, glyph index, and direction.
	// Returned are a list of #hb_ot_math_glyph_part_t glyph parts that can be
	// used to draw the glyph and an italics-correction value (if one is defined
	// in the font).
	//
	// <note>The @direction parameter is only used to select between horizontal
	// or vertical directions for the construction. Even though all #hb_direction_t
	// values are accepted, only the result of #HB_DIRECTION_IS_HORIZONTAL is
	// considered.</note>
	@(link_name = "hb_ot_math_get_glyph_assembly")
	ot_math_get_glyph_assembly :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, start_offset: c.uint, parts_count: ^c.uint, parts: [^]ot_math_glyph_part_t, italics_correction: ^position_t) -> c.uint ---
	// Fetches an italics-correction value (if one exists) for the specified
	// glyph index.
	@(link_name = "hb_ot_math_get_glyph_italics_correction")
	ot_math_get_glyph_italics_correction :: proc(font: ^font_t, glyph: codepoint_t) -> position_t ---
	// Fetches the math kerning (cut-ins) value for the specified font, glyph index, and
	// @kern.
	//
	// If the MathKern table is found, the function examines it to find a height
	// value that is greater or equal to @correction_height. If such a height
	// value is found, corresponding kerning value from the table is returned. If
	// no such height value is found, the last kerning value is returned.
	@(link_name = "hb_ot_math_get_glyph_kerning")
	ot_math_get_glyph_kerning :: proc(font: ^font_t, glyph: codepoint_t, kern: ot_math_kern_t, correction_height: position_t) -> position_t ---
	// Fetches the raw MathKern (cut-in) data for the specified font, glyph index,
	// and @kern. The corresponding list of kern values and correction heights is
	// returned as a list of #hb_ot_math_kern_entry_t structs.
	//
	// See also #hb_ot_math_get_glyph_kerning, which handles selecting the
	// appropriate kern value for a given correction height.
	//
	// <note>For a glyph with @n defined kern values (where @n > 0), there are only
	// @n−1 defined correction heights, as each correction height defines a boundary
	// past which the next kern value should be selected. Therefore, only the
	// #hb_ot_math_kern_entry_t.kern_value of the uppermost #hb_ot_math_kern_entry_t
	// actually comes from the font; its corresponding
	// #hb_ot_math_kern_entry_t.max_correction_height is always set to
	// <code>INT32_MAX</code>.</note>
	@(link_name = "hb_ot_math_get_glyph_kernings")
	ot_math_get_glyph_kernings :: proc(font: ^font_t, glyph: codepoint_t, kern: ot_math_kern_t, start_offset: c.uint, entries_count: ^c.uint, kern_entries: [^]ot_math_kern_entry_t) -> c.uint ---
	// Fetches a top-accent-attachment value (if one exists) for the specified
	// glyph index.
	//
	// For any glyph that does not have a top-accent-attachment value - that is,
	// a glyph not covered by the `MathTopAccentAttachment` table (or, when
	// @font has no `MathTopAccentAttachment` table or no `MATH` table, any
	// glyph) - the function synthesizes a value, returning the position at
	// one-half the glyph's advance width.
	@(link_name = "hb_ot_math_get_glyph_top_accent_attachment")
	ot_math_get_glyph_top_accent_attachment :: proc(font: ^font_t, glyph: codepoint_t) -> position_t ---
	// Fetches the MathGlyphConstruction for the specified font, glyph index, and
	// direction. The corresponding list of size variants is returned as a list of
	// #hb_ot_math_glyph_variant_t structs.
	//
	// <note>The @direction parameter is only used to select between horizontal
	// or vertical directions for the construction. Even though all #hb_direction_t
	// values are accepted, only the result of #HB_DIRECTION_IS_HORIZONTAL is
	// considered.</note>
	@(link_name = "hb_ot_math_get_glyph_variants")
	ot_math_get_glyph_variants :: proc(font: ^font_t, glyph: codepoint_t, direction: direction_t, start_offset: c.uint, variants_count: ^c.uint, variants: [^]ot_math_glyph_variant_t) -> c.uint ---
	// Fetches the MathVariants table for the specified font and returns the
	// minimum overlap of connecting glyphs that are required to draw a glyph
	// assembly in the specified direction.
	//
	// <note>The @direction parameter is only used to select between horizontal
	// or vertical directions for the construction. Even though all #hb_direction_t
	// values are accepted, only the result of #HB_DIRECTION_IS_HORIZONTAL is
	// considered.</note>
	@(link_name = "hb_ot_math_get_min_connector_overlap")
	ot_math_get_min_connector_overlap :: proc(font: ^font_t, direction: direction_t) -> position_t ---
	// Tests whether a face has a `MATH` table.
	@(link_name = "hb_ot_math_has_data")
	ot_math_has_data :: proc(face: ^face_t) -> bool_t ---
	// Tests whether the given glyph index is an extended shape in the face.
	@(link_name = "hb_ot_math_is_glyph_extended_shape")
	ot_math_is_glyph_extended_shape :: proc(face: ^face_t, glyph: codepoint_t) -> bool_t ---
	// Fetches all available feature types.
	@(link_name = "hb_ot_meta_get_entry_tags")
	ot_meta_get_entry_tags :: proc(face: ^face_t, start_offset: c.uint, entries_count: ^c.uint, entries: [^]ot_meta_tag_t) -> c.uint ---
	// It fetches metadata entry of a given tag from a font.
	// return transfer: full, nullable: false
	@(link_name = "hb_ot_meta_reference_entry")
	ot_meta_reference_entry :: proc(face: ^face_t, meta_tag: ot_meta_tag_t) -> ^blob_t ---
	// Fetches metrics value corresponding to @metrics_tag from @font.
	@(link_name = "hb_ot_metrics_get_position")
	ot_metrics_get_position_c :: proc(font: ^font_t, metrics_tag: ot_metrics_tag_t, position: ^position_t) -> bool_t ---
	// Fetches metrics value corresponding to @metrics_tag from @font,
	// and synthesizes a value if it the value is missing in the font.
	@(link_name = "hb_ot_metrics_get_position_with_fallback")
	ot_metrics_get_position_with_fallback_c :: proc(font: ^font_t, metrics_tag: ot_metrics_tag_t, position: ^position_t) ---
	// Fetches metrics value corresponding to @metrics_tag from @font with the
	// current font variation settings applied.
	@(link_name = "hb_ot_metrics_get_variation")
	ot_metrics_get_variation :: proc(font: ^font_t, metrics_tag: ot_metrics_tag_t) -> c.float ---
	// Fetches horizontal metrics value corresponding to @metrics_tag from @font
	// with the current font variation settings applied.
	@(link_name = "hb_ot_metrics_get_x_variation")
	ot_metrics_get_x_variation :: proc(font: ^font_t, metrics_tag: ot_metrics_tag_t) -> position_t ---
	// Fetches vertical metrics value corresponding to @metrics_tag from @font with
	// the current font variation settings applied.
	@(link_name = "hb_ot_metrics_get_y_variation")
	ot_metrics_get_y_variation :: proc(font: ^font_t, metrics_tag: ot_metrics_tag_t) -> position_t ---
	// Fetches a font name from the OpenType 'name' table.
	// If @language is #HB_LANGUAGE_INVALID, English ("en") is assumed.
	// Returns string in UTF-16 encoding. A NUL terminator is always written
	// for convenience, and isn't included in the output @text_size.
	@(link_name = "hb_ot_name_get_utf16")
	ot_name_get_utf16 :: proc(face: ^face_t, name_id: ot_name_id_t, language: language_t, text_size: ^c.uint, text: [^]u16) -> c.uint ---
	// Fetches a font name from the OpenType 'name' table.
	// If @language is #HB_LANGUAGE_INVALID, English ("en") is assumed.
	// Returns string in UTF-32 encoding. A NUL terminator is always written
	// for convenience, and isn't included in the output @text_size.
	@(link_name = "hb_ot_name_get_utf32")
	ot_name_get_utf32 :: proc(face: ^face_t, name_id: ot_name_id_t, language: language_t, text_size: ^c.uint, text: [^]u32) -> c.uint ---
	// Fetches a font name from the OpenType 'name' table.
	// If @language is #HB_LANGUAGE_INVALID, English ("en") is assumed.
	// Returns string in UTF-8 encoding. A NUL terminator is always written
	// for convenience, and isn't included in the output @text_size.
	@(link_name = "hb_ot_name_get_utf8")
	ot_name_get_utf8 :: proc(face: ^face_t, name_id: ot_name_id_t, language: language_t, text_size: ^c.uint, text: [^]cstring) -> c.uint ---
	// Enumerates all available name IDs and language combinations. Returned
	// array is owned by the @face and should not be modified.  It can be
	// used as long as @face is alive.
	@(link_name = "hb_ot_name_list_names")
	ot_name_list_names_c :: proc(face: ^face_t, num_entries: ^c.uint) -> [^]ot_name_entry_t ---
	// Returns the serial number of the current internal buffer format.
	// See #HB_OT_SHAPE_BUFFER_FORMAT_SERIAL for more information.
	@(link_name = "hb_ot_shape_get_buffer_format_serial")
	ot_shape_get_buffer_format_serial :: proc() -> c.uint ---
	// Computes the transitive closure of glyphs needed for a specified
	// input buffer under the given font and feature list. The closure is
	// computed as a set, not as a list.
	@(link_name = "hb_ot_shape_glyphs_closure")
	ot_shape_glyphs_closure_c :: proc(font: ^font_t, buffer: ^buffer_t, features: [^]feature_t, num_features: c.uint, glyphs: ^set_t) ---
	// Computes the complete set of GSUB or GPOS lookups that are applicable
	// under a given @shape_plan.
	@(link_name = "hb_ot_shape_plan_collect_lookups")
	ot_shape_plan_collect_lookups_c :: proc(shape_plan: ^shape_plan_t, table_tag: tag_t, lookup_indexes: ^set_t) ---
	// Fetches the list of OpenType feature tags enabled for a shaping plan, if possible.
	@(link_name = "hb_ot_shape_plan_get_feature_tags")
	ot_shape_plan_get_feature_tags :: proc(shape_plan: ^shape_plan_t, start_offset: c.uint, tag_count: ^c.uint, tags: [^]tag_t) -> c.uint ---
	// Converts an #hb_language_t to an #hb_tag_t.
	@(link_name = "hb_ot_tag_from_language")
	ot_tag_from_language :: proc(language: language_t) -> tag_t ---
	// Converts a language tag to an #hb_language_t.
	// return transfer: none, nullable: true
	@(link_name = "hb_ot_tag_to_language")
	ot_tag_to_language :: proc(tag: tag_t) -> language_t ---
	// Converts a script tag to an #hb_script_t.
	@(link_name = "hb_ot_tag_to_script")
	ot_tag_to_script :: proc(tag: tag_t) -> script_t ---
	// Converts an #hb_script_t to script tags.
	@(link_name = "hb_ot_tags_from_script")
	ot_tags_from_script_c :: proc(script: script_t, script_tag_1: ^tag_t, script_tag_2: ^tag_t) ---
	// Converts an #hb_script_t and an #hb_language_t to script and language tags.
	@(link_name = "hb_ot_tags_from_script_and_language")
	ot_tags_from_script_and_language :: proc(script: script_t, language: language_t, script_count: ^c.uint, script_tags: ^tag_t, language_count: ^c.uint, language_tags: ^tag_t) ---
	// Converts a script tag and a language tag to an #hb_script_t and an
	// #hb_language_t.
	@(link_name = "hb_ot_tags_to_script_and_language")
	ot_tags_to_script_and_language_c :: proc(script_tag: tag_t, language_tag: tag_t, script: ^script_t, language: ^language_t) ---
	// Fetches the variation-axis information corresponding to the specified axis tag
	// in the specified face.
	@(link_name = "hb_ot_var_find_axis")
	ot_var_find_axis_c :: proc(face: ^face_t, axis_tag: tag_t, axis_index: ^c.uint, axis_info: ^ot_var_axis_t) -> bool_t ---
	// Fetches the variation-axis information corresponding to the specified axis tag
	// in the specified face.
	@(link_name = "hb_ot_var_find_axis_info")
	ot_var_find_axis_info_c :: proc(face: ^face_t, axis_tag: tag_t, axis_info: ^ot_var_axis_info_t) -> bool_t ---
	// Fetches a list of all variation axes in the specified face. The list returned will begin
	// at the offset provided.
	@(link_name = "hb_ot_var_get_axes")
	ot_var_get_axes :: proc(face: ^face_t, start_offset: c.uint, axes_count: ^c.uint, axes_array: [^]ot_var_axis_t) -> c.uint ---
	// Fetches the number of OpenType variation axes included in the face.
	@(link_name = "hb_ot_var_get_axis_count")
	ot_var_get_axis_count :: proc(face: ^face_t) -> c.uint ---
	// Fetches a list of all variation axes in the specified face. The list returned will begin
	// at the offset provided.
	@(link_name = "hb_ot_var_get_axis_infos")
	ot_var_get_axis_infos :: proc(face: ^face_t, start_offset: c.uint, axes_count: ^c.uint, axes_array: [^]ot_var_axis_info_t) -> c.uint ---
	// Fetches the number of named instances included in the face.
	@(link_name = "hb_ot_var_get_named_instance_count")
	ot_var_get_named_instance_count :: proc(face: ^face_t) -> c.uint ---
	// Tests whether a face includes any OpenType variation data in the `fvar` table.
	@(link_name = "hb_ot_var_has_data")
	ot_var_has_data :: proc(face: ^face_t) -> bool_t ---
	// Fetches the design-space coordinates corresponding to the given
	// named instance in the face.
	@(link_name = "hb_ot_var_named_instance_get_design_coords")
	ot_var_named_instance_get_design_coords :: proc(face: ^face_t, instance_index: c.uint, coords_length: ^c.uint, coords: [^]c.float) -> c.uint ---
	// Fetches the `name` table Name ID that provides display names for
	// the "PostScript name" defined for the given named instance in the face.
	@(link_name = "hb_ot_var_named_instance_get_postscript_name_id")
	ot_var_named_instance_get_postscript_name_id :: proc(face: ^face_t, instance_index: c.uint) -> ot_name_id_t ---
	// Fetches the `name` table Name ID that provides display names for
	// the "Subfamily name" defined for the given named instance in the face.
	@(link_name = "hb_ot_var_named_instance_get_subfamily_name_id")
	ot_var_named_instance_get_subfamily_name_id :: proc(face: ^face_t, instance_index: c.uint) -> ot_name_id_t ---
	// Normalizes the given design-space coordinates. The minimum and maximum
	// values for the axis are mapped to the interval [-1,1], with the default
	// axis value mapped to 0.
	//
	// The normalized values have 14 bits of fixed-point sub-integer precision as per
	// OpenType specification.
	//
	// Any additional scaling defined in the face's `avar` table is also
	// applied, as described at https://docs.microsoft.com/en-us/typography/opentype/spec/avar
	//
	// Note: @coords_length must be the same as the number of axes in the face, as
	// for example returned by hb_ot_var_get_axis_count().
	// Otherwise, the behavior is undefined.
	@(link_name = "hb_ot_var_normalize_coords")
	ot_var_normalize_coords_c :: proc(face: ^face_t, coords_length: c.uint, design_coords: ^c.float, normalized_coords: ^c.int) ---
	// Normalizes all of the coordinates in the given list of variation axes.
	@(link_name = "hb_ot_var_normalize_variations")
	ot_var_normalize_variations :: proc(face: ^face_t, variations: ^variation_t, variations_length: c.uint, coords: [^]c.int, coords_length: ^c.uint) ---
	// Perform a "color" paint operation.
	@(link_name = "hb_paint_color")
	paint_color :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, is_foreground: bool_t, color: color_t) ---
	// Perform a "color-glyph" paint operation.
	@(link_name = "hb_paint_color_glyph")
	paint_color_glyph :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, glyph: codepoint_t, font: ^font_t) -> bool_t ---
	// Gets the custom palette override color for @color_index.
	@(link_name = "hb_paint_custom_palette_color")
	paint_custom_palette_color_c :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, color_index: c.uint, color: ^color_t) -> bool_t ---
	// Perform a "fill-glyph" paint operation: fill the glyph's shape
	// with a solid color.
	@(link_name = "hb_paint_fill_glyph")
	paint_fill_glyph :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, glyph: codepoint_t, font: ^font_t, is_foreground: bool_t, color: color_t) ---
	// Creates a new #hb_paint_funcs_t structure of paint functions.
	//
	// The initial reference count of 1 should be released with hb_paint_funcs_destroy()
	// when you are done using the #hb_paint_funcs_t. This function never returns
	// `NULL`. If memory cannot be allocated, a special singleton #hb_paint_funcs_t
	// object will be returned.
	// return transfer: full, nullable: false
	@(link_name = "hb_paint_funcs_create")
	paint_funcs_create :: proc() -> ^paint_funcs_t ---
	// Fetches the singleton empty paint-functions structure.
	// return transfer: full, nullable: false
	@(link_name = "hb_paint_funcs_get_empty")
	paint_funcs_get_empty :: proc() -> ^paint_funcs_t ---
	// Tests whether a paint-functions structure is immutable.
	@(link_name = "hb_paint_funcs_is_immutable")
	paint_funcs_is_immutable :: proc(funcs: ^paint_funcs_t) -> bool_t ---
	// Makes a paint-functions structure immutable.
	//
	// After this call, all attempts to set one of the callbacks
	// on @funcs will fail.
	@(link_name = "hb_paint_funcs_make_immutable")
	paint_funcs_make_immutable :: proc(funcs: ^paint_funcs_t) ---
	// Sets the paint-color callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_color_func")
	paint_funcs_set_color_func :: proc(funcs: ^paint_funcs_t, func: paint_color_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the color-glyph callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_color_glyph_func")
	paint_funcs_set_color_glyph_func :: proc(funcs: ^paint_funcs_t, func: paint_color_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the custom-palette-color callback on @funcs.
	@(link_name = "hb_paint_funcs_set_custom_palette_color_func")
	paint_funcs_set_custom_palette_color_func :: proc(funcs: ^paint_funcs_t, func: paint_custom_palette_color_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the fill-glyph callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_fill_glyph_func")
	paint_funcs_set_fill_glyph_func :: proc(funcs: ^paint_funcs_t, func: paint_fill_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the paint-image callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_image_func")
	paint_funcs_set_image_func :: proc(funcs: ^paint_funcs_t, func: paint_image_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the linear-gradient callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_linear_gradient_func")
	paint_funcs_set_linear_gradient_func :: proc(funcs: ^paint_funcs_t, func: paint_linear_gradient_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the pop-clip callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_pop_clip_func")
	paint_funcs_set_pop_clip_func :: proc(funcs: ^paint_funcs_t, func: paint_pop_clip_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the pop-group callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_pop_group_func")
	paint_funcs_set_pop_group_func :: proc(funcs: ^paint_funcs_t, func: paint_pop_group_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the pop-transform callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_pop_transform_func")
	paint_funcs_set_pop_transform_func :: proc(funcs: ^paint_funcs_t, func: paint_pop_transform_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-clip-glyph callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_clip_glyph_func")
	paint_funcs_set_push_clip_glyph_func :: proc(funcs: ^paint_funcs_t, func: paint_push_clip_glyph_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-clip-path-end callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_clip_path_end_func")
	paint_funcs_set_push_clip_path_end_func :: proc(funcs: ^paint_funcs_t, func: paint_push_clip_path_end_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-clip-path-start callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_clip_path_start_func")
	paint_funcs_set_push_clip_path_start_func :: proc(funcs: ^paint_funcs_t, func: paint_push_clip_path_start_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-clip-rect callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_clip_rectangle_func")
	paint_funcs_set_push_clip_rectangle_func :: proc(funcs: ^paint_funcs_t, func: paint_push_clip_rectangle_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-group-for callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_group_for_func")
	paint_funcs_set_push_group_for_func :: proc(funcs: ^paint_funcs_t, func: paint_push_group_for_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-group callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_group_func")
	paint_funcs_set_push_group_func :: proc(funcs: ^paint_funcs_t, func: paint_push_group_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the push-transform callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_push_transform_func")
	paint_funcs_set_push_transform_func :: proc(funcs: ^paint_funcs_t, func: paint_push_transform_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the radial-gradient callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_radial_gradient_func")
	paint_funcs_set_radial_gradient_func :: proc(funcs: ^paint_funcs_t, func: paint_radial_gradient_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the sweep-gradient callback on the paint functions struct.
	@(link_name = "hb_paint_funcs_set_sweep_gradient_func")
	paint_funcs_set_sweep_gradient_func :: proc(funcs: ^paint_funcs_t, func: paint_sweep_gradient_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Perform a "image" paint operation.
	@(link_name = "hb_paint_image")
	paint_image :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, image: ^blob_t, width: c.uint, height: c.uint, format: tag_t, slant: c.float, extents: ^glyph_extents_t) ---
	// Perform a "linear-gradient" paint operation.
	@(link_name = "hb_paint_linear_gradient")
	paint_linear_gradient :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, color_line: ^color_line_t, x0: c.float, y0: c.float, x1: c.float, y1: c.float, x2: c.float, y2: c.float) ---
	// Sorts @stops by offset and rescales offsets into [0, 1] in
	// place.  Writes the original (min, max) to @min / @max so the
	// caller can shift the gradient geometry (axis endpoints for
	// linear, centers+radii for radial, start+end angles for sweep)
	// to keep the rendered gradient visually unchanged after the
	// rescale.  Empty input is safe: both out-parameters set to 0.
	@(link_name = "hb_paint_normalize_color_line")
	paint_normalize_color_line :: proc(stops: [^]color_stop_t, len_: ^c.uint, min_: ^c.float, max_: ^c.float) ---
	// Perform a "pop-clip" paint operation.
	@(link_name = "hb_paint_pop_clip")
	paint_pop_clip :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr) ---
	// Perform a "pop-group" paint operation.
	@(link_name = "hb_paint_pop_group")
	paint_pop_group :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, mode: paint_composite_mode_t) ---
	// Perform a "pop-transform" paint operation.
	@(link_name = "hb_paint_pop_transform")
	paint_pop_transform :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr) ---
	// Perform a "push-clip-glyph" paint operation.
	@(link_name = "hb_paint_push_clip_glyph")
	paint_push_clip_glyph :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, glyph: codepoint_t, font: ^font_t) ---
	// Signal that the arbitrary-clip path started by
	// hb_paint_push_clip_path_start() is fully drawn.  The
	// accumulated path now acts as a clip on the paint context
	// until a matching hb_paint_pop_clip() call.
	@(link_name = "hb_paint_push_clip_path_end")
	paint_push_clip_path_end :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr) ---
	// Begin clipping to an arbitrary path.  Returns an
	// #hb_draw_funcs_t owned by the backend (the caller must not
	// free it) that the caller uses to emit the clip outline via
	// hb_draw_*() calls, using the returned @draw_data as the
	// draw data.  The returned draw funcs and draw data are only
	// valid until the matching hb_paint_push_clip_path_end() call;
	// no other paint calls should be made between start and end
	// except hb_draw_*() on the returned funcs.  Finish the path
	// with hb_paint_push_clip_path_end(); pop the clip later
	// with hb_paint_pop_clip().
	//
	// Usage:
	//
	// |[<!-- language="plain" -->
	// hb_draw_funcs_t *df = hb_paint_push_clip_path_start (pf, pd, &dd);
	// hb_draw_move_to (df, dd, NULL, ...);
	// hb_draw_line_to (df, dd, NULL, ...);
	// ...
	// hb_draw_close_path (df, dd, NULL);
	// hb_paint_push_clip_path_end (pf, pd);
	// /&ast; paint ops here are clipped to the emitted path &ast;/
	// hb_paint_pop_clip (pf, pd);
	// ]|
	@(link_name = "hb_paint_push_clip_path_start")
	paint_push_clip_path_start_c :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, draw_data: ^^rawptr) -> ^draw_funcs_t ---
	// Perform a "push-clip-rect" paint operation.
	@(link_name = "hb_paint_push_clip_rectangle")
	paint_push_clip_rectangle :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, xmin: c.float, ymin: c.float, xmax: c.float, ymax: c.float) ---
	// Push the transform reflecting the font's scale and slant
	// settings onto the paint functions.
	@(link_name = "hb_paint_push_font_transform")
	paint_push_font_transform :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, font: ^font_t) ---
	// Perform a "push-group" paint operation.
	@(link_name = "hb_paint_push_group")
	paint_push_group :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr) ---
	// Perform a "push-group" paint operation, with the compositing
	// mode known in advance.  By default, this calls
	// hb_paint_push_group().
	@(link_name = "hb_paint_push_group_for")
	paint_push_group_for :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, mode: paint_composite_mode_t) ---
	// Push the inverse of the transform reflecting the font's
	// scale and slant settings onto the paint functions.
	@(link_name = "hb_paint_push_inverse_font_transform")
	paint_push_inverse_font_transform :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, font: ^font_t) ---
	// Perform a "push-transform" paint operation.
	@(link_name = "hb_paint_push_transform")
	paint_push_transform :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, xx: c.float, yx: c.float, xy: c.float, yy: c.float, dx: c.float, dy: c.float) ---
	// Perform a "radial-gradient" paint operation.
	@(link_name = "hb_paint_radial_gradient")
	paint_radial_gradient :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, color_line: ^color_line_t, x0: c.float, y0: c.float, r0: c.float, x1: c.float, y1: c.float, r1: c.float) ---
	// Reduces a COLRv1 linear gradient's 3-anchor spec (P0=color
	// stop 0, P1=color stop 1, P2=rotation reference) to the
	// 2-point axis (P0, P1') used by SVG / cairo / most software
	// renderers.  P1' is the foot of P1 on the line through P0
	// perpendicular to (P2 - P0); the resulting axis is the
	// gradient's actual direction (perpendicular to the rotation
	// line).  Degenerate (P0 == P2) passes through unchanged.
	@(link_name = "hb_paint_reduce_linear_anchors")
	paint_reduce_linear_anchors_c :: proc(x0: c.float, y0: c.float, x1: c.float, y1: c.float, x2: c.float, y2: c.float, xx0: ^c.float, yy0: ^c.float, xx1: ^c.float, yy1: ^c.float) ---
	// Perform a "sweep-gradient" paint operation.
	@(link_name = "hb_paint_sweep_gradient")
	paint_sweep_gradient :: proc(funcs: ^paint_funcs_t, paint_data: ^rawptr, color_line: ^color_line_t, x0: c.float, y0: c.float, start_angle: c.float, end_angle: c.float) ---
	// Iterates the full 0..2π sweep produced by a color-stop list,
	// invoking @emit_patch once per (start, end) angular segment.
	// Handles #HB_PAINT_EXTEND_PAD, #HB_PAINT_EXTEND_REPEAT, and
	// #HB_PAINT_EXTEND_REFLECT.  Stops must be pre-sorted by
	// offset; use hb_paint_normalize_color_line() first if they
	// aren't.
	@(link_name = "hb_paint_sweep_gradient_tiles")
	paint_sweep_gradient_tiles :: proc(stops: [^]color_stop_t, n_stops: ^c.uint, extend: paint_extend_t, start_angle: c.float, end_angle: c.float, emit_patch: paint_sweep_gradient_tile_func_t, user_data: ^rawptr) ---
	// Reallocates the memory pointed to by @ptr to @size bytes, using the
	// allocator set at compile-time. Typically just realloc().
	// return transfer: none, nullable: true
	@(link_name = "hb_realloc")
	realloc :: proc(ptr: ^rawptr, size: c.size_t) -> ^rawptr ---
	// Converts an ISO 15924 script tag to a corresponding #hb_script_t.
	@(link_name = "hb_script_from_iso15924_tag")
	script_from_iso15924_tag :: proc(tag: tag_t) -> script_t ---
	// Converts a string @str representing an ISO 15924 script tag to a
	// corresponding #hb_script_t. Shorthand for hb_tag_from_string() then
	// hb_script_from_iso15924_tag().
	@(link_name = "hb_script_from_string")
	script_from_string_c :: proc(str: [^]u8, len_: c.int) -> script_t ---
	// Fetches the #hb_direction_t of a script when it is
	// set horizontally. All right-to-left scripts will return
	// #HB_DIRECTION_RTL. All left-to-right scripts will return
	// #HB_DIRECTION_LTR.
	//
	// Scripts that can be written either right-to-left or
	// left-to-right will return #HB_DIRECTION_INVALID.
	//
	// Unknown scripts will return #HB_DIRECTION_LTR.
	@(link_name = "hb_script_get_horizontal_direction")
	script_get_horizontal_direction :: proc(script: script_t) -> direction_t ---
	// Converts an #hb_script_t to a corresponding ISO 15924 script tag.
	@(link_name = "hb_script_to_iso15924_tag")
	script_to_iso15924_tag :: proc(script: script_t) -> tag_t ---
	// Checks the equality of two #hb_segment_properties_t's.
	@(link_name = "hb_segment_properties_equal")
	segment_properties_equal :: proc(a: ^segment_properties_t, b: ^segment_properties_t) -> bool_t ---
	// Creates a hash representing @p.
	@(link_name = "hb_segment_properties_hash")
	segment_properties_hash :: proc(p: ^segment_properties_t) -> c.uint ---
	// Fills in missing fields of @p from @src in a considered manner.
	//
	// First, if @p does not have direction set, direction is copied from @src.
	//
	// Next, if @p and @src have the same direction (which can be unset), if @p
	// does not have script set, script is copied from @src.
	//
	// Finally, if @p and @src have the same direction and script (which either
	// can be unset), if @p does not have language set, language is copied from
	// @src.
	@(link_name = "hb_segment_properties_overlay")
	segment_properties_overlay :: proc(p: ^segment_properties_t, src: ^segment_properties_t) ---
	// Adds @codepoint to @set.
	@(link_name = "hb_set_add")
	set_add :: proc(set: ^set_t, codepoint: codepoint_t) ---
	// Adds all of the elements from @first to @last
	// (inclusive) to @set.
	@(link_name = "hb_set_add_range")
	set_add_range :: proc(set: ^set_t, first: codepoint_t, last: codepoint_t) ---
	// Adds @num_codepoints codepoints to a set at once.
	// The codepoints array must be in increasing order,
	// with size at least @num_codepoints.
	@(link_name = "hb_set_add_sorted_array")
	set_add_sorted_array_c :: proc(set: ^set_t, sorted_codepoints: [^]codepoint_t, num_codepoints: c.uint) ---
	// Tests whether memory allocation for a set was successful.
	@(link_name = "hb_set_allocation_successful")
	set_allocation_successful :: proc(set: ^set_t) -> bool_t ---
	// Clears out the contents of a set.
	@(link_name = "hb_set_clear")
	set_clear :: proc(set: ^set_t) ---
	// Allocate a copy of @set.
	// return transfer: full, nullable: false
	@(link_name = "hb_set_copy")
	set_copy :: proc(set: ^set_t) -> ^set_t ---
	// Creates a new, initially empty set.
	// return transfer: full, nullable: false
	@(link_name = "hb_set_create")
	set_create :: proc() -> ^set_t ---
	// Removes @codepoint from @set.
	@(link_name = "hb_set_del")
	set_del :: proc(set: ^set_t, codepoint: codepoint_t) ---
	// Removes all of the elements from @first to @last
	// (inclusive) from @set.
	//
	// If @last is #HB_SET_VALUE_INVALID, then all values
	// greater than or equal to @first are removed.
	@(link_name = "hb_set_del_range")
	set_del_range :: proc(set: ^set_t, first: codepoint_t, last: codepoint_t) ---
	// Fetches the singleton empty #hb_set_t.
	// return transfer: full, nullable: false
	@(link_name = "hb_set_get_empty")
	set_get_empty :: proc() -> ^set_t ---
	// Finds the largest element in the set.
	@(link_name = "hb_set_get_max")
	set_get_max :: proc(set: ^set_t) -> codepoint_t ---
	// Finds the smallest element in the set.
	@(link_name = "hb_set_get_min")
	set_get_min :: proc(set: ^set_t) -> codepoint_t ---
	// Returns the number of elements in the set.
	@(link_name = "hb_set_get_population")
	set_get_population :: proc(set: ^set_t) -> c.uint ---
	// Tests whether @codepoint belongs to @set.
	@(link_name = "hb_set_has")
	set_has :: proc(set: ^set_t, codepoint: codepoint_t) -> bool_t ---
	// Creates a hash representing @set.
	@(link_name = "hb_set_hash")
	set_hash :: proc(set: ^set_t) -> c.uint ---
	// Makes @set the intersection of @set and @other.
	@(link_name = "hb_set_intersect")
	set_intersect :: proc(set: ^set_t, other: ^set_t) ---
	// Inverts the contents of @set.
	@(link_name = "hb_set_invert")
	set_invert :: proc(set: ^set_t) ---
	// Tests whether a set is empty (contains no elements).
	@(link_name = "hb_set_is_empty")
	set_is_empty :: proc(set: ^set_t) -> bool_t ---
	// Tests whether @set and @other are equal (contain the same
	// elements).
	@(link_name = "hb_set_is_equal")
	set_is_equal :: proc(set: ^set_t, other: ^set_t) -> bool_t ---
	// Returns whether the set is inverted.
	@(link_name = "hb_set_is_inverted")
	set_is_inverted :: proc(set: ^set_t) -> bool_t ---
	// Tests whether @set is a subset of @larger_set.
	@(link_name = "hb_set_is_subset")
	set_is_subset :: proc(set: ^set_t, larger_set: ^set_t) -> bool_t ---
	// Fetches the next element in @set that is greater than current value of @codepoint.
	//
	// Set @codepoint to #HB_SET_VALUE_INVALID to get started.
	@(link_name = "hb_set_next")
	set_next :: proc(set: ^set_t, codepoint: ^codepoint_t) -> bool_t ---
	// Finds the next element in @set that is greater than @codepoint. Writes out
	// codepoints to @out, until either the set runs out of elements, or @size
	// codepoints are written, whichever comes first.
	@(link_name = "hb_set_next_many")
	set_next_many_c :: proc(set: ^set_t, codepoint: codepoint_t, out: [^]codepoint_t, size: c.uint) -> c.uint ---
	// Fetches the next consecutive range of elements in @set that
	// are greater than current value of @last.
	//
	// Set @last to #HB_SET_VALUE_INVALID to get started.
	@(link_name = "hb_set_next_range")
	set_next_range :: proc(set: ^set_t, first: ^codepoint_t, last: ^codepoint_t) -> bool_t ---
	// Fetches the previous element in @set that is lower than current value of @codepoint.
	//
	// Set @codepoint to #HB_SET_VALUE_INVALID to get started.
	@(link_name = "hb_set_previous")
	set_previous :: proc(set: ^set_t, codepoint: ^codepoint_t) -> bool_t ---
	// Fetches the previous consecutive range of elements in @set that
	// are greater than current value of @last.
	//
	// Set @first to #HB_SET_VALUE_INVALID to get started.
	@(link_name = "hb_set_previous_range")
	set_previous_range :: proc(set: ^set_t, first: ^codepoint_t, last: ^codepoint_t) -> bool_t ---
	// Makes the contents of @set equal to the contents of @other.
	@(link_name = "hb_set_set")
	set_set :: proc(set: ^set_t, other: ^set_t) ---
	// Subtracts the contents of @other from @set.
	@(link_name = "hb_set_subtract")
	set_subtract :: proc(set: ^set_t, other: ^set_t) ---
	// Makes @set the symmetric difference of @set
	// and @other.
	@(link_name = "hb_set_symmetric_difference")
	set_symmetric_difference :: proc(set: ^set_t, other: ^set_t) ---
	// Makes @set the union of @set and @other.
	@(link_name = "hb_set_union")
	set_union :: proc(set: ^set_t, other: ^set_t) ---
	// Shapes @buffer using @font turning its Unicode characters content to
	// positioned glyphs. If @features is not `NULL`, it will be used to control the
	// features applied during shaping. If two @features have the same tag but
	// overlapping ranges the value of the feature with the higher index takes
	// precedence.
	@(link_name = "hb_shape")
	shape_c :: proc(font: ^font_t, buffer: ^buffer_t, features: [^]feature_t, num_features: c.uint) ---
	// See hb_shape() for details. If @shaper_list is not `NULL`, the specified
	// shapers will be used in the given order, otherwise the default shapers list
	// will be used.
	@(link_name = "hb_shape_full")
	shape_full_c :: proc(font: ^font_t, buffer: ^buffer_t, features: [^]feature_t, num_features: c.uint, shaper_list: [^]cstring) -> bool_t ---
	// Retrieves the list of shapers supported by HarfBuzz.
	@(link_name = "hb_shape_list_shapers")
	shape_list_shapers :: proc() -> [^]cstring ---
	// Constructs a shaping plan for a combination of @face, @user_features, @props,
	// and @shaper_list.
	// return transfer: full, nullable: false
	@(link_name = "hb_shape_plan_create")
	shape_plan_create_c :: proc(face: ^face_t, props: ^segment_properties_t, user_features: [^]feature_t, num_user_features: c.uint, shaper_list: [^]cstring) -> ^shape_plan_t ---
	// The variable-font version of #hb_shape_plan_create.
	// Constructs a shaping plan for a combination of @face, @user_features, @props,
	// and @shaper_list, plus the variation-space coordinates @coords.
	// return transfer: full, nullable: false
	@(link_name = "hb_shape_plan_create2")
	shape_plan_create2_c :: proc(face: ^face_t, props: ^segment_properties_t, user_features: [^]feature_t, num_user_features: c.uint, coords: [^]c.int, num_coords: c.uint, shaper_list: [^]cstring) -> ^shape_plan_t ---
	// Creates a cached shaping plan suitable for reuse, for a combination
	// of @face, @user_features, @props, and @shaper_list.
	// return transfer: full, nullable: false
	@(link_name = "hb_shape_plan_create_cached")
	shape_plan_create_cached_c :: proc(face: ^face_t, props: ^segment_properties_t, user_features: [^]feature_t, num_user_features: c.uint, shaper_list: [^]cstring) -> ^shape_plan_t ---
	// The variable-font version of #hb_shape_plan_create_cached.
	// Creates a cached shaping plan suitable for reuse, for a combination
	// of @face, @user_features, @props, and @shaper_list, plus the
	// variation-space coordinates @coords.
	// return transfer: full, nullable: false
	@(link_name = "hb_shape_plan_create_cached2")
	shape_plan_create_cached2_c :: proc(face: ^face_t, props: ^segment_properties_t, user_features: [^]feature_t, num_user_features: c.uint, coords: [^]c.int, num_coords: c.uint, shaper_list: [^]cstring) -> ^shape_plan_t ---
	// Executes the given shaping plan on the specified buffer, using
	// the given @font and @features.
	@(link_name = "hb_shape_plan_execute")
	shape_plan_execute_c :: proc(shape_plan: ^shape_plan_t, font: ^font_t, buffer: ^buffer_t, features: [^]feature_t, num_features: c.uint) -> bool_t ---
	// Fetches the singleton empty shaping plan.
	// return transfer: full, nullable: false
	@(link_name = "hb_shape_plan_get_empty")
	shape_plan_get_empty :: proc() -> ^shape_plan_t ---
	// Fetches the shaper from a given shaping plan.
	@(link_name = "hb_shape_plan_get_shaper")
	shape_plan_get_shaper :: proc(shape_plan: ^shape_plan_t) -> cstring ---
	// Searches variation axes of a #hb_font_t object for a specific axis first,
	// if not set, first tries to get default style values in `STAT` table
	// then tries to polyfill from different tables of the font.
	@(link_name = "hb_style_get_value")
	style_get_value :: proc(font: ^font_t, style_tag: style_tag_t) -> c.float ---
	// Converts a string into an #hb_tag_t. Valid tags
	// are four characters. Shorter input strings will be
	// padded with spaces. Longer input strings will be
	// truncated.
	@(link_name = "hb_tag_from_string")
	tag_from_string_c :: proc(str: [^]u8, len_: c.int) -> tag_t ---
	// Converts an #hb_tag_t to a string and returns it in @buf.
	// Strings will be four characters long.
	@(link_name = "hb_tag_to_string")
	tag_to_string :: proc(tag: tag_t, buf: ^[4]u8) ---
	// Retrieves the Canonical Combining Class (ccc) property
	// of code point @unicode.
	@(link_name = "hb_unicode_combining_class")
	unicode_combining_class :: proc(ufuncs: ^unicode_funcs_t, unicode: codepoint_t) -> unicode_combining_class_t ---
	// Fetches the composition of a sequence of two Unicode
	// code points.
	//
	// Calls the composition function of the specified
	// Unicode-functions structure @ufuncs.
	@(link_name = "hb_unicode_compose")
	unicode_compose_c :: proc(ufuncs: ^unicode_funcs_t, a: codepoint_t, b: codepoint_t, ab: ^codepoint_t) -> bool_t ---
	// Fetches the decomposition of a Unicode code point.
	//
	// Calls the decomposition function of the specified
	// Unicode-functions structure @ufuncs.
	@(link_name = "hb_unicode_decompose")
	unicode_decompose_c :: proc(ufuncs: ^unicode_funcs_t, ab: codepoint_t, a: ^codepoint_t, b: ^codepoint_t) -> bool_t ---
	// Fetches the compatibility decomposition of a Unicode
	// code point. Deprecated.
	@(link_name = "hb_unicode_decompose_compatibility")
	unicode_decompose_compatibility_c :: proc(ufuncs: ^unicode_funcs_t, u: codepoint_t, decomposed: ^codepoint_t) -> c.uint ---
	// Don't use. Not used by HarfBuzz.
	@(link_name = "hb_unicode_eastasian_width")
	unicode_eastasian_width :: proc(ufuncs: ^unicode_funcs_t, unicode: codepoint_t) -> c.uint ---
	// Creates a new #hb_unicode_funcs_t structure of Unicode functions.
	// return transfer: full, nullable: false
	@(link_name = "hb_unicode_funcs_create")
	unicode_funcs_create :: proc(parent: ^unicode_funcs_t) -> ^unicode_funcs_t ---
	// Fetches a pointer to the default Unicode-functions structure that is used
	// when no functions are explicitly set on #hb_buffer_t.
	@(link_name = "hb_unicode_funcs_get_default")
	unicode_funcs_get_default :: proc() -> ^unicode_funcs_t ---
	// Fetches the singleton empty Unicode-functions structure.
	// return transfer: full, nullable: false
	@(link_name = "hb_unicode_funcs_get_empty")
	unicode_funcs_get_empty :: proc() -> ^unicode_funcs_t ---
	// Fetches the parent of the Unicode-functions structure
	// @ufuncs.
	// return transfer: full, nullable: false
	@(link_name = "hb_unicode_funcs_get_parent")
	unicode_funcs_get_parent :: proc(ufuncs: ^unicode_funcs_t) -> ^unicode_funcs_t ---
	// Tests whether the specified Unicode-functions structure
	// is immutable.
	@(link_name = "hb_unicode_funcs_is_immutable")
	unicode_funcs_is_immutable :: proc(ufuncs: ^unicode_funcs_t) -> bool_t ---
	// Makes the specified Unicode-functions structure
	// immutable.
	@(link_name = "hb_unicode_funcs_make_immutable")
	unicode_funcs_make_immutable :: proc(ufuncs: ^unicode_funcs_t) ---
	// Sets the implementation function for #hb_unicode_combining_class_func_t.
	@(link_name = "hb_unicode_funcs_set_combining_class_func")
	unicode_funcs_set_combining_class_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_combining_class_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_compose_func_t.
	@(link_name = "hb_unicode_funcs_set_compose_func")
	unicode_funcs_set_compose_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_compose_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_decompose_compatibility_func_t.
	@(link_name = "hb_unicode_funcs_set_decompose_compatibility_func")
	unicode_funcs_set_decompose_compatibility_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_decompose_compatibility_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_decompose_func_t.
	@(link_name = "hb_unicode_funcs_set_decompose_func")
	unicode_funcs_set_decompose_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_decompose_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_eastasian_width_func_t.
	@(link_name = "hb_unicode_funcs_set_eastasian_width_func")
	unicode_funcs_set_eastasian_width_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_eastasian_width_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_general_category_func_t.
	@(link_name = "hb_unicode_funcs_set_general_category_func")
	unicode_funcs_set_general_category_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_general_category_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_mirroring_func_t.
	@(link_name = "hb_unicode_funcs_set_mirroring_func")
	unicode_funcs_set_mirroring_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_mirroring_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Sets the implementation function for #hb_unicode_script_func_t.
	@(link_name = "hb_unicode_funcs_set_script_func")
	unicode_funcs_set_script_func :: proc(ufuncs: ^unicode_funcs_t, func: unicode_script_func_t, user_data: ^rawptr, destroy: destroy_func_t) ---
	// Retrieves the General Category (gc) property
	// of code point @unicode.
	@(link_name = "hb_unicode_general_category")
	unicode_general_category :: proc(ufuncs: ^unicode_funcs_t, unicode: codepoint_t) -> unicode_general_category_t ---
	// Retrieves the Bi-directional Mirroring Glyph code
	// point defined for code point @unicode.
	@(link_name = "hb_unicode_mirroring")
	unicode_mirroring :: proc(ufuncs: ^unicode_funcs_t, unicode: codepoint_t) -> codepoint_t ---
	// Retrieves the #hb_script_t script to which code
	// point @unicode belongs.
	@(link_name = "hb_unicode_script")
	unicode_script :: proc(ufuncs: ^unicode_funcs_t, unicode: codepoint_t) -> script_t ---
	// Parses a string into a #hb_variation_t.
	//
	// The format for specifying variation settings follows. All valid CSS
	// font-variation-settings values other than 'normal' and 'inherited' are also
	// accepted, though, not documented below.
	//
	// The format is a tag, optionally followed by an equals sign, followed by a
	// number. For example `wght=500`, or `slnt=-7.5`.
	@(link_name = "hb_variation_from_string")
	variation_from_string_c :: proc(str: [^]u8, len_: c.int, variation: ^variation_t) -> bool_t ---
	// Converts an #hb_variation_t into a `NULL`-terminated string in the format
	// understood by hb_variation_from_string(). The client in responsible for
	// allocating big enough size for @buf, 128 bytes is more than enough.
	//
	// Note that the string won't include any whitespace.
	@(link_name = "hb_variation_to_string")
	variation_to_string :: proc(variation: ^variation_t, buf: [^]cstring, size: ^c.uint) ---
	@(link_name = "hb_gobject_aat_layout_feature_selector_get_type")
	gobject_aat_layout_feature_selector_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_aat_layout_feature_type_get_type")
	gobject_aat_layout_feature_type_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_cluster_level_get_type")
	gobject_buffer_cluster_level_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_content_type_get_type")
	gobject_buffer_content_type_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_serialize_format_get_type")
	gobject_buffer_serialize_format_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_direction_get_type")
	gobject_direction_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_draw_line_cap_get_type")
	gobject_draw_line_cap_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_memory_mode_get_type")
	gobject_memory_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_bits_tag_get_type")
	gobject_ot_bits_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_layout_baseline_tag_get_type")
	gobject_ot_layout_baseline_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_layout_glyph_class_get_type")
	gobject_ot_layout_glyph_class_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_math_constant_get_type")
	gobject_ot_math_constant_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_math_kern_get_type")
	gobject_ot_math_kern_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_meta_tag_get_type")
	gobject_ot_meta_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_metrics_tag_get_type")
	gobject_ot_metrics_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_name_id_predefined_get_type")
	gobject_ot_name_id_predefined_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_number_tag_get_type")
	gobject_ot_number_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_paint_composite_mode_get_type")
	gobject_paint_composite_mode_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_paint_extend_get_type")
	gobject_paint_extend_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_script_get_type")
	gobject_script_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_style_tag_get_type")
	gobject_style_tag_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_unicode_combining_class_get_type")
	gobject_unicode_combining_class_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_unicode_general_category_get_type")
	gobject_unicode_general_category_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_diff_flags_get_type")
	gobject_buffer_diff_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_flags_get_type")
	gobject_buffer_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_serialize_flags_get_type")
	gobject_buffer_serialize_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_glyph_flags_get_type")
	gobject_glyph_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_color_palette_flags_get_type")
	gobject_ot_color_palette_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_math_glyph_part_flags_get_type")
	gobject_ot_math_glyph_part_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_var_axis_flags_get_type")
	gobject_ot_var_axis_flags_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_blob_get_type")
	gobject_blob_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_buffer_get_type")
	gobject_buffer_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_color_line_get_type")
	gobject_color_line_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_color_stop_get_type")
	gobject_color_stop_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_draw_funcs_get_type")
	gobject_draw_funcs_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_draw_state_get_type")
	gobject_draw_state_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_face_get_type")
	gobject_face_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_feature_get_type")
	gobject_feature_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_font_funcs_get_type")
	gobject_font_funcs_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_font_get_type")
	gobject_font_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_glyph_info_get_type")
	gobject_glyph_info_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_glyph_position_get_type")
	gobject_glyph_position_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_map_get_type")
	gobject_map_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_math_glyph_part_get_type")
	gobject_ot_math_glyph_part_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_math_glyph_variant_get_type")
	gobject_ot_math_glyph_variant_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_ot_var_axis_info_get_type")
	gobject_ot_var_axis_info_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_paint_funcs_get_type")
	gobject_paint_funcs_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_segment_properties_get_type")
	gobject_segment_properties_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_set_get_type")
	gobject_set_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_shape_plan_get_type")
	gobject_shape_plan_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_unicode_funcs_get_type")
	gobject_unicode_funcs_get_type :: proc() -> c.size_t ---
	@(link_name = "hb_gobject_user_data_key_get_type")
	gobject_user_data_key_get_type :: proc() -> c.size_t ---
}

blob_get_data_out_slice :: proc(blob: ^blob_t) -> []cstring {
	out_len: c.uint
	ptr := blob_get_data_c(blob, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
blob_get_data :: proc {
	blob_get_data_c,
	blob_get_data_out_slice,
}
blob_get_data_writable_out_slice :: proc(blob: ^blob_t) -> []cstring {
	out_len: c.uint
	ptr := blob_get_data_writable_c(blob, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
blob_get_data_writable :: proc {
	blob_get_data_writable_c,
	blob_get_data_writable_out_slice,
}
buffer_add_codepoints_slice :: proc(
	buffer: ^buffer_t,
	text: []codepoint_t,
	item_offset: c.uint,
	item_length: c.int,
) {
	buffer_add_codepoints_c(buffer, raw_data(text), c.int(len(text)), item_offset, item_length)
}
buffer_add_codepoints :: proc {
	buffer_add_codepoints_c,
	buffer_add_codepoints_slice,
}
buffer_add_latin1_slice :: proc(
	buffer: ^buffer_t,
	text: []u8,
	item_offset: c.uint,
	item_length: c.int,
) {
	buffer_add_latin1_c(buffer, raw_data(text), c.int(len(text)), item_offset, item_length)
}
buffer_add_latin1 :: proc {
	buffer_add_latin1_c,
	buffer_add_latin1_slice,
}
buffer_add_utf16_slice :: proc(
	buffer: ^buffer_t,
	text: []u16,
	item_offset: c.uint,
	item_length: c.int,
) {
	buffer_add_utf16_c(buffer, raw_data(text), c.int(len(text)), item_offset, item_length)
}
buffer_add_utf16 :: proc {
	buffer_add_utf16_c,
	buffer_add_utf16_slice,
}
buffer_add_utf32_slice :: proc(
	buffer: ^buffer_t,
	text: []u32,
	item_offset: c.uint,
	item_length: c.int,
) {
	buffer_add_utf32_c(buffer, raw_data(text), c.int(len(text)), item_offset, item_length)
}
buffer_add_utf32 :: proc {
	buffer_add_utf32_c,
	buffer_add_utf32_slice,
}
buffer_add_utf8_slice :: proc(
	buffer: ^buffer_t,
	text: []u8,
	item_offset: c.uint,
	item_length: c.int,
) {
	buffer_add_utf8_c(buffer, raw_data(text), c.int(len(text)), item_offset, item_length)
}
buffer_add_utf8 :: proc {
	buffer_add_utf8_c,
	buffer_add_utf8_slice,
}
buffer_deserialize_glyphs_strings :: proc(
	buffer: ^buffer_t,
	buf: []string,
	buf_len: c.int,
	end_ptr: ^cstring,
	font: ^font_t,
	format: buffer_serialize_format_t,
	allocator := context.allocator,
) -> bool_t {
	_cv_1 := glib.cstrv(buf, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return buffer_deserialize_glyphs_c(buffer, _cv_1, buf_len, end_ptr, font, format)
}
buffer_deserialize_glyphs_slice :: proc(
	buffer: ^buffer_t,
	buf: []cstring,
	end_ptr: ^cstring,
	font: ^font_t,
	format: buffer_serialize_format_t,
) -> bool_t {
	return buffer_deserialize_glyphs_c(
		buffer,
		raw_data(buf),
		c.int(len(buf)),
		end_ptr,
		font,
		format,
	)
}
buffer_deserialize_glyphs_vals :: proc(
	buffer: ^buffer_t,
	buf: [^]cstring,
	buf_len: c.int,
	font: ^font_t,
	format: buffer_serialize_format_t,
) -> (
	bool_t,
	cstring,
) {
	out_end_ptr: cstring
	res := buffer_deserialize_glyphs_c(buffer, buf, buf_len, &out_end_ptr, font, format)
	return res, out_end_ptr
}
buffer_deserialize_glyphs :: proc {
	buffer_deserialize_glyphs_c,
	buffer_deserialize_glyphs_strings,
	buffer_deserialize_glyphs_slice,
	buffer_deserialize_glyphs_vals,
}
buffer_deserialize_unicode_strings :: proc(
	buffer: ^buffer_t,
	buf: []string,
	buf_len: c.int,
	end_ptr: ^cstring,
	format: buffer_serialize_format_t,
	allocator := context.allocator,
) -> bool_t {
	_cv_1 := glib.cstrv(buf, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return buffer_deserialize_unicode_c(buffer, _cv_1, buf_len, end_ptr, format)
}
buffer_deserialize_unicode_slice :: proc(
	buffer: ^buffer_t,
	buf: []cstring,
	end_ptr: ^cstring,
	format: buffer_serialize_format_t,
) -> bool_t {
	return buffer_deserialize_unicode_c(buffer, raw_data(buf), c.int(len(buf)), end_ptr, format)
}
buffer_deserialize_unicode_vals :: proc(
	buffer: ^buffer_t,
	buf: [^]cstring,
	buf_len: c.int,
	format: buffer_serialize_format_t,
) -> (
	bool_t,
	cstring,
) {
	out_end_ptr: cstring
	res := buffer_deserialize_unicode_c(buffer, buf, buf_len, &out_end_ptr, format)
	return res, out_end_ptr
}
buffer_deserialize_unicode :: proc {
	buffer_deserialize_unicode_c,
	buffer_deserialize_unicode_strings,
	buffer_deserialize_unicode_slice,
	buffer_deserialize_unicode_vals,
}
buffer_get_glyph_infos_out_slice :: proc(buffer: ^buffer_t) -> []glyph_info_t {
	out_len: c.uint
	ptr := buffer_get_glyph_infos_c(buffer, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
buffer_get_glyph_infos :: proc {
	buffer_get_glyph_infos_c,
	buffer_get_glyph_infos_out_slice,
}
buffer_get_glyph_positions_out_slice :: proc(buffer: ^buffer_t) -> []glyph_position_t {
	out_len: c.uint
	ptr := buffer_get_glyph_positions_c(buffer, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
buffer_get_glyph_positions :: proc {
	buffer_get_glyph_positions_c,
	buffer_get_glyph_positions_out_slice,
}
buffer_get_segment_properties_vals :: proc(buffer: ^buffer_t) -> segment_properties_t {
	out_props: segment_properties_t
	buffer_get_segment_properties_c(buffer, &out_props)
	return out_props
}
buffer_get_segment_properties :: proc {
	buffer_get_segment_properties_c,
	buffer_get_segment_properties_vals,
}
buffer_serialize_format_from_string_slice :: proc(str: []u8) -> buffer_serialize_format_t {
	return buffer_serialize_format_from_string_c(raw_data(str), c.int(len(str)))
}
buffer_serialize_format_from_string :: proc {
	buffer_serialize_format_from_string_c,
	buffer_serialize_format_from_string_slice,
}
direction_from_string_slice :: proc(str: []u8) -> direction_t {
	return direction_from_string_c(raw_data(str), c.int(len(str)))
}
direction_from_string :: proc {
	direction_from_string_c,
	direction_from_string_slice,
}
face_collect_nominal_glyph_mapping_vals :: proc(face: ^face_t) -> (map_t, set_t) {
	out_mapping: map_t
	out_unicodes: set_t
	face_collect_nominal_glyph_mapping_c(face, &out_mapping, &out_unicodes)
	return out_mapping, out_unicodes
}
face_collect_nominal_glyph_mapping :: proc {
	face_collect_nominal_glyph_mapping_c,
	face_collect_nominal_glyph_mapping_vals,
}
face_collect_unicodes_vals :: proc(face: ^face_t) -> set_t {
	out_out: set_t
	face_collect_unicodes_c(face, &out_out)
	return out_out
}
face_collect_unicodes :: proc {
	face_collect_unicodes_c,
	face_collect_unicodes_vals,
}
face_collect_variation_selectors_vals :: proc(face: ^face_t) -> set_t {
	out_out: set_t
	face_collect_variation_selectors_c(face, &out_out)
	return out_out
}
face_collect_variation_selectors :: proc {
	face_collect_variation_selectors_c,
	face_collect_variation_selectors_vals,
}
face_collect_variation_unicodes_vals :: proc(
	face: ^face_t,
	variation_selector: codepoint_t,
) -> set_t {
	out_out: set_t
	face_collect_variation_unicodes_c(face, variation_selector, &out_out)
	return out_out
}
face_collect_variation_unicodes :: proc {
	face_collect_variation_unicodes_c,
	face_collect_variation_unicodes_vals,
}
feature_from_string_slice :: proc(str: []u8, feature: ^feature_t) -> bool_t {
	return feature_from_string_c(raw_data(str), c.int(len(str)), feature)
}
feature_from_string_vals :: proc(str: [^]u8, len_: c.int) -> (bool_t, feature_t) {
	out_feature: feature_t
	res := feature_from_string_c(str, len_, &out_feature)
	return res, out_feature
}
feature_from_string :: proc {
	feature_from_string_c,
	feature_from_string_slice,
	feature_from_string_vals,
}
font_get_extents_for_direction_vals :: proc(
	font: ^font_t,
	direction: direction_t,
) -> font_extents_t {
	out_extents: font_extents_t
	font_get_extents_for_direction_c(font, direction, &out_extents)
	return out_extents
}
font_get_extents_for_direction :: proc {
	font_get_extents_for_direction_c,
	font_get_extents_for_direction_vals,
}
font_get_glyph_vals :: proc(
	font: ^font_t,
	unicode: codepoint_t,
	variation_selector: codepoint_t,
) -> (
	bool_t,
	codepoint_t,
) {
	out_glyph: codepoint_t
	res := font_get_glyph_c(font, unicode, variation_selector, &out_glyph)
	return res, out_glyph
}
font_get_glyph :: proc {
	font_get_glyph_c,
	font_get_glyph_vals,
}
font_get_glyph_advance_for_direction_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
	direction: direction_t,
) -> (
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	font_get_glyph_advance_for_direction_c(font, glyph, direction, &out_x, &out_y)
	return out_x, out_y
}
font_get_glyph_advance_for_direction :: proc {
	font_get_glyph_advance_for_direction_c,
	font_get_glyph_advance_for_direction_vals,
}
font_get_glyph_advances_for_direction_vals :: proc(
	font: ^font_t,
	direction: direction_t,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
) -> (
	position_t,
	c.uint,
) {
	out_first_advance: position_t
	out_advance_stride: c.uint
	font_get_glyph_advances_for_direction_c(
		font,
		direction,
		count,
		first_glyph,
		glyph_stride,
		&out_first_advance,
		&out_advance_stride,
	)
	return out_first_advance, out_advance_stride
}
font_get_glyph_advances_for_direction :: proc {
	font_get_glyph_advances_for_direction_c,
	font_get_glyph_advances_for_direction_vals,
}
font_get_glyph_contour_point_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
	point_index: c.uint,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	res := font_get_glyph_contour_point_c(font, glyph, point_index, &out_x, &out_y)
	return res, out_x, out_y
}
font_get_glyph_contour_point :: proc {
	font_get_glyph_contour_point_c,
	font_get_glyph_contour_point_vals,
}
font_get_glyph_contour_point_for_origin_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
	point_index: c.uint,
	direction: direction_t,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	res := font_get_glyph_contour_point_for_origin_c(
		font,
		glyph,
		point_index,
		direction,
		&out_x,
		&out_y,
	)
	return res, out_x, out_y
}
font_get_glyph_contour_point_for_origin :: proc {
	font_get_glyph_contour_point_for_origin_c,
	font_get_glyph_contour_point_for_origin_vals,
}
font_get_glyph_extents_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
) -> (
	bool_t,
	glyph_extents_t,
) {
	out_extents: glyph_extents_t
	res := font_get_glyph_extents_c(font, glyph, &out_extents)
	return res, out_extents
}
font_get_glyph_extents :: proc {
	font_get_glyph_extents_c,
	font_get_glyph_extents_vals,
}
font_get_glyph_extents_for_origin_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
	direction: direction_t,
) -> (
	bool_t,
	glyph_extents_t,
) {
	out_extents: glyph_extents_t
	res := font_get_glyph_extents_for_origin_c(font, glyph, direction, &out_extents)
	return res, out_extents
}
font_get_glyph_extents_for_origin :: proc {
	font_get_glyph_extents_for_origin_c,
	font_get_glyph_extents_for_origin_vals,
}
font_get_glyph_from_name_strings :: proc(
	font: ^font_t,
	name: []string,
	len_: c.int,
	glyph: ^codepoint_t,
	allocator := context.allocator,
) -> bool_t {
	_cv_1 := glib.cstrv(name, allocator)
	defer glib.cstrv_free(_cv_1, allocator)
	return font_get_glyph_from_name_c(font, _cv_1, len_, glyph)
}
font_get_glyph_from_name_slice :: proc(
	font: ^font_t,
	name: []cstring,
	glyph: ^codepoint_t,
) -> bool_t {
	return font_get_glyph_from_name_c(font, raw_data(name), c.int(len(name)), glyph)
}
font_get_glyph_from_name_vals :: proc(
	font: ^font_t,
	name: [^]cstring,
	len_: c.int,
) -> (
	bool_t,
	codepoint_t,
) {
	out_glyph: codepoint_t
	res := font_get_glyph_from_name_c(font, name, len_, &out_glyph)
	return res, out_glyph
}
font_get_glyph_from_name :: proc {
	font_get_glyph_from_name_c,
	font_get_glyph_from_name_strings,
	font_get_glyph_from_name_slice,
	font_get_glyph_from_name_vals,
}
font_get_glyph_h_advances_vals :: proc(
	font: ^font_t,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	advance_stride: c.uint,
) -> position_t {
	out_first_advance: position_t
	font_get_glyph_h_advances_c(
		font,
		count,
		first_glyph,
		glyph_stride,
		&out_first_advance,
		advance_stride,
	)
	return out_first_advance
}
font_get_glyph_h_advances :: proc {
	font_get_glyph_h_advances_c,
	font_get_glyph_h_advances_vals,
}
font_get_glyph_h_origin_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	res := font_get_glyph_h_origin_c(font, glyph, &out_x, &out_y)
	return res, out_x, out_y
}
font_get_glyph_h_origin :: proc {
	font_get_glyph_h_origin_c,
	font_get_glyph_h_origin_vals,
}
font_get_glyph_h_origins_vals :: proc(
	font: ^font_t,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	x_stride: c.uint,
	y_stride: c.uint,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_first_x: position_t
	out_first_y: position_t
	res := font_get_glyph_h_origins_c(
		font,
		count,
		first_glyph,
		glyph_stride,
		&out_first_x,
		x_stride,
		&out_first_y,
		y_stride,
	)
	return res, out_first_x, out_first_y
}
font_get_glyph_h_origins :: proc {
	font_get_glyph_h_origins_c,
	font_get_glyph_h_origins_vals,
}
font_get_glyph_kerning_for_direction_vals :: proc(
	font: ^font_t,
	first_glyph: codepoint_t,
	second_glyph: codepoint_t,
	direction: direction_t,
) -> (
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	font_get_glyph_kerning_for_direction_c(
		font,
		first_glyph,
		second_glyph,
		direction,
		&out_x,
		&out_y,
	)
	return out_x, out_y
}
font_get_glyph_kerning_for_direction :: proc {
	font_get_glyph_kerning_for_direction_c,
	font_get_glyph_kerning_for_direction_vals,
}
font_get_glyph_origin_for_direction_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
	direction: direction_t,
) -> (
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	font_get_glyph_origin_for_direction_c(font, glyph, direction, &out_x, &out_y)
	return out_x, out_y
}
font_get_glyph_origin_for_direction :: proc {
	font_get_glyph_origin_for_direction_c,
	font_get_glyph_origin_for_direction_vals,
}
font_get_glyph_v_advances_vals :: proc(
	font: ^font_t,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
) -> (
	position_t,
	c.uint,
) {
	out_first_advance: position_t
	out_advance_stride: c.uint
	font_get_glyph_v_advances_c(
		font,
		count,
		first_glyph,
		glyph_stride,
		&out_first_advance,
		&out_advance_stride,
	)
	return out_first_advance, out_advance_stride
}
font_get_glyph_v_advances :: proc {
	font_get_glyph_v_advances_c,
	font_get_glyph_v_advances_vals,
}
font_get_glyph_v_origin_vals :: proc(
	font: ^font_t,
	glyph: codepoint_t,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_x: position_t
	out_y: position_t
	res := font_get_glyph_v_origin_c(font, glyph, &out_x, &out_y)
	return res, out_x, out_y
}
font_get_glyph_v_origin :: proc {
	font_get_glyph_v_origin_c,
	font_get_glyph_v_origin_vals,
}
font_get_glyph_v_origins_vals :: proc(
	font: ^font_t,
	count: c.uint,
	first_glyph: ^codepoint_t,
	glyph_stride: c.uint,
	x_stride: c.uint,
	y_stride: c.uint,
) -> (
	bool_t,
	position_t,
	position_t,
) {
	out_first_x: position_t
	out_first_y: position_t
	res := font_get_glyph_v_origins_c(
		font,
		count,
		first_glyph,
		glyph_stride,
		&out_first_x,
		x_stride,
		&out_first_y,
		y_stride,
	)
	return res, out_first_x, out_first_y
}
font_get_glyph_v_origins :: proc {
	font_get_glyph_v_origins_c,
	font_get_glyph_v_origins_vals,
}
font_get_h_extents_vals :: proc(font: ^font_t) -> (bool_t, font_extents_t) {
	out_extents: font_extents_t
	res := font_get_h_extents_c(font, &out_extents)
	return res, out_extents
}
font_get_h_extents :: proc {
	font_get_h_extents_c,
	font_get_h_extents_vals,
}
font_get_nominal_glyph_vals :: proc(font: ^font_t, unicode: codepoint_t) -> (bool_t, codepoint_t) {
	out_glyph: codepoint_t
	res := font_get_nominal_glyph_c(font, unicode, &out_glyph)
	return res, out_glyph
}
font_get_nominal_glyph :: proc {
	font_get_nominal_glyph_c,
	font_get_nominal_glyph_vals,
}
font_get_nominal_glyphs_vals :: proc(
	font: ^font_t,
	count: c.uint,
	first_unicode: ^codepoint_t,
	unicode_stride: c.uint,
	glyph_stride: c.uint,
) -> (
	c.uint,
	codepoint_t,
) {
	out_first_glyph: codepoint_t
	res := font_get_nominal_glyphs_c(
		font,
		count,
		first_unicode,
		unicode_stride,
		&out_first_glyph,
		glyph_stride,
	)
	return res, out_first_glyph
}
font_get_nominal_glyphs :: proc {
	font_get_nominal_glyphs_c,
	font_get_nominal_glyphs_vals,
}
font_get_ppem_vals :: proc(font: ^font_t) -> (c.uint, c.uint) {
	out_x_ppem: c.uint
	out_y_ppem: c.uint
	font_get_ppem_c(font, &out_x_ppem, &out_y_ppem)
	return out_x_ppem, out_y_ppem
}
font_get_ppem :: proc {
	font_get_ppem_c,
	font_get_ppem_vals,
}
font_get_scale_vals :: proc(font: ^font_t) -> (c.int, c.int) {
	out_x_scale: c.int
	out_y_scale: c.int
	font_get_scale_c(font, &out_x_scale, &out_y_scale)
	return out_x_scale, out_y_scale
}
font_get_scale :: proc {
	font_get_scale_c,
	font_get_scale_vals,
}
font_get_synthetic_bold_vals :: proc(font: ^font_t) -> (c.float, c.float, bool_t) {
	out_x_embolden: c.float
	out_y_embolden: c.float
	out_in_place: bool_t
	font_get_synthetic_bold_c(font, &out_x_embolden, &out_y_embolden, &out_in_place)
	return out_x_embolden, out_y_embolden, out_in_place
}
font_get_synthetic_bold :: proc {
	font_get_synthetic_bold_c,
	font_get_synthetic_bold_vals,
}
font_get_v_extents_vals :: proc(font: ^font_t) -> (bool_t, font_extents_t) {
	out_extents: font_extents_t
	res := font_get_v_extents_c(font, &out_extents)
	return res, out_extents
}
font_get_v_extents :: proc {
	font_get_v_extents_c,
	font_get_v_extents_vals,
}
font_get_var_coords_design_vals :: proc(font: ^font_t) -> (^c.float, c.uint) {
	out_length: c.uint
	res := font_get_var_coords_design_c(font, &out_length)
	return res, out_length
}
font_get_var_coords_design :: proc {
	font_get_var_coords_design_c,
	font_get_var_coords_design_vals,
}
font_get_var_coords_normalized_vals :: proc(font: ^font_t) -> (^c.int, c.uint) {
	out_length: c.uint
	res := font_get_var_coords_normalized_c(font, &out_length)
	return res, out_length
}
font_get_var_coords_normalized :: proc {
	font_get_var_coords_normalized_c,
	font_get_var_coords_normalized_vals,
}
font_get_variation_glyph_vals :: proc(
	font: ^font_t,
	unicode: codepoint_t,
	variation_selector: codepoint_t,
) -> (
	bool_t,
	codepoint_t,
) {
	out_glyph: codepoint_t
	res := font_get_variation_glyph_c(font, unicode, variation_selector, &out_glyph)
	return res, out_glyph
}
font_get_variation_glyph :: proc {
	font_get_variation_glyph_c,
	font_get_variation_glyph_vals,
}
font_glyph_from_string_slice :: proc(font: ^font_t, s: []u8, glyph: ^codepoint_t) -> bool_t {
	return font_glyph_from_string_c(font, raw_data(s), c.int(len(s)), glyph)
}
font_glyph_from_string_vals :: proc(
	font: ^font_t,
	s: [^]u8,
	len_: c.int,
) -> (
	bool_t,
	codepoint_t,
) {
	out_glyph: codepoint_t
	res := font_glyph_from_string_c(font, s, len_, &out_glyph)
	return res, out_glyph
}
font_glyph_from_string :: proc {
	font_glyph_from_string_c,
	font_glyph_from_string_slice,
	font_glyph_from_string_vals,
}
font_set_var_coords_design_slice :: proc(font: ^font_t, coords: []c.float) {
	font_set_var_coords_design_c(font, raw_data(coords), c.uint(len(coords)))
}
font_set_var_coords_design :: proc {
	font_set_var_coords_design_c,
	font_set_var_coords_design_slice,
}
font_set_var_coords_normalized_slice :: proc(font: ^font_t, coords: []c.int) {
	font_set_var_coords_normalized_c(font, raw_data(coords), c.uint(len(coords)))
}
font_set_var_coords_normalized :: proc {
	font_set_var_coords_normalized_c,
	font_set_var_coords_normalized_slice,
}
font_set_variations_slice :: proc(font: ^font_t, variations: []variation_t) {
	font_set_variations_c(font, raw_data(variations), c.uint(len(variations)))
}
font_set_variations :: proc {
	font_set_variations_c,
	font_set_variations_slice,
}
language_from_string_slice :: proc(str: []u8) -> language_t {
	return language_from_string_c(raw_data(str), c.int(len(str)))
}
language_from_string :: proc {
	language_from_string_c,
	language_from_string_slice,
}
ot_color_get_svg_document_glyph_range_vals :: proc(
	face: ^face_t,
	svg_document_index: c.uint,
) -> (
	bool_t,
	codepoint_t,
	codepoint_t,
) {
	out_start_glyph_id: codepoint_t
	out_end_glyph_id: codepoint_t
	res := ot_color_get_svg_document_glyph_range_c(
		face,
		svg_document_index,
		&out_start_glyph_id,
		&out_end_glyph_id,
	)
	return res, out_start_glyph_id, out_end_glyph_id
}
ot_color_get_svg_document_glyph_range :: proc {
	ot_color_get_svg_document_glyph_range_c,
	ot_color_get_svg_document_glyph_range_vals,
}
ot_color_glyph_get_svg_document_index_vals :: proc(
	face: ^face_t,
	glyph: codepoint_t,
) -> (
	bool_t,
	c.uint,
) {
	out_svg_document_index: c.uint
	res := ot_color_glyph_get_svg_document_index_c(face, glyph, &out_svg_document_index)
	return res, out_svg_document_index
}
ot_color_glyph_get_svg_document_index :: proc {
	ot_color_glyph_get_svg_document_index_c,
	ot_color_glyph_get_svg_document_index_vals,
}
ot_layout_collect_features_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	scripts: [^]tag_t,
	languages: [^]tag_t,
	features: [^]tag_t,
) -> set_t {
	out_feature_indexes: set_t
	ot_layout_collect_features_c(
		face,
		table_tag,
		scripts,
		languages,
		features,
		&out_feature_indexes,
	)
	return out_feature_indexes
}
ot_layout_collect_features :: proc {
	ot_layout_collect_features_c,
	ot_layout_collect_features_vals,
}
ot_layout_collect_features_map_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_index: c.uint,
) -> map_t {
	out_feature_map: map_t
	ot_layout_collect_features_map_c(
		face,
		table_tag,
		script_index,
		language_index,
		&out_feature_map,
	)
	return out_feature_map
}
ot_layout_collect_features_map :: proc {
	ot_layout_collect_features_map_c,
	ot_layout_collect_features_map_vals,
}
ot_layout_collect_lookups_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	scripts: [^]tag_t,
	languages: [^]tag_t,
	features: [^]tag_t,
) -> set_t {
	out_lookup_indexes: set_t
	ot_layout_collect_lookups_c(face, table_tag, scripts, languages, features, &out_lookup_indexes)
	return out_lookup_indexes
}
ot_layout_collect_lookups :: proc {
	ot_layout_collect_lookups_c,
	ot_layout_collect_lookups_vals,
}
ot_layout_feature_get_name_ids_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	feature_index: c.uint,
) -> (
	bool_t,
	ot_name_id_t,
	ot_name_id_t,
	ot_name_id_t,
	c.uint,
	ot_name_id_t,
) {
	out_label_id: ot_name_id_t
	out_tooltip_id: ot_name_id_t
	out_sample_id: ot_name_id_t
	out_num_named_parameters: c.uint
	out_first_param_id: ot_name_id_t
	res := ot_layout_feature_get_name_ids_c(
		face,
		table_tag,
		feature_index,
		&out_label_id,
		&out_tooltip_id,
		&out_sample_id,
		&out_num_named_parameters,
		&out_first_param_id,
	)
	return res,
		out_label_id,
		out_tooltip_id,
		out_sample_id,
		out_num_named_parameters,
		out_first_param_id
}
ot_layout_feature_get_name_ids :: proc {
	ot_layout_feature_get_name_ids_c,
	ot_layout_feature_get_name_ids_vals,
}
ot_layout_get_baseline_vals :: proc(
	font: ^font_t,
	baseline_tag: ot_layout_baseline_tag_t,
	direction: direction_t,
	script_tag: tag_t,
	language_tag: tag_t,
) -> (
	bool_t,
	position_t,
) {
	out_coord: position_t
	res := ot_layout_get_baseline_c(
		font,
		baseline_tag,
		direction,
		script_tag,
		language_tag,
		&out_coord,
	)
	return res, out_coord
}
ot_layout_get_baseline :: proc {
	ot_layout_get_baseline_c,
	ot_layout_get_baseline_vals,
}
ot_layout_get_baseline2_vals :: proc(
	font: ^font_t,
	baseline_tag: ot_layout_baseline_tag_t,
	direction: direction_t,
	script: script_t,
	language: language_t,
) -> (
	bool_t,
	position_t,
) {
	out_coord: position_t
	res := ot_layout_get_baseline2_c(font, baseline_tag, direction, script, language, &out_coord)
	return res, out_coord
}
ot_layout_get_baseline2 :: proc {
	ot_layout_get_baseline2_c,
	ot_layout_get_baseline2_vals,
}
ot_layout_get_baseline_with_fallback_vals :: proc(
	font: ^font_t,
	baseline_tag: ot_layout_baseline_tag_t,
	direction: direction_t,
	script_tag: tag_t,
	language_tag: tag_t,
) -> position_t {
	out_coord: position_t
	ot_layout_get_baseline_with_fallback_c(
		font,
		baseline_tag,
		direction,
		script_tag,
		language_tag,
		&out_coord,
	)
	return out_coord
}
ot_layout_get_baseline_with_fallback :: proc {
	ot_layout_get_baseline_with_fallback_c,
	ot_layout_get_baseline_with_fallback_vals,
}
ot_layout_get_baseline_with_fallback2_vals :: proc(
	font: ^font_t,
	baseline_tag: ot_layout_baseline_tag_t,
	direction: direction_t,
	script: script_t,
	language: language_t,
) -> position_t {
	out_coord: position_t
	ot_layout_get_baseline_with_fallback2_c(
		font,
		baseline_tag,
		direction,
		script,
		language,
		&out_coord,
	)
	return out_coord
}
ot_layout_get_baseline_with_fallback2 :: proc {
	ot_layout_get_baseline_with_fallback2_c,
	ot_layout_get_baseline_with_fallback2_vals,
}
ot_layout_get_font_extents_vals :: proc(
	font: ^font_t,
	direction: direction_t,
	script_tag: tag_t,
	language_tag: tag_t,
) -> (
	bool_t,
	font_extents_t,
) {
	out_extents: font_extents_t
	res := ot_layout_get_font_extents_c(font, direction, script_tag, language_tag, &out_extents)
	return res, out_extents
}
ot_layout_get_font_extents :: proc {
	ot_layout_get_font_extents_c,
	ot_layout_get_font_extents_vals,
}
ot_layout_get_font_extents2_vals :: proc(
	font: ^font_t,
	direction: direction_t,
	script: script_t,
	language: language_t,
) -> (
	bool_t,
	font_extents_t,
) {
	out_extents: font_extents_t
	res := ot_layout_get_font_extents2_c(font, direction, script, language, &out_extents)
	return res, out_extents
}
ot_layout_get_font_extents2 :: proc {
	ot_layout_get_font_extents2_c,
	ot_layout_get_font_extents2_vals,
}
ot_layout_get_glyphs_in_class_vals :: proc(
	face: ^face_t,
	klass: ot_layout_glyph_class_t,
) -> set_t {
	out_glyphs: set_t
	ot_layout_get_glyphs_in_class_c(face, klass, &out_glyphs)
	return out_glyphs
}
ot_layout_get_glyphs_in_class :: proc {
	ot_layout_get_glyphs_in_class_c,
	ot_layout_get_glyphs_in_class_vals,
}
ot_layout_get_size_params_vals :: proc(
	face: ^face_t,
) -> (
	bool_t,
	c.uint,
	c.uint,
	ot_name_id_t,
	c.uint,
	c.uint,
) {
	out_design_size: c.uint
	out_subfamily_id: c.uint
	out_subfamily_name_id: ot_name_id_t
	out_range_start: c.uint
	out_range_end: c.uint
	res := ot_layout_get_size_params_c(
		face,
		&out_design_size,
		&out_subfamily_id,
		&out_subfamily_name_id,
		&out_range_start,
		&out_range_end,
	)
	return res,
		out_design_size,
		out_subfamily_id,
		out_subfamily_name_id,
		out_range_start,
		out_range_end
}
ot_layout_get_size_params :: proc {
	ot_layout_get_size_params_c,
	ot_layout_get_size_params_vals,
}
ot_layout_language_find_feature_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_index: c.uint,
	feature_tag: tag_t,
) -> (
	bool_t,
	c.uint,
) {
	out_feature_index: c.uint
	res := ot_layout_language_find_feature_c(
		face,
		table_tag,
		script_index,
		language_index,
		feature_tag,
		&out_feature_index,
	)
	return res, out_feature_index
}
ot_layout_language_find_feature :: proc {
	ot_layout_language_find_feature_c,
	ot_layout_language_find_feature_vals,
}
ot_layout_language_get_required_feature_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_index: c.uint,
) -> (
	bool_t,
	c.uint,
	tag_t,
) {
	out_feature_index: c.uint
	out_feature_tag: tag_t
	res := ot_layout_language_get_required_feature_c(
		face,
		table_tag,
		script_index,
		language_index,
		&out_feature_index,
		&out_feature_tag,
	)
	return res, out_feature_index, out_feature_tag
}
ot_layout_language_get_required_feature :: proc {
	ot_layout_language_get_required_feature_c,
	ot_layout_language_get_required_feature_vals,
}
ot_layout_language_get_required_feature_index_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_index: c.uint,
) -> (
	bool_t,
	c.uint,
) {
	out_feature_index: c.uint
	res := ot_layout_language_get_required_feature_index_c(
		face,
		table_tag,
		script_index,
		language_index,
		&out_feature_index,
	)
	return res, out_feature_index
}
ot_layout_language_get_required_feature_index :: proc {
	ot_layout_language_get_required_feature_index_c,
	ot_layout_language_get_required_feature_index_vals,
}
ot_layout_lookup_collect_glyphs_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	lookup_index: c.uint,
) -> (
	set_t,
	set_t,
	set_t,
	set_t,
) {
	out_glyphs_before: set_t
	out_glyphs_input: set_t
	out_glyphs_after: set_t
	out_glyphs_output: set_t
	ot_layout_lookup_collect_glyphs_c(
		face,
		table_tag,
		lookup_index,
		&out_glyphs_before,
		&out_glyphs_input,
		&out_glyphs_after,
		&out_glyphs_output,
	)
	return out_glyphs_before, out_glyphs_input, out_glyphs_after, out_glyphs_output
}
ot_layout_lookup_collect_glyphs :: proc {
	ot_layout_lookup_collect_glyphs_c,
	ot_layout_lookup_collect_glyphs_vals,
}
ot_layout_lookup_substitute_closure_vals :: proc(face: ^face_t, lookup_index: c.uint) -> set_t {
	out_glyphs: set_t
	ot_layout_lookup_substitute_closure_c(face, lookup_index, &out_glyphs)
	return out_glyphs
}
ot_layout_lookup_substitute_closure :: proc {
	ot_layout_lookup_substitute_closure_c,
	ot_layout_lookup_substitute_closure_vals,
}
ot_layout_lookups_substitute_closure_vals :: proc(face: ^face_t, lookups: ^set_t) -> set_t {
	out_glyphs: set_t
	ot_layout_lookups_substitute_closure_c(face, lookups, &out_glyphs)
	return out_glyphs
}
ot_layout_lookups_substitute_closure :: proc {
	ot_layout_lookups_substitute_closure_c,
	ot_layout_lookups_substitute_closure_vals,
}
ot_layout_script_select_language_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_count: c.uint,
	language_tags: ^tag_t,
) -> (
	bool_t,
	c.uint,
) {
	out_language_index: c.uint
	res := ot_layout_script_select_language_c(
		face,
		table_tag,
		script_index,
		language_count,
		language_tags,
		&out_language_index,
	)
	return res, out_language_index
}
ot_layout_script_select_language :: proc {
	ot_layout_script_select_language_c,
	ot_layout_script_select_language_vals,
}
ot_layout_script_select_language2_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_index: c.uint,
	language_count: c.uint,
	language_tags: ^tag_t,
) -> (
	bool_t,
	c.uint,
	tag_t,
) {
	out_language_index: c.uint
	out_chosen_language: tag_t
	res := ot_layout_script_select_language2_c(
		face,
		table_tag,
		script_index,
		language_count,
		language_tags,
		&out_language_index,
		&out_chosen_language,
	)
	return res, out_language_index, out_chosen_language
}
ot_layout_script_select_language2 :: proc {
	ot_layout_script_select_language2_c,
	ot_layout_script_select_language2_vals,
}
ot_layout_table_choose_script_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_tags: ^tag_t,
) -> (
	bool_t,
	c.uint,
	tag_t,
) {
	out_script_index: c.uint
	out_chosen_script: tag_t
	res := ot_layout_table_choose_script_c(
		face,
		table_tag,
		script_tags,
		&out_script_index,
		&out_chosen_script,
	)
	return res, out_script_index, out_chosen_script
}
ot_layout_table_choose_script :: proc {
	ot_layout_table_choose_script_c,
	ot_layout_table_choose_script_vals,
}
ot_layout_table_find_feature_variations_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	coords: ^c.int,
	num_coords: c.uint,
) -> (
	bool_t,
	c.uint,
) {
	out_variations_index: c.uint
	res := ot_layout_table_find_feature_variations_c(
		face,
		table_tag,
		coords,
		num_coords,
		&out_variations_index,
	)
	return res, out_variations_index
}
ot_layout_table_find_feature_variations :: proc {
	ot_layout_table_find_feature_variations_c,
	ot_layout_table_find_feature_variations_vals,
}
ot_layout_table_find_script_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_tag: tag_t,
) -> (
	bool_t,
	c.uint,
) {
	out_script_index: c.uint
	res := ot_layout_table_find_script_c(face, table_tag, script_tag, &out_script_index)
	return res, out_script_index
}
ot_layout_table_find_script :: proc {
	ot_layout_table_find_script_c,
	ot_layout_table_find_script_vals,
}
ot_layout_table_select_script_vals :: proc(
	face: ^face_t,
	table_tag: tag_t,
	script_count: c.uint,
	script_tags: ^tag_t,
) -> (
	bool_t,
	c.uint,
	tag_t,
) {
	out_script_index: c.uint
	out_chosen_script: tag_t
	res := ot_layout_table_select_script_c(
		face,
		table_tag,
		script_count,
		script_tags,
		&out_script_index,
		&out_chosen_script,
	)
	return res, out_script_index, out_chosen_script
}
ot_layout_table_select_script :: proc {
	ot_layout_table_select_script_c,
	ot_layout_table_select_script_vals,
}
ot_metrics_get_position_vals :: proc(
	font: ^font_t,
	metrics_tag: ot_metrics_tag_t,
) -> (
	bool_t,
	position_t,
) {
	out_position: position_t
	res := ot_metrics_get_position_c(font, metrics_tag, &out_position)
	return res, out_position
}
ot_metrics_get_position :: proc {
	ot_metrics_get_position_c,
	ot_metrics_get_position_vals,
}
ot_metrics_get_position_with_fallback_vals :: proc(
	font: ^font_t,
	metrics_tag: ot_metrics_tag_t,
) -> position_t {
	out_position: position_t
	ot_metrics_get_position_with_fallback_c(font, metrics_tag, &out_position)
	return out_position
}
ot_metrics_get_position_with_fallback :: proc {
	ot_metrics_get_position_with_fallback_c,
	ot_metrics_get_position_with_fallback_vals,
}
ot_name_list_names_out_slice :: proc(face: ^face_t) -> []ot_name_entry_t {
	out_len: c.uint
	ptr := ot_name_list_names_c(face, &out_len)
	if ptr == nil || out_len <= 0 {
		return nil
	}
	return ptr[:int(out_len)]
}
ot_name_list_names :: proc {
	ot_name_list_names_c,
	ot_name_list_names_out_slice,
}
ot_shape_glyphs_closure_slice :: proc(
	font: ^font_t,
	buffer: ^buffer_t,
	features: []feature_t,
	glyphs: ^set_t,
) {
	ot_shape_glyphs_closure_c(font, buffer, raw_data(features), c.uint(len(features)), glyphs)
}
ot_shape_glyphs_closure_vals :: proc(
	font: ^font_t,
	buffer: ^buffer_t,
	features: [^]feature_t,
	num_features: c.uint,
) -> set_t {
	out_glyphs: set_t
	ot_shape_glyphs_closure_c(font, buffer, features, num_features, &out_glyphs)
	return out_glyphs
}
ot_shape_glyphs_closure :: proc {
	ot_shape_glyphs_closure_c,
	ot_shape_glyphs_closure_slice,
	ot_shape_glyphs_closure_vals,
}
ot_shape_plan_collect_lookups_vals :: proc(shape_plan: ^shape_plan_t, table_tag: tag_t) -> set_t {
	out_lookup_indexes: set_t
	ot_shape_plan_collect_lookups_c(shape_plan, table_tag, &out_lookup_indexes)
	return out_lookup_indexes
}
ot_shape_plan_collect_lookups :: proc {
	ot_shape_plan_collect_lookups_c,
	ot_shape_plan_collect_lookups_vals,
}
ot_tags_from_script_vals :: proc(script: script_t) -> (tag_t, tag_t) {
	out_script_tag_1: tag_t
	out_script_tag_2: tag_t
	ot_tags_from_script_c(script, &out_script_tag_1, &out_script_tag_2)
	return out_script_tag_1, out_script_tag_2
}
ot_tags_from_script :: proc {
	ot_tags_from_script_c,
	ot_tags_from_script_vals,
}
ot_tags_to_script_and_language_vals :: proc(
	script_tag: tag_t,
	language_tag: tag_t,
) -> (
	script_t,
	language_t,
) {
	out_script: script_t
	out_language: language_t
	ot_tags_to_script_and_language_c(script_tag, language_tag, &out_script, &out_language)
	return out_script, out_language
}
ot_tags_to_script_and_language :: proc {
	ot_tags_to_script_and_language_c,
	ot_tags_to_script_and_language_vals,
}
ot_var_find_axis_vals :: proc(
	face: ^face_t,
	axis_tag: tag_t,
	axis_index: ^c.uint,
) -> (
	bool_t,
	ot_var_axis_t,
) {
	out_axis_info: ot_var_axis_t
	res := ot_var_find_axis_c(face, axis_tag, axis_index, &out_axis_info)
	return res, out_axis_info
}
ot_var_find_axis :: proc {
	ot_var_find_axis_c,
	ot_var_find_axis_vals,
}
ot_var_find_axis_info_vals :: proc(
	face: ^face_t,
	axis_tag: tag_t,
) -> (
	bool_t,
	ot_var_axis_info_t,
) {
	out_axis_info: ot_var_axis_info_t
	res := ot_var_find_axis_info_c(face, axis_tag, &out_axis_info)
	return res, out_axis_info
}
ot_var_find_axis_info :: proc {
	ot_var_find_axis_info_c,
	ot_var_find_axis_info_vals,
}
ot_var_normalize_coords_vals :: proc(
	face: ^face_t,
	coords_length: c.uint,
	design_coords: ^c.float,
) -> c.int {
	out_normalized_coords: c.int
	ot_var_normalize_coords_c(face, coords_length, design_coords, &out_normalized_coords)
	return out_normalized_coords
}
ot_var_normalize_coords :: proc {
	ot_var_normalize_coords_c,
	ot_var_normalize_coords_vals,
}
paint_custom_palette_color_vals :: proc(
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
	color_index: c.uint,
) -> (
	bool_t,
	color_t,
) {
	out_color: color_t
	res := paint_custom_palette_color_c(funcs, paint_data, color_index, &out_color)
	return res, out_color
}
paint_custom_palette_color :: proc {
	paint_custom_palette_color_c,
	paint_custom_palette_color_vals,
}
paint_push_clip_path_start_vals :: proc(
	funcs: ^paint_funcs_t,
	paint_data: ^rawptr,
) -> (
	^draw_funcs_t,
	^rawptr,
) {
	out_draw_data: ^rawptr
	res := paint_push_clip_path_start_c(funcs, paint_data, &out_draw_data)
	return res, out_draw_data
}
paint_push_clip_path_start :: proc {
	paint_push_clip_path_start_c,
	paint_push_clip_path_start_vals,
}
paint_reduce_linear_anchors_vals :: proc(
	x0: c.float,
	y0: c.float,
	x1: c.float,
	y1: c.float,
	x2: c.float,
	y2: c.float,
) -> (
	c.float,
	c.float,
	c.float,
	c.float,
) {
	out_xx0: c.float
	out_yy0: c.float
	out_xx1: c.float
	out_yy1: c.float
	paint_reduce_linear_anchors_c(x0, y0, x1, y1, x2, y2, &out_xx0, &out_yy0, &out_xx1, &out_yy1)
	return out_xx0, out_yy0, out_xx1, out_yy1
}
paint_reduce_linear_anchors :: proc {
	paint_reduce_linear_anchors_c,
	paint_reduce_linear_anchors_vals,
}
script_from_string_slice :: proc(str: []u8) -> script_t {
	return script_from_string_c(raw_data(str), c.int(len(str)))
}
script_from_string :: proc {
	script_from_string_c,
	script_from_string_slice,
}
set_add_sorted_array_slice :: proc(set: ^set_t, sorted_codepoints: []codepoint_t) {
	set_add_sorted_array_c(set, raw_data(sorted_codepoints), c.uint(len(sorted_codepoints)))
}
set_add_sorted_array :: proc {
	set_add_sorted_array_c,
	set_add_sorted_array_slice,
}
set_next_many_slice :: proc(set: ^set_t, codepoint: codepoint_t, out: []codepoint_t) -> c.uint {
	return set_next_many_c(set, codepoint, raw_data(out), c.uint(len(out)))
}
set_next_many :: proc {
	set_next_many_c,
	set_next_many_slice,
}
shape_slice :: proc(font: ^font_t, buffer: ^buffer_t, features: []feature_t) {
	shape_c(font, buffer, raw_data(features), c.uint(len(features)))
}
shape :: proc {
	shape_c,
	shape_slice,
}
shape_full_strings :: proc(
	font: ^font_t,
	buffer: ^buffer_t,
	features: [^]feature_t,
	num_features: c.uint,
	shaper_list: []string,
	allocator := context.allocator,
) -> bool_t {
	_cv_4 := glib.cstrv(shaper_list, allocator)
	defer glib.cstrv_free(_cv_4, allocator)
	return shape_full_c(font, buffer, features, num_features, _cv_4)
}
shape_full_slice :: proc(
	font: ^font_t,
	buffer: ^buffer_t,
	features: []feature_t,
	shaper_list: [^]cstring,
) -> bool_t {
	return shape_full_c(font, buffer, raw_data(features), c.uint(len(features)), shaper_list)
}
shape_full :: proc {
	shape_full_c,
	shape_full_strings,
	shape_full_slice,
}
shape_plan_create_strings :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: [^]feature_t,
	num_user_features: c.uint,
	shaper_list: []string,
	allocator := context.allocator,
) -> ^shape_plan_t {
	_cv_4 := glib.cstrv(shaper_list, allocator)
	defer glib.cstrv_free(_cv_4, allocator)
	return shape_plan_create_c(face, props, user_features, num_user_features, _cv_4)
}
shape_plan_create_slice :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: []feature_t,
	shaper_list: [^]cstring,
) -> ^shape_plan_t {
	return shape_plan_create_c(
		face,
		props,
		raw_data(user_features),
		c.uint(len(user_features)),
		shaper_list,
	)
}
shape_plan_create :: proc {
	shape_plan_create_c,
	shape_plan_create_strings,
	shape_plan_create_slice,
}
shape_plan_create2_strings :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: [^]feature_t,
	num_user_features: c.uint,
	coords: [^]c.int,
	num_coords: c.uint,
	shaper_list: []string,
	allocator := context.allocator,
) -> ^shape_plan_t {
	_cv_6 := glib.cstrv(shaper_list, allocator)
	defer glib.cstrv_free(_cv_6, allocator)
	return shape_plan_create2_c(
		face,
		props,
		user_features,
		num_user_features,
		coords,
		num_coords,
		_cv_6,
	)
}
shape_plan_create2_slice :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: []feature_t,
	coords: []c.int,
	shaper_list: [^]cstring,
) -> ^shape_plan_t {
	return shape_plan_create2_c(
		face,
		props,
		raw_data(user_features),
		c.uint(len(user_features)),
		raw_data(coords),
		c.uint(len(coords)),
		shaper_list,
	)
}
shape_plan_create2 :: proc {
	shape_plan_create2_c,
	shape_plan_create2_strings,
	shape_plan_create2_slice,
}
shape_plan_create_cached_strings :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: [^]feature_t,
	num_user_features: c.uint,
	shaper_list: []string,
	allocator := context.allocator,
) -> ^shape_plan_t {
	_cv_4 := glib.cstrv(shaper_list, allocator)
	defer glib.cstrv_free(_cv_4, allocator)
	return shape_plan_create_cached_c(face, props, user_features, num_user_features, _cv_4)
}
shape_plan_create_cached_slice :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: []feature_t,
	shaper_list: [^]cstring,
) -> ^shape_plan_t {
	return shape_plan_create_cached_c(
		face,
		props,
		raw_data(user_features),
		c.uint(len(user_features)),
		shaper_list,
	)
}
shape_plan_create_cached :: proc {
	shape_plan_create_cached_c,
	shape_plan_create_cached_strings,
	shape_plan_create_cached_slice,
}
shape_plan_create_cached2_strings :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: [^]feature_t,
	num_user_features: c.uint,
	coords: [^]c.int,
	num_coords: c.uint,
	shaper_list: []string,
	allocator := context.allocator,
) -> ^shape_plan_t {
	_cv_6 := glib.cstrv(shaper_list, allocator)
	defer glib.cstrv_free(_cv_6, allocator)
	return shape_plan_create_cached2_c(
		face,
		props,
		user_features,
		num_user_features,
		coords,
		num_coords,
		_cv_6,
	)
}
shape_plan_create_cached2_slice :: proc(
	face: ^face_t,
	props: ^segment_properties_t,
	user_features: []feature_t,
	coords: []c.int,
	shaper_list: [^]cstring,
) -> ^shape_plan_t {
	return shape_plan_create_cached2_c(
		face,
		props,
		raw_data(user_features),
		c.uint(len(user_features)),
		raw_data(coords),
		c.uint(len(coords)),
		shaper_list,
	)
}
shape_plan_create_cached2 :: proc {
	shape_plan_create_cached2_c,
	shape_plan_create_cached2_strings,
	shape_plan_create_cached2_slice,
}
shape_plan_execute_slice :: proc(
	shape_plan: ^shape_plan_t,
	font: ^font_t,
	buffer: ^buffer_t,
	features: []feature_t,
) -> bool_t {
	return shape_plan_execute_c(
		shape_plan,
		font,
		buffer,
		raw_data(features),
		c.uint(len(features)),
	)
}
shape_plan_execute :: proc {
	shape_plan_execute_c,
	shape_plan_execute_slice,
}
tag_from_string_slice :: proc(str: []u8) -> tag_t {
	return tag_from_string_c(raw_data(str), c.int(len(str)))
}
tag_from_string :: proc {
	tag_from_string_c,
	tag_from_string_slice,
}
unicode_compose_vals :: proc(
	ufuncs: ^unicode_funcs_t,
	a: codepoint_t,
	b: codepoint_t,
) -> (
	bool_t,
	codepoint_t,
) {
	out_ab: codepoint_t
	res := unicode_compose_c(ufuncs, a, b, &out_ab)
	return res, out_ab
}
unicode_compose :: proc {
	unicode_compose_c,
	unicode_compose_vals,
}
unicode_decompose_vals :: proc(
	ufuncs: ^unicode_funcs_t,
	ab: codepoint_t,
) -> (
	bool_t,
	codepoint_t,
	codepoint_t,
) {
	out_a: codepoint_t
	out_b: codepoint_t
	res := unicode_decompose_c(ufuncs, ab, &out_a, &out_b)
	return res, out_a, out_b
}
unicode_decompose :: proc {
	unicode_decompose_c,
	unicode_decompose_vals,
}
unicode_decompose_compatibility_vals :: proc(
	ufuncs: ^unicode_funcs_t,
	u: codepoint_t,
) -> (
	c.uint,
	codepoint_t,
) {
	out_decomposed: codepoint_t
	res := unicode_decompose_compatibility_c(ufuncs, u, &out_decomposed)
	return res, out_decomposed
}
unicode_decompose_compatibility :: proc {
	unicode_decompose_compatibility_c,
	unicode_decompose_compatibility_vals,
}
variation_from_string_slice :: proc(str: []u8, variation: ^variation_t) -> bool_t {
	return variation_from_string_c(raw_data(str), c.int(len(str)), variation)
}
variation_from_string_vals :: proc(str: [^]u8, len_: c.int) -> (bool_t, variation_t) {
	out_variation: variation_t
	res := variation_from_string_c(str, len_, &out_variation)
	return res, out_variation
}
variation_from_string :: proc {
	variation_from_string_c,
	variation_from_string_slice,
	variation_from_string_vals,
}
