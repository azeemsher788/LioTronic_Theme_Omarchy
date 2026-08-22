local active_border_color = { colors = { "rgba(8be9fdee)", "rgba(bd93f9ee)" }, angle = 45 }
local inactive_border_color = "rgb(1e1e1e)"

hl.config({
	general = {
		col = {
			active_border = active_border_color,
			inactive_border = inactive_border_color,
		},
	},
	group = {
		col = {
			border_active = active_border_color,
			border_inactive = inactive_border_color,
		},
	},
})

hl.config({
	decoration = {
		--     -- Use round window corners.
		rounding = 8,
		blur = {
			enabled = true,
			size = 1,
			passes = 2,
		},

		--
		--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
		--     dim_inactive = true,
		--     dim_strength = 0.15,
	},
})

-- Keep your bezier curves and the enable toggle inside the main config table
hl.config({
	animations = {
		enabled = true,
		bezier = {
			"easeOutQuint, 0.23, 1, 0.32, 1",
			"easeInOutCubic, 0.65, 0.05, 0.36, 1",
			"linear, 0, 0, 1, 1",
			"almostLinear, 0.5, 0.5, 0.75, 1.0",
			"quick, 0.15, 0, 0.1, 1",
			"customEase, 0.4, 0, 0.2, 1",
		},
	},
})
hl.curve("rubber", { type = "spring", mass = 1, stiffness = 70, dampening = 10 })

-- Declare your animations OUTSIDE the config table using the modern API
hl.animation({ leaf = "workspaces", enabled = true, speed = 3, bezier = "quick", style = "slide" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "border", enabled = true, speed = 2.5, spring = "rubber" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 3.0, spring = "rubber" })
hl.layer_rule({
	match = {
		namespace = "^(omarchy-menu|omarchy-image-selector|omarchy-emojis|omarchy-clipboard)$",
	},
	no_anim = false,
	animation = "popin",
	blur = true,
	ignore_alpha = 0.5,
})
hl.layer_rule({
	match = {
		namespace = "^(omarchy-notifications)$",
	},
	no_anim = false,
	animation = "slide left",
	blur = true,
	ignore_alpha = 0.6,
})
