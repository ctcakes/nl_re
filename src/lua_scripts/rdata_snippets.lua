-- ==== rdata_175EC0.lua ====
local read, write = db._read, db._write db._read, db._write = nil, nil function db.save(name, value) return write(name, json.encode(value)) end function db.load(name, default) local text = read(name) if not text then return default end local value = json.decode(text) if value == nil then return default end return value end

-- ==== rdata_176C10.lua ====

local sqrt, floor, atan2, sin, cos, pi = math.sqrt, math.floor, math.atan2, math.sin, math.cos, math.pi
local type, setmetatable, rawget, tostring, tonumber, format = type, setmetatable, rawget, tostring, tonumber, string.format

local vector_mt = {}
vector_mt.__index = vector_mt
local function vector(x, y, z) return setmetatable({ x = x or 0, y = y or 0, z = z or 0 }, vector_mt) end
local function as_vector(v) return type(v) == 'number' and vector(v, v, v) or v end
vector_mt.__add = function(a, b) a, b = as_vector(a), as_vector(b) return vector(a.x + b.x, a.y + b.y, a.z + b.z) end
vector_mt.__sub = function(a, b) a, b = as_vector(a), as_vector(b) return vector(a.x - b.x, a.y - b.y, a.z - b.z) end
vector_mt.__mul = function(a, b) a, b = as_vector(a), as_vector(b) return vector(a.x * b.x, a.y * b.y, a.z * b.z) end
vector_mt.__div = function(a, b) a, b = as_vector(a), as_vector(b) return vector(a.x / b.x, a.y / b.y, a.z / b.z) end
vector_mt.__unm = function(a) return vector(-a.x, -a.y, -a.z) end
vector_mt.__eq = function(a, b) return a.x == b.x and a.y == b.y and a.z == b.z end
vector_mt.__tostring = function(a) return format('vector(%.3f, %.3f, %.3f)', a.x, a.y, a.z) end
function vector_mt:length() return sqrt(self.x * self.x + self.y * self.y + self.z * self.z) end
function vector_mt:length_sqr() return self.x * self.x + self.y * self.y + self.z * self.z end
function vector_mt:length2d() return sqrt(self.x * self.x + self.y * self.y) end
function vector_mt:dist(o) return (self - o):length() end
function vector_mt:dist2d(o) return (self - o):length2d() end
function vector_mt:dot(o) return self.x * o.x + self.y * o.y + self.z * o.z end
function vector_mt:cross(o) return vector(self.y * o.z - self.z * o.y, self.z * o.x - self.x * o.z, self.x * o.y - self.y * o.x) end
function vector_mt:normalized() local l = self:length() if l == 0 then return vector() end return vector(self.x / l, self.y / l, self.z / l) end
function vector_mt:clone() return vector(self.x, self.y, self.z) end
function vector_mt:unpack() return self.x, self.y, self.z end
function vector_mt:is_zero() return self.x == 0 and self.y == 0 and self.z == 0 end
function vector_mt:lerp(o, t) return vector(self.x + (o.x - self.x) * t, self.y + (o.y - self.y) * t, self.z + (o.z - self.z) * t) end
function vector_mt:forward()
    local p, y = self.x * pi / 180, self.y * pi / 180
    return vector(cos(p) * cos(y), cos(p) * sin(y), -sin(p))
end
function vector_mt:angle_vectors()
    local p, y, r = self.x * pi / 180, self.y * pi / 180, self.z * pi / 180
    local sp, cp, sy, cy, sr, cr = sin(p), cos(p), sin(y), cos(y), sin(r), cos(r)
    local forward = vector(cp * cy, cp * sy, -sp)
    local right = vector(-sr * sp * cy + cr * sy, -sr * sp * sy - cr * cy, -sr * cp)
    local up = vector(cr * sp * cy + sr * sy, cr * sp * sy - sr * cy, cr * cp)
    return forward, right, up
end
function vector_mt:angles()
    local yaw = atan2(self.y, self.x) * 180 / pi
    local pitch = atan2(-self.z, sqrt(self.x * self.x + self.y * self.y)) * 180 / pi
    return vector(pitch, yaw, 0)
end
_G.vector = vector

