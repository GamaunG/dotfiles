local function layout_bind(bind_table)
	return function()
		local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
		if not workspace then
			return
		end

		local action = bind_table[workspace.tiled_layout] or bind_table.default
		if not action then
			return
		end

		if type(action) == "function" then
			action()
		else
			hl.dispatch(action)
		end
	end
end

local maximized_cols = {}
hl.on("window.close", function(win)
	if win and win.address then
		maximized_cols[win.address] = nil
	end
end)

local function toggle_scrolling_maximize()
	local w = hl.get_active_window()
	if not w or not w.address then
		return
	end
	if maximized_cols[w.address] then
		maximized_cols[w.address] = nil
		hl.dispatch(hl.dsp.layout("colresize 0.667"))
	else
		maximized_cols[w.address] = true
		hl.dispatch(hl.dsp.layout("colresize 1.0"))
	end
end

-- DMS keybinds

-- === Application Launchers ===
hl.bind("SUPER + T", hl.dsp.exec_cmd("alacritty"))
hl.bind("SUPER + SHIFT + T", hl.dsp.exec_cmd("alacritty --class=floating"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("nautilus --new-window"))
hl.bind("SUPER + SHIFT + R", hl.dsp.exec_cmd("~/.local/bin/ocr"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("~/.local/bin/wofipass"))
hl.bind("CTRL + SHIFT + R", hl.dsp.exec_cmd("killall -SIGUSR1 gpu-screen-recorder"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("dms ipc call spotlight toggle"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("dms ipc call clipboard toggle"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("dms ipc call processlist focusOrToggle"))
hl.bind("SUPER + N", hl.dsp.exec_cmd("dms ipc call notifications toggle"))
hl.bind("SUPER + SHIFT + N", hl.dsp.exec_cmd("dms ipc call notepad toggle"))
hl.bind("SUPER + SHIFT + DELETE", hl.dsp.exec_cmd("hyprctl kill"))
hl.bind("SUPER + SHIFT + ESCAPE", hl.dsp.exec_cmd("dms ipc call powermenu toggle"))

-- === Cheat sheet
hl.bind("SUPER + SHIFT + Slash", hl.dsp.exec_cmd("dms ipc call keybinds toggle hyprland"))

-- === Security ===
hl.bind("SUPER + ESCAPE", hl.dsp.exec_cmd("dms ipc call lock lock"))

-- === Audio Controls ===
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("dms ipc call audio increment 5"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("dms ipc call audio decrement 5"), { locked = true, repeating = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("dms ipc call audio mute"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("dms ipc call audio micmute"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("dms ipc call mpris playPause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("dms ipc call mpris previous"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("dms ipc call mpris next"), { locked = true })
hl.bind(
	"CTRL + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("dms ipc call mpris increment 3"),
	{ locked = true, repeating = true }
)
hl.bind(
	"CTRL + XF86AudioLowerVolume",
	hl.dsp.exec_cmd("dms ipc call mpris decrement 3"),
	{ locked = true, repeating = true }
)

-- === Brightness Controls ===
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd([[dms ipc call brightness increment 5 ""]]),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd([[dms ipc call brightness decrement 5 ""]]),
	{ locked = true, repeating = true }
)

-- === Window Management ===
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind(
	"SUPER + F",
	layout_bind({
		scrolling = toggle_scrolling_maximize,
		default = hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
	})
)
hl.bind("SUPER + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind("SUPER + G", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + O", hl.dsp.window.pin({ action = "toggle" }))
hl.bind("SUPER + W", hl.dsp.group.toggle())
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("dms ipc call window-rules toggle"))
hl.bind("SUPER + S", hl.dsp.exec_cmd("dms ipc call hypr toggleOverview"))
hl.bind("SUPER + Tab", hl.dsp.focus({ workspace = "previous" }))

-- === Focus Navigation ===
hl.bind(
	"SUPER + left",
	layout_bind({
		scrolling = hl.dsp.layout("focus l"),
		default = hl.dsp.focus({ direction = "l" }),
	})
)
hl.bind(
	"SUPER + right",
	layout_bind({
		scrolling = hl.dsp.layout("focus r"),
		default = hl.dsp.focus({ direction = "r" }),
	})
)
hl.bind("SUPER + down", hl.dsp.focus({ direction = "d" }))
hl.bind("SUPER + up", hl.dsp.focus({ direction = "u" }))

hl.bind(
	"SUPER + H",
	layout_bind({
		scrolling = hl.dsp.layout("focus l"),
		default = hl.dsp.focus({ direction = "l" }),
	})
)
hl.bind(
	"SUPER + L",
	layout_bind({
		scrolling = hl.dsp.layout("focus r"),
		default = hl.dsp.focus({ direction = "r" }),
	})
)
hl.bind("SUPER + J", hl.dsp.focus({ direction = "d" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "u" }))

-- === Window / Column Movement ===
hl.bind(
	"SUPER + SHIFT + left",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol l"),
		default = hl.dsp.window.move({ direction = "l" }),
	})
)
hl.bind(
	"SUPER + SHIFT + right",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol r"),
		default = hl.dsp.window.move({ direction = "r" }),
	})
)
hl.bind("SUPER + SHIFT + down", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + up", hl.dsp.window.move({ direction = "u" }))

hl.bind(
	"SUPER + SHIFT + H",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol l"),
		default = hl.dsp.window.move({ direction = "l" }),
	})
)
hl.bind(
	"SUPER + SHIFT + L",
	layout_bind({ scrolling = hl.dsp.layout("swapcol r"), default = hl.dsp.window.move({ direction = "r" }) })
)
hl.bind("SUPER + SHIFT + J", hl.dsp.window.move({ direction = "d" }))
hl.bind("SUPER + SHIFT + K", hl.dsp.window.move({ direction = "u" }))
hl.bind("ALT + TAB", hl.dsp.window.cycle_next())
hl.bind("SHIFT + ALT + TAB", hl.dsp.window.cycle_next({ prev = true }))

-- === Column Navigation ===
hl.bind("SUPER + Home", hl.dsp.focus({ window = "first" }))
hl.bind("SUPER + End", hl.dsp.focus({ window = "last" }))

-- === Monitor Navigation ===
hl.bind("SUPER + CTRL + left", hl.dsp.focus({ monitor = "l" }))
hl.bind("SUPER + CTRL + right", hl.dsp.focus({ monitor = "r" }))
hl.bind("SUPER + CTRL + H", hl.dsp.focus({ monitor = "l" }))
hl.bind("SUPER + CTRL + J", hl.dsp.focus({ monitor = "d" }))
hl.bind("SUPER + CTRL + K", hl.dsp.focus({ monitor = "u" }))
hl.bind("SUPER + CTRL + L", hl.dsp.focus({ monitor = "r" }))

-- === Move to Monitor ===
hl.bind("SUPER + SHIFT + CTRL + left", hl.dsp.window.move({ monitor = "l" }))
hl.bind("SUPER + SHIFT + CTRL + down", hl.dsp.window.move({ monitor = "d" }))
hl.bind("SUPER + SHIFT + CTRL + up", hl.dsp.window.move({ monitor = "u" }))
hl.bind("SUPER + SHIFT + CTRL + right", hl.dsp.window.move({ monitor = "r" }))
hl.bind("SUPER + SHIFT + CTRL + H", hl.dsp.window.move({ monitor = "l" }))
hl.bind("SUPER + SHIFT + CTRL + J", hl.dsp.window.move({ monitor = "d" }))
hl.bind("SUPER + SHIFT + CTRL + K", hl.dsp.window.move({ monitor = "u" }))
hl.bind("SUPER + SHIFT + CTRL + L", hl.dsp.window.move({ monitor = "r" }))

-- === Workspace Navigation ===
hl.bind("SUPER + Page_Down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + Page_Up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + U", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + I", hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + CTRL + down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + CTRL + up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("SUPER + CTRL + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + CTRL + I", hl.dsp.window.move({ workspace = "e-1" }))

-- === Move Workspaces ===
hl.bind("SUPER + SHIFT + Page_Down", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + Page_Up", hl.dsp.window.move({ workspace = "e-1" }))
hl.bind("SUPER + SHIFT + U", hl.dsp.window.move({ workspace = "e+1" }))
hl.bind("SUPER + SHIFT + I", hl.dsp.window.move({ workspace = "e-1" }))

-- === Mouse Wheel Navigation ===
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(
	"SUPER + SHIFT + mouse_down",
	layout_bind({
		scrolling = hl.dsp.layout("focus r"),
		default = hl.dsp.focus({ direction = "r" }),
	})
)
hl.bind(
	"SUPER + SHIFT + mouse_up",
	layout_bind({
		scrolling = hl.dsp.layout("focus l"),
		default = hl.dsp.focus({ direction = "l" }),
	})
)
hl.bind(
	"SUPER + CTRL + SHIFT + mouse_down",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol r"),
		default = hl.dsp.window.move({ direction = "r" }),
	})
)
hl.bind(
	"SUPER + CTRL + SHIFT + mouse_up",
	layout_bind({
		scrolling = hl.dsp.layout("swapcol l"),
		default = hl.dsp.window.move({ direction = "l" }),
	})
)

-- === Touchpad Gestures ===
hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- === Numbered Workspaces ===
hl.bind("SUPER + 1", hl.dsp.focus({ workspace = "1" }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = "2" }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = "3" }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = "4" }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = "5" }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = "6" }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = "7" }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = "8" }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = "9" }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = "10" }))

