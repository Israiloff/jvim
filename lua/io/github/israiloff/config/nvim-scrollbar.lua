-- The scrollbar thumb is deliberately the Darcula keyword orange rather than a
-- neutral grey: it is the one thing on the right edge that has to be findable
-- at a glance, and the theme's own scrollbar colour is a low-contrast panel
-- colour meant to disappear.
--
-- The value comes from the colourscheme's palette instead of being copied here.
-- It was copied here, and the copy said `#CD7832` against Darcula's `#CC7832` —
-- a hand-transcribed colour drifts, an imported one cannot.
local palette_ok, palette = pcall(require, "darcula-java.palette")
local thumb_colour = palette_ok and palette.keyword or nil

-- Written for nvim-scrollbar v2. It refuses a v1 table outright rather than
-- translating it — one unknown key fails the whole `setup()` and leaves no
-- scrollbar at all — so the shape matters: everything about the bar lives under
-- `scrollbar`, the handle is called the thumb, and a colour is a highlight
-- definition rather than a `color` key. `docs/migration.md` in the plugin has
-- the full table.
require("scrollbar").setup({
	-- What `require("scrollbar.handlers.gitsigns").setup()` used to do. That
	-- module no longer exists; the hunks come from a provider switched on here.
	-- gitsigns loads on `BufReadPre`, ahead of this, so they are there for the
	-- first paint.
	providers = {
		gitsigns = true,
	},
	scrollbar = {
		show = true,
		hide_if_all_visible = true,
		throttle_ms = 100,
		-- v2 paints a track behind the thumb unless told otherwise. v1 had
		-- none, and a solid column down the edge of every window is exactly
		-- the grey the thumb is meant to stand out from. Layers are listed
		-- bottom to top, so the marks stay readable over the thumb.
		layout = {
			columns = {
				{ "thumb", "marks" },
			},
		},
		thumb = {
			text = " ",
			blend = 40,
			-- Either a definition or the name of a group. With no Darcula
			-- palette to ask, the decision goes to the group — which is what
			-- should happen under any other colourscheme.
			highlight = thumb_colour and { bg = thumb_colour } or "CursorColumn",
			hide_if_all_visible = true,
		},
	},
})