local color_mt = {}
color_mt.__index = color_mt
local function color(r, g, b, a)
    if type(r) == 'string' then
        local hex = r:gsub('#', '')
        local function byte(i) return tonumber(hex:sub(i, i + 1), 16) or 255 end
        return setmetatable({ r = byte(1), g = byte(3), b = byte(5), a = #hex >= 8 and byte(7) or 255 }, color_mt)
    end
    return setmetatable({ r = r or 255, g = g or r or 255, b = b or r or 255, a = a or 255 }, color_mt)
end
color_mt.__eq = function(a, b) return a.r == b.r and a.g == b.g and a.b == b.b and a.a == b.a end
color_mt.__tostring = function(c) return format('color(%d, %d, %d, %d)', c.r, c.g, c.b, c.a) end
function color_mt:alpha(a) return color(self.r, self.g, self.b, a) end
function color_mt:lerp(o, t) return color(self.r + (o.r - self.r) * t, self.g + (o.g - self.g) * t, self.b + (o.b - self.b) * t, self.a + (o.a - self.a) * t) end
function color_mt:unpack() return self.r, self.g, self.b, self.a end
function color_mt:hex() return format('%02x%02x%02x%02x', floor(self.r), floor(self.g), floor(self.b), floor(self.a)) end
_G.color = color
function color_mt:hsv()
    local r, g, b = self.r / 255, self.g / 255, self.b / 255
    local high, low = math.max(r, g, b), math.min(r, g, b)
    local d = high - low
    local h = 0
    if d > 0 then
        if high == r then h = ((g - b) / d) % 6
        elseif high == g then h = (b - r) / d + 2
        else h = (r - g) / d + 4 end
        h = h / 6
        if h < 0 then h = h + 1 end
    end
    return h, high > 0 and d / high or 0, high
end
function color_mt:darken(f) f = 1 - math.max(0, math.min(1, f or 0.5)) return color(self.r * f, self.g * f, self.b * f, self.a) end
function color_mt:lighten(f) f = math.max(0, math.min(1, f or 0.5)) return color(self.r + (255 - self.r) * f, self.g + (255 - self.g) * f, self.b + (255 - self.b) * f, self.a) end
function color_mt:gray() local l = self.r * 0.299 + self.g * 0.587 + self.b * 0.114 return color(l, l, l, self.a) end
_G.color_hsv = function(h, s, v, a)
    h = (h % 1) * 6
    local i = math.floor(h)
    local f = h - i
    local p, q, t = v * (1 - s), v * (1 - s * f), v * (1 - s * (1 - f))
    local r, g, b
    if i == 0 then r, g, b = v, t, p
    elseif i == 1 then r, g, b = q, v, p
    elseif i == 2 then r, g, b = p, v, t
    elseif i == 3 then r, g, b = p, q, v
    elseif i == 4 then r, g, b = t, p, v
    else r, g, b = v, p, q end
    return color(r * 255, g * 255, b * 255, a or 255)
end
_G.color_percent = function(p, a)
    p = math.max(0, math.min(1, p or 0))
    return color(255 * math.min(1, (1 - p) * 2), 255 * math.min(1, p * 2), 0, a or 255)
end

function math.clamp(v, lo, hi) if v < lo then return lo elseif v > hi then return hi end return v end
function math.lerp(a, b, t) return a + (b - a) * t end
function math.round(v) return floor(v + 0.5) end
function math.remap(v, a, b, c, d) return c + (v - a) * (d - c) / (b - a) end
function math.normalize_angle(a) a = a % 360 if a > 180 then a = a - 360 end return a end
function math.calc_angle(from, to) return (to - from):angles() end

local json = {}
json.null = setmetatable({}, { __tostring = function() return 'null' end })
local escapes = { ['"'] = '\\"', ['\\'] = '\\\\', ['\b'] = '\\b', ['\f'] = '\\f', ['\n'] = '\\n', ['\r'] = '\\r', ['\t'] = '\\t' }
local function encode(value, depth)
    depth = depth or 0
    if depth > 200 then error('json.encode: too deep', 0) end
    local kind = type(value)
    if value == nil or value == json.null then return 'null' end
    if kind == 'boolean' then return tostring(value) end
    if kind == 'number' then
        if value ~= value or value == math.huge or value == -math.huge then return 'null' end
        return value == floor(value) and format('%d', value) or format('%.14g', value)
    end
    if kind == 'string' then
        return '"' .. value:gsub('[%c"\\]', function(c) return escapes[c] or format('\\u%04x', c:byte()) end) .. '"'
    end
    if kind == 'table' then
        local count = #value
        local is_array = count > 0 or next(value) == nil
        if is_array then
            for k in pairs(value) do if type(k) ~= 'number' or k > count or k < 1 or k % 1 ~= 0 then is_array = false break end end
        end
        local parts = {}
        if is_array then
            for i = 1, count do parts[i] = encode(value[i], depth + 1) end
            return '[' .. table.concat(parts, ',') .. ']'
        end
        for k, v in pairs(value) do parts[#parts + 1] = encode(tostring(k)) .. ':' .. encode(v, depth + 1) end
        return '{' .. table.concat(parts, ',') .. '}'
    end
    error('json.encode: cannot encode a ' .. kind, 0)
end
json.encode = function(v) return encode(v) end

function json.decode(text)
    if type(text) ~= 'string' then return nil, 'json.decode: a string is needed' end
    local pos = 1
    local function fail(what) error({ json = 'json.decode: ' .. what .. ' at ' .. pos }) end
    local function skip() pos = text:find('[^ \t\r\n]', pos) or #text + 1 end
    local value
    local function str()
        local out, i = {}, pos + 1
        while true do
            local c = text:sub(i, i)
            if c == '' then fail('unterminated string') end
            if c == '"' then pos = i + 1 break end
            if c == '\\' then
                local e = text:sub(i + 1, i + 1)
                local map = { b = '\b', f = '\f', n = '\n', r = '\r', t = '\t', ['"'] = '"', ['\\'] = '\\', ['/'] = '/' }
                if map[e] then out[#out + 1] = map[e] i = i + 2
                elseif e == 'u' then
                    local code = tonumber(text:sub(i + 2, i + 5), 16) or fail('bad escape')
                    if code < 0x80 then out[#out + 1] = string.char(code)
                    elseif code < 0x800 then out[#out + 1] = string.char(0xC0 + floor(code / 64), 0x80 + code % 64)
                    else out[#out + 1] = string.char(0xE0 + floor(code / 4096), 0x80 + floor(code / 64) % 64, 0x80 + code % 64) end
                    i = i + 6
                else fail('bad escape') end
            else out[#out + 1] = c i = i + 1 end
        end
        return table.concat(out)
    end
    value = function(depth)
        if depth > 200 then fail('too deep') end
        skip()
        local c = text:sub(pos, pos)
        if c == '{' then
            local out = {}
            pos = pos + 1 skip()
            if text:sub(pos, pos) == '}' then pos = pos + 1 return out end
            while true do
                skip()
                if text:sub(pos, pos) ~= '"' then fail('key expected') end
                local key = str() skip()
                if text:sub(pos, pos) ~= ':' then fail("':' expected") end
                pos = pos + 1
                out[key] = value(depth + 1) skip()
                local d = text:sub(pos, pos) pos = pos + 1
                if d == '}' then return out end
                if d ~= ',' then fail("',' or '}' expected") end
            end
        elseif c == '[' then
            local out = {}
            pos = pos + 1 skip()
            if text:sub(pos, pos) == ']' then pos = pos + 1 return out end
            while true do
                out[#out + 1] = value(depth + 1) skip()
                local d = text:sub(pos, pos) pos = pos + 1
                if d == ']' then return out end
                if d ~= ',' then fail("',' or ']' expected") end
            end
        elseif c == '"' then return str()
        elseif text:sub(pos, pos + 3) == 'true' then pos = pos + 4 return true
        elseif text:sub(pos, pos + 4) == 'false' then pos = pos + 5 return false
        elseif text:sub(pos, pos + 3) == 'null' then pos = pos + 4 return json.null
        else
            local number = text:match('^-?%d+%.?%d*[eE]?[-+]?%d*', pos)
            if not number or number == '' then fail('unexpected character') end
            pos = pos + #number
            return tonumber(number)
        end
    end
    local ok, result = pcall(value, 0)
    if not ok then
        if type(result) == 'table' and result.json then return nil, result.json end
        error(result, 0)
    end
    skip()
    if pos <= #text then return nil, 'json.decode: trailing characters at ' .. pos end
    return result
end
_G.json = json


-- ==== rdata_17C220.lua ====

local raw = hooks.add
local keep = {}
hooks.add = function(target, a, b)
    if type(a) ~= 'string' then return raw(target, a) end
    local callback = ffi.cast(a, b)
    local hook = raw(target, callback)
    keep[hook] = callback
    return hook, ffi.cast(a, hook:original())
end


