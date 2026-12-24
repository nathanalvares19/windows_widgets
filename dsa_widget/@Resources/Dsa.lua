-- Dsa.lua: draws this month's DSA problems-solved calendar from solved.txt (lines like 2026-12-01=3).

local W, P, TOP = 344, 14, 64     -- card width (matches the United ticket), padding, grid top
local C, PITCH = 40, 46           -- cell size, cell + gutter

-- warm paper and faded red: cousins of the United ticket's colours, not copies
local CANVAS, BORDER = '243,241,236', '214,211,204'
local EMPTY, EDGE = '233,230,223', '34,32,29,18'
local SOLVED, SOLVED_INK, SOLVED_DATE = '224,177,166', '66,27,20', '112,54,43'
local FG, MUTED, FAINT = '34,32,29', '98,95,89', '132,128,120'

local function set(meter, option, value) SKIN:Bang('!SetOption', meter, option, value) end
local function show(meter, on) SKIN:Bang(on and '!ShowMeter' or '!HideMeter', meter) end
local function key(y, m, d) return os.date('%Y-%m-%d', os.time({ year = y, month = m, day = d, hour = 12 })) end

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

-- GitHub-style tooltip: "2 problems solved on December 1st."
local function ordinal(d)
    local s = (d % 100 >= 11 and d % 100 <= 13) and 'th' or ({ 'st', 'nd', 'rd' })[d % 10] or 'th'
    return d .. s
end

local function tip(n, d)
    local what = n == 0 and 'No problems' or n == 1 and '1 problem' or n .. ' problems'
    return string.format('%s solved on %s %s.', what, os.date('%B'), ordinal(d))
end

local function days(n) return n == 1 and '1 day' or n .. ' days' end

local function cell(x, y, fill, stroke, width)
    return string.format('Rectangle %d,%d,%d,%d,5 | Fill Color %s | StrokeWidth %s | Stroke Color %s', x, y, C, C, fill, width, stroke)
end

function Update()
    local t = os.date('*t')
    local counts = readCounts()
    local first = os.date('*t', os.time({ year = t.year, month = t.month, day = 1, hour = 12 }))
    local offset = (first.wday + 5) % 7                                     -- Monday = 0
    local last = os.date('*t', os.time({ year = t.year, month = t.month + 1, day = 0, hour = 12 })).day
    local rows = math.ceil((offset + last) / 7)
    local bottom = TOP + rows * PITCH - (PITCH - C)

    local total, run, best = 0, 0, 0
    for d = 1, 31 do
        local count, num, shape = 'D' .. d, 'N' .. d, 'Shape' .. (d + 1)
        if d > last then
            set('Board', shape, 'Rectangle 0,0,0,0 | StrokeWidth 0')
            show(count, false)
            show(num, false)
        else
            local i = offset + d - 1
            local x, y = P + (i % 7) * PITCH, TOP + math.floor(i / 7) * PITCH
            local n = counts[key(t.year, t.month, d)] or 0
            local future, today = d > t.day, d == t.day
            if not future then
                total = total + n
                run = n > 0 and run + 1 or 0
                best = math.max(best, run)
            end

            if future then
                set('Board', shape, cell(x, y, EMPTY .. ',120', EDGE, 1))
            elseif n > 0 then
                set('Board', shape, cell(x, y, SOLVED, today and FG or SOLVED, today and 2 or 0))
            else
                set('Board', shape, cell(x, y, EMPTY, today and FG or EDGE, today and 2 or 1))
            end

            set(num, 'Text', d)
            set(num, 'X', x + 5)
            set(num, 'Y', y + 3)
            set(num, 'FontColor', n > 0 and not future and SOLVED_DATE or future and FAINT or MUTED)
            show(num, true)

            show(count, not future)
            set(count, 'Text', n)
            set(count, 'X', x + C / 2)
            set(count, 'Y', y + C / 2 + 4)
            set(count, 'FontColor', n > 0 and SOLVED_INK or MUTED)
            set(count, 'ToolTipText', tip(n, d))
        end
    end

    -- current streak counts back across months; today still at 0 doesn't break it yet
    local streak, back = 0, (counts[key(t.year, t.month, t.day)] or 0) > 0 and 0 or 1
    while (counts[key(t.year, t.month, t.day - back - streak)] or 0) > 0 do streak = streak + 1 end

    set('Board', 'Shape', string.format('Rectangle 0.5,0.5,%d,%d,6 | Fill Color %s | StrokeWidth 1 | Stroke Color %s', W - 1, bottom + 38, CANVAS, BORDER))
    set('Month', 'Text', os.date('%B %Y'))
    set('Total', 'Text', total .. ' solved')
    set('Streak', 'Text', days(streak) .. ' streak')
    set('Streak', 'Y', bottom + 20)
    set('Best', 'Text', 'month best ' .. days(best))
    set('Best', 'Y', bottom + 20)

    SKIN:Bang('!UpdateMeter', '*')
    SKIN:Bang('!Redraw')
end
