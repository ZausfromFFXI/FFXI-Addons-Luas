_addon.name = 'StorageTracker, st'
_addon.author = 'Ashbel'
_addon.version = '1.0'


local config = require('config')
local texts = require('texts')


--------------------------------------------------------------------------------
-- Settings
--------------------------------------------------------------------------------

local defaults = {
    pos = {
        x = 20,
        y = 200,
    },
    visible = true,
    compact = false,
    bg_alpha = 180,
}

local settings = config.load(defaults)

--------------------------------------------------------------------------------
-- UI
--------------------------------------------------------------------------------

local display = texts.new('', {
    pos = {
        x = settings.pos.x,
        y = settings.pos.y,
    },

    text = {
		   font = 'Consolas',
        -- font = 'Calibri',
size = 12,
        alpha = 255,
        red = 255,
        green = 255,
        blue = 255,
        stroke = {
            width = 2,
            alpha = 255,
            red = 0,
            green = 0,
            blue = 0,
        },
    },

			bg = {
    visible = true,
    alpha = 220,
    red = 10,
    green = 15,
    blue = 25,
},

    flags = {
        draggable = true,
    },
})

--------------------------------------------------------------------------------
-- Visibility
--------------------------------------------------------------------------------

local visible = settings.visible

if visible then
    display:show()
else
    display:hide()
end

--------------------------------------------------------------------------------
-- Storage Definitions
--------------------------------------------------------------------------------





--------------------------------------------------------------------------------
-- Helpers
--------------------------------------------------------------------------------

local function comma_value(n)
    local left, num, right = tostring(n):match('^([^%d]*%d)(%d*)(.-)$')
    return left .. (num:reverse():gsub('(%d%d%d)', '%1,'):reverse()) .. right
end

    -- local percent = free_slots / max_slots

    -- local arrows = math.floor(percent * 10)

    -- if arrows < 0 then
        -- arrows = 0
    -- end

    -- return string.rep('>', arrows)
-- end

--------------------------------------------------------------------------------
-- Display Update
--------------------------------------------------------------------------------	
local function update_display()

    if not visible then
        return
    end

    local items = windower.ffxi.get_items()

    if not items then
        return
    end

    local lines = {}
	table.insert(lines,
	'\\cs(0,255,255)[ StorageTracker ]\\cr')
	
	-- local lines = {} cool strobe effect but causes FPS drops

-- local pulse = (math.sin(os.clock() * 2) + 1) / 2

-- local blue = math.floor(180 + pulse * 75)
-- local green = math.floor(150 + pulse * 105)

-- table.insert(lines,
    -- string.format(
        -- '\\cs(0,%d,%d)[ StorageTracker ]\\cr',
        -- green,
        -- blue
    -- )
-- ) 
	

table.insert(lines,
    '\\cs(100,100,100)====================\\cr')
    table.insert(lines, '')
    table.insert(
    lines,
	'\\cs(255,215,0)Gil: ' ..
    comma_value(items.gil or 0) ..
    '\\cr')
    table.insert(lines, '')


    local bags = {
        {"Inventory", "inventory"},
        {"Safe", "safe"},
        {"Safe2", "safe2"},
        {"Storage", "storage"},
        {"Locker", "locker"},
        {"Satchel", "satchel"},
        {"Sack", "sack"},
        {"Case", "case"},
        {"Wardrobe1", "wardrobe"},
        {"Wardrobe2", "wardrobe2"},
        {"Wardrobe3", "wardrobe3"},
        {"Wardrobe4", "wardrobe4"},
        {"Wardrobe5", "wardrobe5"},
        {"Wardrobe6", "wardrobe6"},
        {"Wardrobe7", "wardrobe7"},
        {"Wardrobe8", "wardrobe8"},
    }

    for _, bag in ipairs(bags) do

        local name = bag[1]
        local key = bag[2]

        local used = items['count_' .. key] or 0
        local max = items['max_' .. key] or 0

        if max > 0 then

            local free = max - used

            if (not settings.compact) or (free <= 15) then

                local color

		if free <= 5 then
    color = '\\cs(255,50,50)'      -- red
		elseif free <= 15 then
    color = '\\cs(255,215,0)'      -- yellow
		else
    color = '\\cs(0,255,128)'      -- green
	end

