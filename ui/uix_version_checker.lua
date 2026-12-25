local ffi = require("ffi")
local C = ffi.C
local menu = {
	name = "VersionChecker",
}

function menu.init()
	Menus = Menus or { }
	table.insert(Menus, menu)
	if Helper then
		Helper.registerMenu(menu)
	end

	menu.uix_gameVersionString = GetVersionString()
	menu.uix_gameVersion = tonumber(menu.uix_gameVersionString:match("%-?%d+%.?%d*"))
	menu.uix_expectedVersion = 9.00
	-- DebugError("uix_gameVersionString " .. tostring(menu.uix_gameVersionString))
	-- DebugError("uix_gameVersion " .. tostring(menu.uix_gameVersion))
	-- DebugError("uix_expectedVersion " .. tostring(menu.uix_expectedVersion))
	if menu.uix_gameVersion ~= menu.uix_expectedVersion then
		OpenMenu("VersionChecker", { 0, 0 }, nil)
	end
end

function menu.onShowMenu()
	menu.width = Helper.viewWidth
	menu.height = Helper.viewHeight
	menu.frame = Helper.createFrameHandle(menu, {
		layer = config.optionsLayer,
		x = 0,
		y = 0,
		width = menu.width,
		height = menu.height,
		standardButtons = {},
	})
	local ftable = menu.frame:addTable(1, { tabOrder = 1 })
	-- <t id="201">UI Extensions is not compatible with this version of the game.</t>
	local row = ftable:addRow(true, {})
	row[1]:createText(ReadText(101475, 201))

	-- local row = ftable:addRow(true, {})
	-- row[1]:createText("uix_gameVersionString: " .. tostring(menu.uix_gameVersionString))
	-- local row = ftable:addRow(true, {})
	-- row[1]:createText("uix_gameVersion: " .. tostring(menu.uix_gameVersion))
	-- local row = ftable:addRow(true, {})
	-- row[1]:createText("uix_expectedVersion: " .. tostring(menu.uix_expectedVersion))

	-- <t id="4876">Exit to Desktop</t>
	local row = ftable:addRow(true, {})
	row[1]:createButton():setText(ReadText(1001, 4876))
	row[1].handlers.onClick = function() return QuitGame() end
	menu.frame:display()
end

menu.init()
