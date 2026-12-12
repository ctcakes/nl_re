-- Multi color picker 1.2.0. Native rows, categories and per-color settings.
do
    local native_bind = assert(ui._multi_picker_bind, "multi_picker binding backend missing")
    local native_poll = assert(ui._multi_picker_poll, "multi_picker polling backend missing")
    local native_slider = assert(ui._multi_picker_slider, "multi_picker slider backend missing")
    local native_categories = ui._multi_picker_categories
    ui._multi_picker_bind, ui._multi_picker_poll = nil, nil
    ui._multi_picker_slider = nil
    ui._multi_picker_categories = nil
    local bindings = {} -- Keep native binding userdata alive until this script closes.
    local LIMIT = 8
    local wrapped = setmetatable({}, {__mode="k"})
    local palettes = setmetatable({}, {__mode="k"})
    local floor, min, max = math.floor, math.min, math.max
    local methods = {}
    local category_methods = {}

    local function name_ok(name)
        return type(name)=="string" and #name>0 and #name<=128 and not name:find("%z")
    end
    local function copy_color(value)
        assert(type(value)=="table", "a color(r,g,b,a) is required")
        local out={}
        for _,key in ipairs({"r","g","b","a"}) do
            local n=value[key]
            if key=="a" and n==nil then n=255 end
            assert(type(n)=="number" and n==n and n~=math.huge and n~=-math.huge,"invalid color channel "..key)
            out[key]=floor(min(255,max(0,n)))
        end
        return color(out.r,out.g,out.b,out.a)
    end
    local function slot(self,key)
        local index=type(key)=="string" and self.by_name[key] or key
        assert(type(index)=="number" and index==floor(index) and self.entries[index],"unknown multi_picker color: "..tostring(key))
        return self.entries[index],index
    end
    local function snapshot(self)
        local result={}
        for _,entry in ipairs(self.entries) do
            local target=result
            if entry.category then result[entry.category]=result[entry.category] or {};target=result[entry.category] end
            target[entry.name]=copy_color(entry.control:get())
        end
        return result
    end
    function methods:get(key)
        if key==nil then return snapshot(self) end
        if self.by_category[key] then return self:category(key):get() end
        return copy_color(slot(self,key).control:get())
    end
    local function color_updates(self,key,value)
        local pending={}
        local function push(k,c)
            if self.by_category[k] then
                assert(type(c)=='table','category colors must be a table')
                local cat=self.by_category[k]
                for name,v in pairs(c) do
                    local index=cat.lookup[name];assert(index,'unknown category color: '..tostring(name))
                    pending[#pending+1]={self.entries[index],copy_color(v)}
                end
            else pending[#pending+1]={slot(self,k),copy_color(c)} end
        end
        if type(key)=='table' and value==nil then for k,c in pairs(key) do push(k,c) end else push(key,value) end
        return pending
    end
    function methods:set(key,value)
        local pending=color_updates(self,key,value)
        for _,p in ipairs(pending) do p[1].control:set(p[2]) end
        return self
    end
    function methods:reset(key)
        if key~=nil then local entry=slot(self,key);entry.control:set(copy_color(entry.default))
        else for _,entry in ipairs(self.entries) do entry.control:set(copy_color(entry.default)) end end
        return self
    end
    function methods:get_names()
        local names={};for i,entry in ipairs(self.entries) do names[i]=entry.name end;return names
    end
    function methods:count() return #self.entries end
    function methods:category_names()
        local out={};for i,c in ipairs(self.categories) do out[i]=c.name end;return out
    end
    local function category(self,key)
        local c=type(key)=='number' and self.categories[key] or self.by_category[key]
        assert(c,'unknown color category: '..tostring(key));return c
    end
    function methods:category(key)
        local c=category(self,key)
        if not c.proxy then c.proxy=setmetatable({picker=self,definition=c},{__index=category_methods}) end
        return c.proxy
    end
    function methods:get_category()
        if not self.category_control then return nil end
        local index=self.category_control:get()+1
        return category(self,index).name,index
    end
    function methods:set_category(key)
        local c=category(self,key);self.category_control:set(c.index-1);return self
    end
    local function category_slot(self,key)
        local i=type(key)=='number' and self.definition.first+key-1 or self.definition.lookup[key]
        assert(type(i)=='number' and i==floor(i) and i>=self.definition.first and i<self.definition.first+self.definition.count,'unknown category color')
        return i
    end
    function category_methods:get(key)
        if key==nil then
            local out={};for _,name in ipairs(self.definition.names) do out[name]=self:get(name) end;return out
        end
        return self.picker:get(category_slot(self,key))
    end
    function category_methods:set(key,value)
        if type(key)=='table' and value==nil then self.picker:set(self.definition.name,key)
        else self.picker:set(category_slot(self,key),value) end
        return self
    end
    function category_methods:count() return self.definition.count end
    function category_methods:get_names()
        local out={};for i,n in ipairs(self.definition.names) do out[i]=n end;return out
    end
    function category_methods:reset(key)
        if key~=nil then self.picker:reset(category_slot(self,key))
        else for i=self.definition.first,self.definition.first+self.definition.count-1 do self.picker:reset(i) end end
        return self
    end
    function category_methods:slider(key,...) return self.picker:slider(category_slot(self,key),...) end
    function methods:slider(key,label,minimum,maximum,default,format)
        local entry,index=slot(self,key)
        assert(name_ok(label),"invalid multi_picker slider name")
        assert(not self.extras[index],"one extra slider per color is supported")
        for _,n in ipairs({minimum,maximum,default}) do
            assert(type(n)=="number" and n==floor(n) and n>=-16777216 and n<=16777216,
                "slider values must be integers within +/-16777216")
        end
        assert(type(minimum)=="number" and type(maximum)=="number" and type(default)=="number",
            "slider minimum, maximum and default are required")
        assert(maximum>minimum,"slider max must be above min")
        format=format or "%d"
        -- This string is passed to native printf formatting; allow one integer
        -- conversion and literal %% only, never arbitrary format specifiers.
        assert(type(format)=="string" and #format<=128 and not format:find("%z"),"invalid slider format")
        local stripped=format:gsub("%%%%", ""):gsub("%%d", "",1)
        assert(not stripped:find("%%") and format:gsub("%%%%", ""):find("%%d"),
            "slider format needs one %d conversion and optional literal %%")
        local control=self.container:slider_int(self.id..":extra:"..#entry.key..":"..entry.key..":"..label,
            minimum,maximum,min(maximum,max(minimum,default)),format)
        control:visible(false)
        local ok,why=native_slider(self.binding,index,control,label)
        assert(ok,why)
        self.extras[index]=control
        return control
    end
    function methods:callback(fn)
        assert(fn==nil or type(fn)=="function","callback must be a function or nil")
        self.changed=fn;return self
    end
    local function invoke(fn,...)
        local ok,why=pcall(fn,...)
        if not ok then print('multi_picker callback: '..tostring(why)) end
    end
    function methods:add_callback(fn,invoke_now)
        assert(type(fn)=='function','callback must be a function')
        assert(invoke_now==nil or type(invoke_now)=='boolean','invoke_now must be boolean')
        local exists=false;for _,f in ipairs(self.listeners) do if f==fn then exists=true end end
        if not exists then
            assert(#self.listeners<64,'64 additional callbacks maximum')
            self.listeners[#self.listeners+1]=fn
        end
        if invoke_now then
            if self.canonical_callbacks then invoke(fn,self) else
                for _,e in ipairs(self.entries) do invoke(fn,self,e.name,copy_color(e.control:get()),e.category) end
            end
        end
        return self
    end
    function methods:remove_callback(fn)
        assert(type(fn)=='function','callback must be a function')
        for i,f in ipairs(self.listeners) do if f==fn then table.remove(self.listeners,i);return true end end
        return false
    end
    function methods:visible(value)
        if value==nil then return self.widget:visible() end
        self.widget:visible(value);return self
    end
    function methods:inactive(value,reason) self.widget:inactive(value,reason);return self end
    function methods:tooltip(value)
        if value==nil then return self.widget:tooltip() end
        self.widget:tooltip(value);return self
    end
    function methods:depends(other,value)
        self.widget:depends(palettes[other] and other.widget or other,value);return self
    end
    function methods:position() return self.widget:position() end
    function methods:set_position(x,y) self.widget:set_position(x,y);return self end
    function methods:name() return self.label end
    function methods:reference() return self.widget end
    function methods:group(...) return self.widget:group(...) end
    methods.gear=methods.group
    function methods:export()
        return json.encode({version=1,colors=snapshot(self)})
    end
    function methods:import(text)
        local data=type(text)=="string" and json.decode(text) or text
        assert(type(data)=="table" and data.version==1 and type(data.colors)=="table","invalid multi_picker export")
        local pending=color_updates(self,data.colors)
        for _,p in ipairs(pending) do p[1].control:set(p[2]) end
        return self
    end

    local function create(container,label,colors,options,categories)
        assert(name_ok(label),"multi_picker needs a nonempty name (up to 128 bytes)")
        assert(type(colors)=="table","multi_picker needs named colors")
        options=options or {};assert(type(options)=="table","multi_picker options must be a table")
        assert(options.alpha==nil or type(options.alpha)=="boolean","alpha must be boolean")
        local specs={}
        if #colors>0 then
            for i=1,#colors do
                local entry=colors[i];assert(type(entry)=="table","invalid multi_picker color entry")
                specs[i]={name=entry.name or entry[1],color=entry.color or entry[2],alpha=entry.alpha,key=categories and entry._key,category=categories and entry._category}
            end
            for key in pairs(colors) do assert(type(key)=="number" and key>=1 and key<=#colors and key==floor(key),"use an array or a name/color map") end
        else
            local names={}
            for name in pairs(colors) do assert(name_ok(name),"invalid multi_picker color name");names[#names+1]=name end
            table.sort(names)
            for i,name in ipairs(names) do specs[i]={name=name,color=colors[name]} end
        end
        assert(#specs>=1 and #specs<=LIMIT,"multi_picker accepts 1 to "..LIMIT.." colors")
        local seen={}
        -- Validate the entire definition before creating native menu elements.
        for _,entry in ipairs(specs) do
            assert(name_ok(entry.name),"invalid multi_picker color name")
            entry.key=entry.key or entry.name
            assert(not seen[entry.key],"duplicate multi_picker color: "..entry.name);seen[entry.key]=true
            entry.color=copy_color(entry.color)
            assert(entry.alpha==nil or type(entry.alpha)=="boolean","alpha must be boolean")
        end
        local self=setmetatable({label=label,entries={},by_name={},extras={},listeners={},container=container,
            categories=categories or {},by_category={}}, {__index=methods})
        for _,c in ipairs(self.categories) do self.by_category[c.name]=c end
        local id="##multi_picker:"..#label..":"..label
        self.id=id
        for i,entry in ipairs(specs) do
            local alpha=entry.alpha
            if alpha==nil then alpha=options.alpha~=false end
            local control=container:color(id..":"..#entry.key..":"..entry.key,entry.color,alpha)
            control:visible(false)
            self.entries[i]={name=entry.name,key=entry.key,category=entry.category,control=control,default=copy_color(entry.color)}
            self.by_name[entry.key]=i
        end
        self.widget=container:color(label,specs[1].color,true)
        local binding,err=native_bind(self.widget,self.entries,#self.entries)
        assert(binding~=nil,err)
        self.binding=binding
        bindings[#bindings+1]=binding
        if categories then
            self.category_control=container:slider_int(id..':selected_category',0,max(1,#categories-1),0,'%d')
            self.category_control:visible(false)
            local ok,why=native_categories(binding,categories,#categories,self.category_control);assert(ok,why)
        end
        self.widget:callback(function()
            local changed,why=native_poll(binding)
            assert(changed~=nil,why)
            if changed~=0 and (self.changed or #self.listeners>0) then
                local notifications={}
                for i,entry in ipairs(self.entries) do
                    if floor(changed/2^(i-1))%2==1 then notifications[#notifications+1]={entry.name,copy_color(entry.control:get()),entry.category} end
                end
                local listeners,seen={},{}
                if self.changed then listeners[1]=self.changed;seen[self.changed]=true end
                for _,fn in ipairs(self.listeners) do if not seen[fn] then listeners[#listeners+1]=fn;seen[fn]=true end end
                if self.canonical_callbacks then
                    for _,fn in ipairs(listeners) do invoke(fn,self) end
                else
                    for _,item in ipairs(notifications) do
                        for _,fn in ipairs(listeners) do invoke(fn,self,item[1],copy_color(item[2]),item[3]) end
                    end
                end
            end
        end)
        palettes[self]=true
        return self
    end
    local function create_set(container,label,categories,options)
        assert(type(native_categories)=='function','color_set requires the updated DLL')
        assert(type(categories)=='table' and #categories>=1 and #categories<=LIMIT,'color_set accepts 1 to 8 ordered categories')
        for key in pairs(categories) do assert(type(key)=='number' and key>=1 and key<=#categories and key==floor(key),'categories must be an array') end
        local flat,defs,seen={},{},{}
        for index,c in ipairs(categories) do
            assert(type(c)=='table' and name_ok(c.name) and not seen[c.name],'invalid or duplicate color category')
            seen[c.name]=true
            assert(type(c.colors)=='table' and #c.colors>=1,'category needs an ordered array of colors')
            for key in pairs(c.colors) do assert(type(key)=='number' and key>=1 and key<=#c.colors and key==floor(key),'category colors must be an array') end
            local d={name=c.name,index=index,first=#flat+1,count=#c.colors,lookup={},names={}}
            for n,e in ipairs(c.colors) do
                assert(type(e)=='table','invalid category color')
                local name=e.name or e[1];assert(name_ok(name) and not d.lookup[name],'invalid or duplicate category color')
                local key='category:'..#c.name..':'..c.name..':'..#name..':'..name
                flat[#flat+1]={name=name,color=e.color or e[2],alpha=e.alpha,_key=key,_category=c.name}
                d.lookup[name]=#flat;d.names[n]=name
            end
            defs[#defs+1]=d
        end
        return create(container,label,flat,options,defs)
    end
    local function wrap(container)
        if wrapped[container] then return container end
        wrapped[container]=true
        container.multi_picker=function(first,...)
            if first==container then return create(container,...) end
            return create(container,first,...)
        end
        container.color_set=function(first,...)
            if first==container then return create_set(container,...) end
            return create_set(container,first,...)
        end
        if type(container.group)=="function" then
            local group=container.group
            container.group=function(...) return wrap(group(...)) end
        end
        return container
    end
    local tab=ui.tab
    ui.tab=function(...) return wrap(tab(...)) end
    wrap(ui)
    ui._multi_picker_wrap=wrap
    ui.multi_picker_max_colors=LIMIT
    ui.multi_picker_version="1.2.0"
end

-- Gear API 0.1.0: owned native controls in the host's standard options popup.
if ui._gear_create then
do
    local native_new,native_create,native_attach,native_install=
        ui._gear_new_state,ui._gear_create,ui._gear_attach,ui._gear_install
    local multi_wrap=ui._multi_picker_wrap
    ui._gear_new_state,ui._gear_create,ui._gear_attach,ui._gear_install,ui._multi_picker_wrap=nil,nil,nil,nil,nil
    local state,groups
    local constructors={'checkbox','slider_int','slider_float','combo','multi_combo','color','button',
        'text','label','keybind','listbox','divider','image','custom','widget'}
    local function group(parent,...)
        assert(select('#',...)==0,'element:group() takes no arguments')
        if not state then
            local why;state,why=native_new();assert(state,why);groups={}
        end
        local container,index=native_create(state,parent)
        assert(type(index)=='number',index)
        if groups[index] then return groups[index] end
        assert(type(container)=='table','native gear group unavailable')
        -- Attach each persistent native control, including multi-picker backing
        -- colors. Their native visibility and dependencies remain intact.
        for _,name in ipairs(constructors) do
            local create=container[name]
            if type(create)=='function' then
                container[name]=function(...)
                    local control=create(...)
                    local ok,why=native_attach(state,index,control);assert(ok,why)
                    return control
                end
            end
        end
        if multi_wrap then multi_wrap(container) end
        groups[index]=container
        return container
    end
    assert(native_install(group))
    ui.gear=function(parent,...) return group(parent,...) end
    ui.gear_version='0.1.0'
end
end

-- Verified menu entry points adapted to this host. Legacy constructors stay valid.
if ui._menu_control then
do
    local native,new_state,register_group,mt=ui._menu_control,ui._menu_new_state,ui._menu_group,ui._menu_methods
    local native_proxy,native_items=ui._menu_proxy,ui._menu_items
    local native_default=ui._menu_palette_default
    ui._menu_control,ui._menu_new_state,ui._menu_group,ui._menu_methods=nil,nil,nil,nil
    ui._menu_proxy,ui._menu_items=nil,nil
    ui._menu_palette_default=nil
    assert(type(mt)=='table','native menu method table missing')
    local state
    local native_references=setmetatable({},{__mode='k'})
    local variable_proxies=setmetatable({},{__mode='k'})
    local function unwrap(value) return native_references[value] or value end
    local function owned_state()
        if not state then local why;state,why=new_state();assert(state,why) end
        return state
    end
    local function op(control,code,...)
        local value,why=native(owned_state(),unwrap(control),code,...)
        assert(value~=nil,why);return value
    end
    local function text(s,label)
        assert(type(s)=='string',label..' must be a string')
        assert(#s<=128 and not s:find('%z'),label..' exceeds the host string limit')
        return s
    end
    local function boolean(v,label) assert(type(v)=='boolean',label..' must be boolean');return v end
    local function number(v,label)
        assert(type(v)=='number' and v==v and math.abs(v)<=16777216,label..' must be a finite number within host bounds')
        return v
    end
    local function copy(v)
        if type(v)~='table' then return v end
        if v.r~=nil and v.g~=nil and v.b~=nil and v.a~=nil then return color(v.r,v.g,v.b,v.a) end
        local result={};for k,x in pairs(v) do result[k]=copy(x) end;return result
    end
    local info=setmetatable({},{__mode='k'})
    local old={};for k,v in pairs(mt) do old[k]=v end
    local function record(c,definition)
        local s=info[c]
        if not s then s={listeners={},label=definition and definition.name};info[c]=s end
        if definition then
            for k,v in pairs(definition) do s[k]=k=="parent" and v or copy(v) end
        end
        return s
    end
    local function invoke(fn,c)
        local ok,why=pcall(fn,variable_proxies[c] or c);if not ok then print('menu callback: '..tostring(why)) end
    end
    local function dispatcher(c)
        local s=record(c);local snapshot,seen={},{}
        if s.primary then snapshot[1]=s.primary;seen[s.primary]=true end
        for _,fn in ipairs(s.listeners) do if not seen[fn] then snapshot[#snapshot+1]=fn;seen[fn]=true end end
        for _,fn in ipairs(snapshot) do invoke(fn,c) end
    end
    local function install_dispatch(c,s)
        if not s.dispatch then
            s.dispatch=function() dispatcher(c) end
            assert(type(old.callback)=='function','native callbacks unavailable')
            old.callback(c,s.dispatch)
        end
    end
    function mt:callback(fn)
        assert(fn==nil or type(fn)=='function','callback must be a function or nil')
        local s=record(self);s.primary=fn;install_dispatch(self,s);return self
    end
    function mt:add_callback(fn,immediate)
        assert(type(fn)=='function','callback must be a function')
        assert(immediate==nil or type(immediate)=='boolean','immediate must be boolean')
        local s=record(self);local exists=false
        for _,f in ipairs(s.listeners) do if f==fn then exists=true end end
        if not exists then assert(#s.listeners<64,'64 additional callbacks maximum');s.listeners[#s.listeners+1]=fn end
        install_dispatch(self,s);if immediate then invoke(fn,self) end;return self
    end
    function mt:remove_callback(fn)
        assert(type(fn)=='function','callback must be a function')
        local s=record(self)
        if s.primary==fn then s.primary=nil end
        for i=#s.listeners,1,-1 do if s.listeners[i]==fn then table.remove(s.listeners,i) end end
        return self
    end
    function mt:get_value(...) return old.get(self,...) end
    function mt:set_value(...) old.set(self,...);return self end
    function mt:get_default() return copy(record(self).default) end
    function mt:set_default(value) record(self).default=copy(value);return self end
    function mt:get_name() return op(self,4) end
    function mt:set_name(name) op(self,9,text(name,'name'));return self end
    function mt:get_icon() return op(self,11) end
    function mt:set_icon(icon) text(icon,'icon');assert(#icon<=64,'icon exceeds 64 bytes');op(self,10,icon);return self end
    function mt:get_visible() return op(self,5) end
    function mt:set_visible(value) old.visible(self,boolean(value,'visible'));return self end
    function mt:get_disabled() return op(self,6) end
    function mt:set_disabled(value) old.inactive(self,boolean(value,'disabled'));return self end
    function mt:set_tooltip(value) old.tooltip(self,text(value,'tooltip'));return self end
    function mt:get_tooltip() return old.tooltip(self) end
    function mt:get_min() return op(self,2) end
    function mt:get_max() return op(self,3) end
    function mt:set_min(value) op(self,7,number(value,'minimum'));return self end
    function mt:set_max(value) op(self,8,number(value,'maximum'));return self end
    function mt:get_id() return op(self,1) end
    local types={[0]='toggle','slider','slider','combo','multicombo','color_picker','button','textbox','label','hotkey','list','divider','image','custom','widget'}
    function mt:get_type() return types[op(self,0)] or 'unknown' end
    function mt:get_parent() return record(self).parent end
    function mt:get_items() return copy(record(self).items or {}) end
    if type(old.depends)=='function' then
        function mt:depends(other,...) return old.depends(self,unwrap(other),...) end
    end
    local function variable(control)
        if variable_proxies[control] then return variable_proxies[control] end
        local methods={}
        local proxy,why=native_proxy({
            __index=function(_,key)
                if key=='visible' then return mt.get_visible(control) end
                if key=='disabled' then return mt.get_disabled(control) end
                if key=='name' then return mt.get_name(control) end
                if key=='icon' then return mt.get_icon(control) end
                if key=='id' then return mt.get_id(control) end
                if key=='reference' then return function() return control end end
                local fn=mt[key];if type(fn)~='function' then return nil end
                if not methods[key] then methods[key]=function(_,...)
                    local args={n=select('#',...),...}
                    for i=1,args.n do args[i]=unwrap(args[i]) end
                    local function result(...)
                        local values={n=select('#',...),...}
                        for i=1,values.n do if values[i]==control then values[i]=variable_proxies[control] end end
                        return unpack(values,1,values.n)
                    end
                    return result(fn(control,unpack(args,1,args.n)))
                end end
                return methods[key]
            end,
            __newindex=function(_,key,value)
                if key=='visible' then mt.set_visible(control,value)
                elseif key=='disabled' then mt.set_disabled(control,value)
                elseif key=='name' then mt.set_name(control,value)
                elseif key=='icon' then mt.set_icon(control,value)
                else error('unknown or read-only menu property: '..tostring(key),2) end
            end,
            __metatable='menu.variable'
        });assert(proxy,why)
        native_references[proxy]=control;variable_proxies[control]=proxy;return proxy
    end

    local wraps=setmetatable({},{__mode='k'})
    local function strict_items(items,limit)
        assert(type(items)=='table','items must be a table')
        local result={};for _,value in pairs(items) do
            assert(type(value)=='string','items must contain strings');result[#result+1]=value
        end
        assert(#result>0,'at least one item required')
        if limit then assert(#result<=limit,'at most '..limit..' items') end
        return result
    end
    function mt:set_items(items)
        local kind=op(self,0);assert(kind==3 or kind==4 or kind==10,'control has no items')
        local values=strict_items(items,kind==4 and 32 or nil)
        local ok,why=native_items(self,values);assert(ok,why)
        record(self).items=copy(values);return self
    end
    local function canonical_palette(p)
        p.canonical_callbacks=true
        local views={}
        local function index(key,names,count)
            if type(key)=='number' then
                assert(key==key and math.abs(key)<2147483648,'invalid color index')
                key=key<0 and math.ceil(key) or math.floor(key)
                assert(key>=1 and key<=count,'color index out of range');return key
            end
            assert(type(key)=='string','color index must be a number or name')
            for i,name in ipairs(names) do if key==name then return i end end
            error('unknown color index: '..key,3)
        end
        local function view(source,category)
            local cache=source..':'..tostring(category)
            if views[cache] then return views[cache] end
            local multiple=#p.categories>1 and category==nil
            local names,count,first
            if multiple then names=p:category_names();count=#names
            elseif category then local c=p.categories[category];names=c.names;count=c.count;first=c.first
            else names=p:get_names();count=#names;first=1 end
            local object,why=native_proxy({
                __len=function() return count end,
                __index=function(_,key)
                    local n=index(key,names,count)
                    if multiple then return view(source,n) end
                    local e=p.entries[first+n-1]
                    return copy(source==2 and e.default or e.control:get())
                end,
                __newindex=function(_,key,value)
                    assert(not multiple,'select a category before assigning a color')
                    local n=first+index(key,names,count)-1
                    -- The existing setter validates and normalizes before writing.
                    if source==2 then
                        assert(type(value)=='table','a color is required')
                        local channels={}
                        for i,key in ipairs({'r','g','b','a'}) do
                            local v=value[key];if key=='a' and v==nil then v=255 end
                            assert(type(v)=='number' and v==v and v~=math.huge and v~=-math.huge,'invalid color channel')
                            channels[i]=math.floor(math.max(0,math.min(255,v)))
                        end
                        local normalized=color(unpack(channels))
                        local ok,why=native_default(p.binding,n,normalized);assert(ok,why)
                        p.entries[n].default=normalized
                    else p:set(n,value) end
                end,
                __metatable='menu.colors'
            });assert(object,why);views[cache]=object;return object
        end
        p.get_value=function() return view(0) end
        p.get_effective_values=function() return view(0) end
        p.get_default=function() return view(2) end
        p.get_name=function() return p:reference():get_name() end
        p.set_name=function(_,name) p:reference():set_name(name);return p end
        p.get_icon=function() return p:reference():get_icon() end
        p.set_icon=function(_,icon) p:reference():set_icon(icon);return p end
        p.get_visible=function() return p:reference():get_visible() end
        p.set_visible=function(_,value) p:reference():set_visible(value);return p end
        p.get_disabled=function() return p:reference():get_disabled() end
        p.set_disabled=function(_,value) p:reference():set_disabled(value);return p end
        p.get_id=function() return p:reference():get_id() end
        p.get_type=function() return #p.categories>1 and 'color_modes' or 'color_set' end
        p.get_parent=function() return p.container end
        p.get_categories=function() return p:category_names() end
        p.get_tooltip=function() return p:reference():get_tooltip() end
        p.set_tooltip=function(_,value) p:reference():set_tooltip(value);return p end
        p.set_value=function(_,...) return p:set(...) end
        return p
    end
    local function flat_colors(values)
        assert(type(values)=='table','colors must be a table')
        local out={}
        for key,value in pairs(values) do
            if type(value)=='table' and value.r~=nil then
                out[#out+1]={name=type(key)=='string' and key or tostring(key),color=value}
            else
                assert(type(value)=='table' and type(value.name)=='string','color record needs a name')
                out[#out+1]={name=value.name,color=value.value or value.color or value[2]}
            end
        end
        assert(#out>=2,'color_set needs at least two colors');return out
    end
    local function modes(values)
        assert(type(values)=='table' and #values>=2,'color_modes needs at least two categories')
        local result={}
        for i,c in ipairs(values) do
            assert(type(c)=='table' and type(c.colors)=='table','category colors must be a table')
            local entries={}
            for key,v in pairs(c.colors) do
                if type(v)=='table' and v.r~=nil then entries[#entries+1]={name=type(key)=='string' and key or tostring(key),color=v}
                else assert(type(v)=='table','invalid category color');entries[#entries+1]={name=v.name or v[1],color=v.value or v.color or v[2]} end
            end
            result[i]={name=type(c.name)=='string' and c.name or tostring(i),colors=entries}
        end
        return result
    end
    local constructors={'checkbox','slider_int','slider_float','combo','multi_combo','color','button','text','label','keybind','listbox','divider','image','custom','widget'}
    local function wrap(container,path,gear)
        if wraps[container] then return container end
        wraps[container]=true
        local raw={};for k,v in pairs(container) do raw[k]=v end
        for _,name in ipairs(constructors) do raw[name]=container[name] end
        raw.group,raw.color_set=container.group,container.color_set
        local function create(name,...)
            assert(type(raw[name])=='function','host constructor unavailable: '..name)
            local args={...};local c=raw[name](container,unpack(args))
            local def={name=args[1],parent=container}
            if name=='checkbox' then def.default=args[2] or false
            elseif name=='slider_int' or name=='slider_float' then def.default=args[4] or args[2]
            elseif name=='color' then def.default=args[2]
            elseif name=='text' then def.default=args[2] or ''
            elseif name=='combo' or name=='listbox' then def.default=(name=='combo' and args[3] or args[4]) or 0;def.items=args[2]
            elseif name=='multi_combo' then def.default=args[3] or {};def.items=args[2]
            elseif name=='keybind' then def.default=args[2] or 0 end
            if name=='button' and type(args[2])=='function' then def.primary=args[2] end
            record(c,def);return c
        end
        for _,name in ipairs(constructors) do if type(raw[name])=='function' then
            container[name]=function(first,...)
                if first==container then return create(name,...) end
                return create(name,first,...)
            end
        end end
        local function call_args(first,...) if first==container then return ... end;return first,... end
        container.toggle=function(first,...)
            local name,value=call_args(first,...);text(name,'name');assert(value==nil or type(value)=='boolean','initial value must be boolean')
            return variable(create('checkbox',name,value or false))
        end
        container.slider=function(first,...)
            local name,lo,hi,initial,scale,format=call_args(first,...)
            text(name,'name');number(lo,'minimum');number(hi,'maximum');assert(hi>lo,'maximum must exceed minimum')
            if type(initial)~='number' then initial=lo end
            number(initial,'initial value');if type(scale)~='number' then scale=1 end
            assert(scale==1,'non-unit slider scale is not implemented by this host')
            assert(format==nil or type(format)=='string','host slider format must be a string')
            format=format or '%.2f'
            local f=format:gsub('%%%%',''):gsub('%%[-+ #0]*%d*%.?%d*[fge]','',1)
            assert(not f:find('%%') and format:gsub('%%%%',''):find('%%[-+ #0]*%d*%.?%d*[fge]'),'invalid floating-point slider format')
            return variable(create('slider_float',name,lo,hi,math.max(lo,math.min(hi,initial)),format))
        end
        container.textbox=function(first,...)
            local name,value=call_args(first,...);text(name,'name');if type(value)~='string' then value='' end
            assert(#value<=255 and not value:find('%z'),'textbox exceeds the native 255-byte limit')
            return variable(create('text',name,value))
        end
        container.hotkey=function(first,...)
            local name,value=call_args(first,...);text(name,'name');if type(value)~='number' then value=0 end
            number(value,'key');return variable(create('keybind',name,value<0 and math.ceil(value) or math.floor(value)))
        end
        container.color_picker=function(first,...)
            local name,value=call_args(first,...);text(name,'name');return variable(create('color',name,value or color(255,255,255,255),true))
        end
        container.multicombo=function(first,...)
            local name,items=call_args(first,...);text(name,'name');return variable(create('multi_combo',name,strict_items(items,32),{}))
        end
        container.list=function(first,...)
            local name,items=call_args(first,...);text(name,'name');return variable(create('listbox',name,strict_items(items),5,0))
        end
        local previous_set=raw.color_set
        container.color_set=function(first,...)
            local name,values,options=call_args(first,...)
            -- Existing helper category syntax remains accepted.
            if type(values)=='table' and type(values[1])=='table' and values[1].colors then return previous_set(container,name,values,options) end
            return canonical_palette(container:multi_picker(name,flat_colors(values),options))
        end
        container.color_modes=function(first,...)
            local name,values,options=call_args(first,...);text(name,'name')
            return canonical_palette(previous_set(container,name,modes(values),options))
        end
        if type(raw.group)=='function' then
            container.group=function(first,...)
                local name,column=call_args(first,...);text(name,'group name')
                if type(column)~='string' then column='auto' end
                local columns={left=0,right=1,auto=-1};assert(columns[column]~=nil,'column must be left, right or auto')
                local child=raw.group(container,name)
                local ok,why=register_group(owned_state(),path,name,columns[column]);assert(ok,why)
                return wrap(child,path,false)
            end
        end
        return container
    end
    local tab=ui.tab
    ui.tab=function(a,b,c)
        local n,i=a,b;if a==ui then n,i=b,c end;text(n,'tab name')
        return wrap(tab(n,i),n,false)
    end         
    local group=mt.group
    if type(group)=='function' then
        mt.group=function(self,...) return wrap(group(self,...),'',true) end
        mt.gear=mt.group;ui.gear=function(control,...) return mt.group(unwrap(control),...) end
    end
    wrap(ui,'',false)
    ui.menu_backend_version='0.3.0'
    ui.menu_backend_complete=false
    ui.menu_backend_capabilities={groups=true,columns=true,gear=true,display_name=true,icons=true,
        callbacks=true,color_set=true,color_modes=true,multilist=false,entity=false,
        raw_overrides=false,original_renderer=false}
end
end
