return {
	tooltips = {
		type = "combo",
		name = "Tooltips",
		tooltips = { short = "Tooltip length when hovering" },
		values = { "long", "short", "none" },
		valueTooltips = {
			{ long = "When hovering over menu options, display a detailed tooltip", short = "Display detailed tooltip" },
			{ short = "Shorten tooltip" }
		},
		default = "long"
	},

	copySingle = {
		type = "bool",
		name = "Place Copied Event",
		tooltips = { short = "Place the last copied single event" },
		default = true,
		off = false
	}
}
