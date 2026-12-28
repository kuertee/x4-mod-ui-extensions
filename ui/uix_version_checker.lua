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
	menu.uix_expectedVersionString = "9.00 (634655)"
	-- menu.uix_gameVersion = tonumber(menu.uix_gameVersionString:match("%-?%d+%.?%d*"))
	-- DebugError("uix_gameVersionString " .. tostring(menu.uix_gameVersionString))
	-- DebugError("uix_expectedVersionString " .. tostring(menu.uix_expectedVersionString))
	if menu.uix_gameVersionString ~= menu.uix_expectedVersionString then
		OpenMenu("VersionChecker", { 0, 0 }, nil)
	end
end

function menu.onShowMenu()
	menu.width = Helper.viewWidth * 0.1875
	menu.height = Helper.viewHeight * 0.25
	menu.frame = Helper.createFrameHandle(menu, {
		layer = config.optionsLayer,
		x = Helper.viewWidth * 0.5 - menu.width * 0.5,
		y = Helper.viewHeight * 0.5 - menu.height * 0.5,
		width = menu.width,
		height = menu.height,
		standardButtons = {},
	})
	menu.frame:setBackground("solid", { color = Color["frame_background_semitransparent"] })

	local ftable = menu.frame:addTable(1, { tabOrder = 1 })
	-- <t id="201">UI Extensions is not compatible with this version of the game.</t>
	local row = ftable:addRow(false, {})
	row[1]:createText()

	local row = ftable:addRow(false, {})
	row[1]:createText(ReadText(101475, 201), {wordwrap = true})

	local row = ftable:addRow(false, {})
	row[1]:createText()

	-- <t id="202">Game version: $GAME_VERSION$.</t>
	local row = ftable:addRow(false, {})
	local text = string.gsub(ReadText(101475, 202), "%$GAME_VERSION%$", menu.uix_gameVersionString)
	row[1]:createText(text)

	-- <t id="203">Expected version: $EXPECTED_VERSION$.</t>
	local row = ftable:addRow(false, {})
	local text = string.gsub(ReadText(101475, 203), "%$EXPECTED_VERSION%$", menu.uix_expectedVersionString)
	row[1]:createText(text)

	local row = ftable:addRow(false, {})
	row[1]:createText()

	-- <t id="204">Disable UI Extensions then exit to Desktop.</t>
	-- <t id="4876">Exit to Desktop</t>
	-- <t id="205">Continue to the Start Menu.</t>
	local extensions = GetExtensionList()
	-- for _, extension in ipairs(extensions) do
	-- 	Helper.debugText_forced("extension", extension)
	-- end

	local row = ftable:addRow(true, {})
	row[1]:createButton():setText(ReadText(101475, 204))
	row[1].handlers.onClick = function()
		for _, extension in ipairs(extensions) do
			Helper.debugText_forced("extension", extension)
			if extension.id == "kuerteeUIExtensionsAndHUD" or extension.id == "ws_3477279743" or extension.name == "kuertee UI Extensions and HUD" then
				SetExtensionSettings(extension.id, extension.personal, "enable", false)
			end
		end
		QuitGame()
		return
	end

	local row = ftable:addRow(true, {})
	row[1]:createButton():setText(ReadText(1001, 4876))
	row[1].handlers.onClick = function() return QuitGame() end

	local row = ftable:addRow(true, {})
	row[1]:createButton():setText(ReadText(101475, 205))
	row[1].handlers.onClick = function()
		return Helper.closeMenuAndOpenNewMenu(menu, "OptionsMenu", { 0, 0,}, true)
	end

	menu.frame.properties.height = ftable:getFullHeight()
	menu.frame:display()
end

menu.init()