table.insert(
    lines,
    color ..
	string.format(
    '%-11s %d/%d (%d)',
    name,
    used,
    max,
    free
	) ..
	'\\cr'
	)

    -- string.format(
        -- '%-10s %3d/%3d  %2d free',
        -- name,
        -- used,
        -- max,
        -- free
    -- ) ..
    -- '\\cr'
-- )
            end
        end
    end

    display:text(table.concat(lines, '\n'))
end
--------------------------------------------------------------------------------
-- Commands
--------------------------------------------------------------------------------

windower.register_event('addon command', function(cmd, arg1, arg2)

    cmd = (cmd or ''):lower()

    -------------------------------------------------------------------------
    -- Toggle
    -------------------------------------------------------------------------

    if cmd == '' or cmd == 'toggle' then

        visible = not visible
        settings.visible = visible

        if visible then
            display:show()
            windower.add_to_chat(207, '[StorageTracker] Visible')
        else
            display:hide()
            windower.add_to_chat(207, '[StorageTracker] Hidden')
        end

        config.save(settings)
        return
    end

    -------------------------------------------------------------------------
    -- Show
    -------------------------------------------------------------------------

    if cmd == 'show' then

        visible = true
        settings.visible = true

        display:show()

        config.save(settings)

        windower.add_to_chat(207,
            '[StorageTracker] Visible')
        return
    end

    -------------------------------------------------------------------------
    -- Hide
    -------------------------------------------------------------------------

    if cmd == 'hide' then

        visible = false
        settings.visible = false

        display:hide()

        config.save(settings)

        windower.add_to_chat(207,
            '[StorageTracker] Hidden')
        return
    end

    -------------------------------------------------------------------------
    -- Move
    -------------------------------------------------------------------------

    if cmd == 'move' then

        local x = tonumber(arg1)
        local y = tonumber(arg2)

        if x and y then

            display:pos(x, y)

            settings.pos.x = x
            settings.pos.y = y

            config.save(settings)

            windower.add_to_chat(
                207,
                string.format(
                    '[StorageTracker] Moved to (%d,%d)',
                    x,
                    y
                )
            )
        else
            windower.add_to_chat(
                123,
                '//st move <x> <y>'
            )
        end

        return
    end

    -------------------------------------------------------------------------
    -- Reset
    -------------------------------------------------------------------------

    if cmd == 'reset' then

        settings.pos.x = 20
        settings.pos.y = 200

        display:pos(20, 200)

        config.save(settings)

        windower.add_to_chat(
            207,
            '[StorageTracker] Position Reset'
        )

        return
    end
end)

--------------------------------------------------------------------------------
-- Save Position Periodically
--------------------------------------------------------------------------------

local save_timer = 0

windower.register_event('prerender', function()

    update_display()
	
	local pulse = (math.sin(os.clock() * 2) + 1) / 2
	local blue = math.floor(180 + pulse * 75)
	local green = math.floor(150 + pulse * 105)

    save_timer = save_timer + 1

    if save_timer > 300 then

        local x, y = display:pos()

		settings.pos.x = math.floor(x)
		settings.pos.y = math.floor(y)

        config.save(settings)

        save_timer = 0
    end
end)

--------------------------------------------------------------------------------
-- Save On Unload
--------------------------------------------------------------------------------

windower.register_event('unload', function()

    local x, y = display:pos()

		settings.pos.x = math.floor(x)
		settings.pos.y = math.floor(y)

    settings.visible = visible

    config.save(settings)
end)

