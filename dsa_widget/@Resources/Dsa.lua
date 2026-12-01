-- Dsa.lua: draws this month's DSA problems-solved grid from solved.txt (lines like 2026-12-01=3).

local P, LEFT, TOP = 14, 42, 48   -- padding, grid left (after weekday labels), grid top
local C, PITCH = 24, 28           -- cell size, cell + gutter

local CANVAS, BORDER = '13,17,23', '48,54,61'
local EMPTY, GREEN = '22,27,34', '57,211,83'
local FG, MUTED = '230,237,243', '125,133,144'

local function set(meter, option, value) SKIN:Bang('!SetOption', meter, option, value) end
local function show(meter, on) SKIN:Bang(on and '!ShowMeter' or '!HideMeter', meter) end

-- { ['2026-12-01'] = 3, ... }; missing file = no data yet
local function readCounts()
    local counts = {}
    local f = io.open(SKIN:GetVariable('CURRENTPATH') .. 'solved.txt', 'r')
    if not f then return counts end
    for line in f:lines() do
        local day, n = line:match('^%s*(%d%d%d%d%-%d%d%-%d%d)%s*=%s*(%d+)')
        if day then counts[day] = tonumber(n) end
    end
    f:close()
    return counts
end

local function cell(x, y, fill, stroke, width)
    return string.format('Rectangle %d,%d,%d,%d,3 | Fill Color %s | StrokeWidth %s | Stroke Color %s', x, y, C, C, fill, width, stroke)
end

function Update()
    local t = os.date('*t')
    local counts = readCounts()
    local first = os.date('*t', os.time({ year = t.year, month = t.month, day = 1, hour = 12 }))
    local offset = (first.wday + 5) % 7                                     -- Monday = 0
    local days = os.date('*t', os.time({ year = t.year, month = t.month + 1, day = 0, hour = 12 })).day
    local cols = math.ceil((offset + days) / 7)
    local W = LEFT + cols * PITCH - 4 + P

    local total = 0
    for d = 1, 31 do
        local meter, shape = 'D' .. d, 'Shape' .. (d + 1)
        if d > days then
            set('Board', shape, 'Rectangle 0,0,0,0 | StrokeWidth 0')
            show(meter, false)
        else
            local i = offset + d - 1
            local x, y = LEFT + math.floor(i / 7) * PITCH, TOP + (i % 7) * PITCH
            local n = counts[string.format('%04d-%02d-%02d', t.year, t.month, d)] or 0
            local future = d > t.day
            total = total + n

            if future then
                set('Board', shape, cell(x, y, EMPTY .. ',110', BORDER .. ',90', 1))
            elseif n > 0 then
                set('Board', shape, cell(x, y, GREEN, d == t.day and FG or GREEN, d == t.day and 1.5 or 0))
            else
                set('Board', shape, cell(x, y, EMPTY, d == t.day and FG or BORDER, d == t.day and 1.5 or 1))
            end

            show(meter, not future)
            set(meter, 'Text', n)
            set(meter, 'X', x + C / 2)
            set(meter, 'Y', y + C / 2)
            set(meter, 'FontColor', n > 0 and CANVAS or MUTED)
        end
    end

    set('Board', 'Shape', string.format('Rectangle 0.5,0.5,%d,%d,8 | Fill Color %s | StrokeWidth 1 | Stroke Color %s', W - 1, TOP + 7 * PITCH - 4 + P, CANVAS, BORDER))
    set('Month', 'Text', os.date('%B'))
    set('Total', 'Text', total .. ' solved')
    set('Total', 'X', W - P)

    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end
