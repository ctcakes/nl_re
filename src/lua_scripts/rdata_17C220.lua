
local raw = hooks.add
local keep = {}
hooks.add = function(target, a, b)
    if type(a) ~= 'string' then return raw(target, a) end
    local callback = ffi.cast(a, b)
    local hook = raw(target, callback)
    keep[hook] = callback
    return hook, ffi.cast(a, hook:original())
end
