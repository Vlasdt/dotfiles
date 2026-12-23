hl.on("hyprland.start", function()
	-- Wallpaper is handled by Wayle's built-in wallpaper service.
	hl.exec_cmd("wayle shell")
end)
-- ============================================================
--  MONITORS (нужно, иначе окна некуда выводить)
-- ============================================================
hl.monitor({ output = "eDP-1", mode = "1920x1200@60", position = "auto", scale = 1 })
hl.monitor({ output = "DP-1", mode = "1920x1080@60", position = "0x0", scale = 1 })

-- ============================================================
--  INPUT / GENERAL / MISC (минимум для работы)
-- ============================================================
hl.config({
	input = {
		kb_layout = "us,ru",
		kb_options = "grp:alt_shift_toggle",
		follow_mouse = 1,
		sensitivity = 0,
		touchpad = {
			natural_scroll = false,
			disable_while_typing = true,
		},
	},
	general = {
		gaps_in = 4,
		gaps_out = 6,
		border_size = 2,
		layout = "dwindle",
		col = {
			active_border = { colors = { "rgb(218,111,62)", "rgb(83,53,103)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
	},
	misc = {
		disable_hyprland_logo = true,
		disable_splash_rendering = true,
		mouse_move_enables_dpms = true,
		enable_swallow = false,
		focus_on_activate = false,
	},
	dwindle = {
		preserve_split = true,
	},
})

-- ============================================================
--  DECORATION (синтаксис Hyprland 0.56+)
-- ============================================================
hl.config({
	decoration = {
		rounding = 1,
		active_opacity = 1.0,
		inactive_opacity = 1.0,

		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			xray = false,
			special = false,
			new_optimizations = false,
			ignore_opacity = true,
		},

		shadow = {
			enabled = false,
			range = 4,
			render_power = 3,
			color = "rgba(1a1a1aee)",
			offset = "2 2",
		},
	},
})

-- ============================================================
--  ANIMATIONS (включены, но можно вырубить одной строкой)
-- ============================================================
hl.config({
	animations = { enabled = false },
})

hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.curve("exit", { type = "bezier", points = { { 0.9, -0.2 }, { 0.95, 0.05 } } })

hl.animation({ leaf = "windows", enabled = true, speed = 5, bezier = "overshot", style = "slide" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7, bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "borderangle", enabled = true, speed = 8, bezier = "default" })
hl.animation({ leaf = "fade", enabled = true, speed = 7, bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6, bezier = "default" })

-- ============================================================
--  KEYBINDS
-- ============================================================
local mainMod = "SUPER"

-- --- Applications ---
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd("colorpicker"))
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd("fuzzel"))

-- --- Window management ---
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + T", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))

-- --- Focus ---
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- --- Move windows ---
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.move({ direction = "down" }))

-- --- Resize ---
hl.bind(mainMod .. " + CTRL + left", hl.dsp.window.resize({ x = -20, y = 0 }))
hl.bind(mainMod .. " + CTRL + right", hl.dsp.window.resize({ x = 20, y = 0 }))
hl.bind(mainMod .. " + CTRL + up", hl.dsp.window.resize({ x = 0, y = -20 }))
hl.bind(mainMod .. " + CTRL + down", hl.dsp.window.resize({ x = 0, y = 20 }))

-- --- Workspaces 1..9 ---
for i = 1, 9 do
	hl.bind(mainMod .. " + " .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end
-- Workspace 10 (клавиша 0)
hl.bind(mainMod .. " + 0", hl.dsp.focus({ workspace = 10 }))
hl.bind(mainMod .. " + SHIFT + 0", hl.dsp.window.move({ workspace = 10 }))

-- --- Mouse ---
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- --- Media keys ---
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"), { locked = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-source-mute @DEFAULT_SOURCE@ toggle"), { locked = true })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd("mpc next"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("mpc toggle"), { locked = true })
hl.bind("XF86AudioStop", hl.dsp.exec_cmd("mpc stop"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("mpc prev"), { locked = true })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true })
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5%"), { locked = true })

-- Scratchpad: показать/скрыть, и отправить активное окно туда
hl.bind(mainMod .. " + grave", hl.dsp.workspace.toggle_special("scratchpad"))
hl.bind(mainMod .. " + SHIFT + grave", hl.dsp.window.move({ workspace = "special:scratchpad" }))

-- Отдельные отступы и рамка для scratchpad
hl.workspace_rule({
	workspace = "special:scratchpad",
	gaps_out = 40,
	border_size = 3,
	gaps_in = 20,
})

-- Закрытие крышки: яркость в 0
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("brightnessctl --save && brightnessctl set 0"), { locked = true })

-- Открытие крышки: восстановление яркости
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("brightnessctl --restore"), { locked = true })
