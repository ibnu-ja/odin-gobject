package helper

import "core:log"
import "core:testing"
import glib "../bindings/glib"

@(test)
test_glib_logger_level_map :: proc(t: ^testing.T) {
	testing.expect_value(t, default_level_map(.Debug, false), glib.LogLevelFlags{.LEVEL_DEBUG})
	testing.expect_value(t, default_level_map(.Info, false), glib.LogLevelFlags{.LEVEL_MESSAGE})
	testing.expect_value(t, default_level_map(.Warning, false), glib.LogLevelFlags{.LEVEL_WARNING})
	testing.expect_value(t, default_level_map(.Error, false), glib.LogLevelFlags{.LEVEL_CRITICAL})
	testing.expect_value(t, default_level_map(.Error, true), glib.LogLevelFlags{.LEVEL_ERROR})
	testing.expect_value(t, default_level_map(.Fatal, false), glib.LogLevelFlags{.LEVEL_ERROR})
}

@(test)
test_glib_logger_default_and_structured :: proc(t: ^testing.T) {
	// Default handler backend
	l1 := create_glib_logger("OdinGirTest")
	defer destroy_glib_logger(l1)
	l1.procedure(l1.data, .Info, "default handler message", l1.options)

	// Structured backend with custom level_map override
	cfg := Glib_Logger_Config{
		lowest    = .Debug,
		opts      = DEFAULT_GLIB_LOGGER_OPTS,
		backend   = .Structured,
		level_map = proc(level: log.Level) -> glib.LogLevelFlags {
			return {.LEVEL_DEBUG}
		},
	}
	l2 := create_glib_logger("OdinGirTest", cfg)
	defer destroy_glib_logger(l2)
	l2.procedure(l2.data, .Info, "structured message", l2.options)
}