-- === Move to Numbered Workspaces ===
hl.bind("SUPER + SHIFT + 1", hl.dsp.window.move({ workspace = "1" }))
hl.bind("SUPER + SHIFT + 2", hl.dsp.window.move({ workspace = "2" }))
hl.bind("SUPER + SHIFT + 3", hl.dsp.window.move({ workspace = "3" }))
hl.bind("SUPER + SHIFT + 4", hl.dsp.window.move({ workspace = "4" }))
hl.bind("SUPER + SHIFT + 5", hl.dsp.window.move({ workspace = "5" }))
hl.bind("SUPER + SHIFT + 6", hl.dsp.window.move({ workspace = "6" }))
hl.bind("SUPER + SHIFT + 7", hl.dsp.window.move({ workspace = "7" }))
hl.bind("SUPER + SHIFT + 8", hl.dsp.window.move({ workspace = "8" }))
hl.bind("SUPER + SHIFT + 9", hl.dsp.window.move({ workspace = "9" }))
hl.bind("SUPER + SHIFT + 0", hl.dsp.window.move({ workspace = "10" }))

-- === Column Management ===
hl.bind(
	"SUPER + bracketleft",
	layout_bind({
		scrolling = hl.dsp.layout("consume_or_expel prev"),
		dwindle = hl.dsp.layout("preselect l"),
	})
)
hl.bind(
	"SUPER + bracketright",
	layout_bind({
		scrolling = hl.dsp.layout("consume_or_expel next"),
		dwindle = hl.dsp.layout("preselect r"),
	})
)
hl.bind(
	"SUPER + period",
	layout_bind({
		scrolling = hl.dsp.layout("promote"),
	})
)

-- === Sizing & Layout ===
hl.bind(
	"SUPER + CTRL + F",
	layout_bind({
		scrolling = hl.dsp.layout("fit expand"),
		default = hl.dsp.window.fullscreen({ mode = "maximized", action = "set" }),
	})
)
hl.bind(
	"SUPER + C",
	layout_bind({
		scrolling = hl.dsp.layout("center"),
	})
)
hl.bind(
	"SUPER + CTRL + C",
	layout_bind({
		scrolling = hl.dsp.layout("fit visible"),
	})
)
hl.bind(
	"SUPER + R",
	layout_bind({
		scrolling = hl.dsp.layout("colresize +conf"),
		dwindle = hl.dsp.layout("togglesplit"),
	})
)
hl.bind(
	"SUPER + ALT + R",
	layout_bind({
		scrolling = hl.dsp.layout("colresize -conf"),
		dwindle = hl.dsp.layout("swapsplit"),
	})
)

hl.bind(
	"SUPER + minus",
	layout_bind({
		scrolling = hl.dsp.layout("colresize -0.05"),
		default = hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
	}),
	{ repeating = true }
)
hl.bind(
	"SUPER + equal",
	layout_bind({
		scrolling = hl.dsp.layout("colresize +0.05"),
		default = hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
	}),
	{ repeating = true }
)

hl.bind("SUPER + SHIFT + Space", function()
	local ws = hl.get_active_special_workspace() or hl.get_active_workspace()
	if not ws then
		return
	end
	local next_layout = ws.tiled_layout == "scrolling" and "dwindle" or "scrolling"
	hl.workspace_rule({ workspace = ws.addressable_name, layout = next_layout })
	hl.notification.create({ text = "Layout: " .. next_layout, timeout = 1000, icon = "info" })
end)

-- === Move/resize windows with mainMod + LMB/RMB and dragging ===
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true, description = "Move window" })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true, description = "Resize window" })

hl.bind(
	"SUPER + code:20",
	hl.dsp.window.resize({ x = -100, y = 0, relative = true }),
	{ description = "Expand window left" }
)
hl.bind(
	"SUPER + code:21",
	hl.dsp.window.resize({ x = 100, y = 0, relative = true }),
	{ description = "Shrink window left" }
)

-- === Manual Sizing ===
hl.bind("SUPER + minus", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + equal", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + SHIFT + minus", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind("SUPER + SHIFT + equal", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + H", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + J", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + K", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + L", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }), { repeating = true })
hl.bind("SUPER + CTRL + right", hl.dsp.window.resize({ x = 100, y = 0, relative = true }), { repeating = true })

-- === Screenshots ===
hl.bind("Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --cursor save screen"))
hl.bind("CTRL + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --cursor copy screen -"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --freeze save area"))
hl.bind("CTRL + SHIFT + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --freeze copy area -"))
hl.bind("ALT + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --cursor save active"))
hl.bind("CTRL + ALT + Print", hl.dsp.exec_cmd("~/.config/hypr/scripts/grimblast --cursor copy active -"))

-- === Display Profiles ===
hl.bind("SUPER + P", hl.dsp.exec_cmd("dms ipc outputs cycleProfile"))

-- === System Controls ===
hl.bind("SUPER + SHIFT + P", hl.dsp.dpms({ action = "toggle" }))

hl.bind("SUPER + SHIFT + ALT + P", hl.dsp.submap("passthru"))
hl.define_submap("passthru", function()
	hl.bind("SUPER + SHIFT + ALT + ESCAPE", hl.dsp.submap("reset"))
end)
