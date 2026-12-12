-- ==== helpDat_000000.lua ====
-- Built into each Lua state by LineupRegister; no require/FFI/insecure needed.
local A = lineup
local raw_angles, raw_inspect, raw_move = A._angles, A._inspect, A._move
local raw_final=A._last_final
local raw_motion=A._motion
local raw_flight=A._flight
A._angles, A._inspect, A._move = nil, nil, nil
A._last_final=nil
A._motion=nil
A._flight=nil
local abs, sqrt, sin, cos, rad = math.abs, math.sqrt, math.sin, math.cos, math.rad
local band = bit.band
local function fail(s) return nil, s end
local function finite(n) return type(n)=='number' and n==n and n~=math.huge and n~=-math.huge end
local function yaw(n) n=n%360; if n>180 then n=n-360 end; return n end
local function vec(v)
    if type(v)~='table' then return end
    local x,y,z=v.x or v[1],v.y or v[2],v.z or v[3] or 0
    if finite(x) and finite(y) and finite(z) then return vector(x,y,z) end
end
local function angle(v)
    local a=vec(v)
    if not a or a.x < -89 or a.x > 89 then return end
    return vector(a.x,yaw(a.y),0)
end
local function integer(n,lo,hi) return finite(n) and n%1==0 and n>=lo and n<=hi end
local function options(t) return t==nil or type(t)=='table' end
local function command(cmd)
    local ok,n=pcall(function() return cmd:number() end)
    if not ok or not finite(n) then return fail('expected an active createmove command') end
    return n
end
local function field(e,classes,name,kind)
    for _,class in ipairs(classes) do
        local ok,v=pcall(e.get,e,class,name,kind)
        if ok and v~=nil then return v end
    end
end
local grenade_classes={'C_BaseCSGrenade'}
local kind_by_class={C_SmokeGrenade='smoke',C_Flashbang='flash',C_HEGrenade='he',
    C_MolotovGrenade='molotov',C_IncendiaryGrenade='molotov',C_DecoyGrenade='decoy'}
local projectile_kind={C_SmokeGrenadeProjectile='smoke',C_FlashbangProjectile='flash',
    C_HEGrenadeProjectile='he',C_MolotovProjectile='molotov',C_DecoyProjectile='decoy'}
local button_map={attack=1,jump=2,duck=4,forward=8,back=16,use=32,left=512,right=1024,attack2=2048,speed=65536}
local function button_options(t,when)
    if type(t)~='table' then return fail('buttons must be a table') end
    if not finite(when) or when<0 or when>=1 then return fail('when must be in [0, 1)') end
    for k,v in pairs(t) do
        if not button_map[k] then return fail('unsupported button: '..tostring(k)) end
        if type(v)~='boolean' then return fail('button states must be booleans') end
    end
    return true
end
A.api_version=1
A.version='1.0.8'
function A.capabilities()
    return {api_version=1,native_silent_angles=true,input_history=true,command_ownership=true,
        subtick_buttons=true,world_movement=true,weapon_snapshot=true,launch_tracker=true,
        built_in=true,requires_insecure=false,trajectory_simulator=true,
        command_finalization=true,native_quantized_movement=true,movement_timeline=true,host_movement_fix=true,
        quantized_world_movement=true,movement_readiness=true,native_trajectory=true,native_launch_profile=true}
end
function A.predict_flight(cmd,spec)
    local cn,err=command(cmd);if not cn then return nil,err end
    if type(spec)~='table' then return fail('trajectory specification required') end
    local p,v,d=vec(spec.position),vec(spec.velocity),vec(spec.direction)
    local kind={flash=43,he=44,smoke=45,molotov=46,decoy=47,incendiary=48}
    local def=kind[spec.kind]
    if not p or not v or not d or not def then return fail('trajectory requires position, direction, velocity and grenade kind') end
    local gravity,slope,fuse=spec.gravity or 800,spec.slope_cos or math.cos(math.rad(30)),spec.fuse or 2
    if not finite(gravity) or gravity<=0 or gravity>4000 or not finite(slope) or slope< -1 or slope>1
        or not finite(fuse) or fuse<=0 or fuse>20 then return fail('invalid trajectory physics') end
    local points,complete,bounces=raw_flight(cmd,def,p.x,p.y,p.z,v.x,v.y,v.z,gravity,slope,fuse,d.x,d.y,d.z)
    if not points then return nil,complete end
    return {points=points,complete=complete,bounces=bounces,source='native',command=cn}
end
function A.motion_state(cmd)
    local cn,err=command(cmd);if not cn then return nil,err end
    local duck,transition,stamina,modifier,maxspeed=raw_motion(cmd)
    if duck==nil then return nil,transition end
    return {command=cn,duck_amount=duck,duck_transition=transition,stamina=stamina,
        velocity_modifier=modifier,max_speed=maxspeed}
end
function A.last_finalized()
    if not raw_final then return nil end
    local n,p,y,f,l,count,bp,by,world,exact=raw_final()
    if n==nil then return nil end
    return {command=n,angles=vector(p,y,0),forward=f,left=l,subtick_count=count,
        movement_basis=by and vector(bp,yaw(by),0) or nil,desired_world_yaw=world,exact=exact,
        encoded_world_yaw=by and (f~=0 or l~=0) and yaw(by+math.deg(math.atan2(l,f))) or nil}
end
function A.set_angles(cmd,target,opt)
    if not options(opt) then return fail('options must be a table') end
    opt=opt or {}; if opt.visible~=nil and type(opt.visible)~='boolean' then return fail('visible must be boolean') end
    local a=angle(target); if not a then return fail('angles require finite pitch [-89,89] and yaw') end
    local n,err=raw_angles(cmd,a.x,a.y,opt.visible==true)
    if n==nil then return nil,err end
    return true,n
end
function A.command_state(cmd)
    local p,y,n,match=raw_inspect(cmd)
    if p==nil then return nil,y end
    return {angles=vector(p,y,0),history_count=n,has_history=n>0,history_matches=match}
end
function A.snapshot(cmd)
    local cn,err=command(cmd);if not cn then return nil,err end
    local me=entity.local_pawn()
    if not me or not me:alive() then return fail('local player unavailable or dead') end
    local origin,velocity,eye=vec(me:origin()),vec(me:velocity()),vec(me:eye_position())
    local dt,now=globals.interval(),globals.curtime()
    if not origin or not velocity or not eye or not finite(dt) or dt<=0 or dt>.1 or not finite(now) then
        return fail('player state or tick interval unavailable')
    end
    local flags=me:flags();local w=me:weapon();local class=w and w:class_name()
    local s={command=cn,time=now,interval=dt,origin=origin,velocity=velocity,eye=eye,
        speed2d=sqrt(velocity.x^2+velocity.y^2),on_ground=me:on_ground(),ducked=band(flags,2)~=0,
        pawn_id=me:address(),weapon_id=w and w:address() or 0,kind=kind_by_class[class],
        map=engine.map_name(),grenade_state_valid=false}
    if s.kind then
        s.pin=field(w,grenade_classes,'m_bPinPulled','bool')
        s.strength=field(w,grenade_classes,'m_flThrowStrength','float')
        s.throw_time=field(w,grenade_classes,'m_fThrowTime','float')
        s.grenade_state_valid=type(s.pin)=='boolean' and finite(s.strength) and finite(s.throw_time)
    end
    return s
end
function A.validate(spec)
    if type(spec)~='table' then return fail('lineup must be a table') end
    local p,a=vec(spec.position),angle(spec.angles)
    if not p or not a then return fail('lineup requires finite position and angles') end
    if spec.kind~=nil and not ({smoke=true,flash=true,he=true,molotov=true,decoy=true})[spec.kind] then
        return fail('unsupported grenade kind')
    end
    local strength=spec.strength==nil and 1 or spec.strength
    if strength~=0 and strength~=.5 and strength~=1 then return fail('strength must be 0, 0.5 or 1') end
    local run,delay=spec.run_ticks or 0,spec.delay_ticks or 0
    if not integer(run,0,1024) or not integer(delay,0,256) then return fail('invalid run_ticks or delay_ticks') end
    if spec.ducked~=nil and type(spec.ducked)~='boolean' then return fail('ducked must be boolean') end
    if spec.jump~=nil and type(spec.jump)~='boolean' then return fail('jump must be boolean') end
    if spec.eye_height~=nil and (not finite(spec.eye_height) or spec.eye_height<0 or spec.eye_height>256) then
        return fail('invalid eye_height')
    end
    local run_yaw=spec.run_yaw==nil and a.y or spec.run_yaw
    if not finite(run_yaw) then return fail('run_yaw must be finite') end
    return {position=p,angles=a,kind=spec.kind,strength=strength,ducked=spec.ducked==true,
        jump=spec.jump==true,run_ticks=run,delay_ticks=delay,run_yaw=yaw(run_yaw),eye_height=spec.eye_height}
end
function A.conditions(s,spec,opt)
    local v,err=A.validate(spec);if not v then return nil,err end
    if type(s)~='table' or not vec(s.origin) or not finite(s.speed2d) then return fail('invalid snapshot') end
    if not options(opt) then return fail('options must be a table') end
    opt=opt or {};local xy=opt.position_tolerance or .15;local z=opt.height_tolerance or 1
    local speed=opt.max_speed or .1
    if not finite(xy) or xy<0 or not finite(z) or z<0 or not finite(speed) or speed<0 then return fail('invalid tolerances') end
    local p=vec(s.origin);local dx,dy,dz=p.x-v.position.x,p.y-v.position.y,p.z-v.position.z
    local distance=sqrt(dx*dx+dy*dy);local why={}
    local function require_(ok,reason) if not ok then why[#why+1]=reason end end
    require_(not v.kind or v.kind==s.kind,'wrong_grenade')
    require_(s.grenade_state_valid==true,'grenade_state_unavailable')
    require_(distance<=xy,'position');require_(abs(dz)<=z,'height');require_(s.speed2d<=speed,'velocity')
    require_(s.ducked==v.ducked,'duck');require_(s.on_ground==true,'ground')
    require_(s.pin==true,'pin');require_(finite(s.strength) and abs(s.strength-v.strength)<=.01,'strength')
    if v.eye_height then
        local eye=vec(s.eye)
        require_(eye~=nil and abs((eye.z-p.z)-v.eye_height)<=.05,'eye_height')
    end
    return #why==0,why,{distance2d=distance,height_error=dz,speed2d=s.speed2d}
end
function A.seconds_to_ticks(seconds,interval,mode)
    if not finite(seconds) or seconds<0 then return fail('seconds must be finite and nonnegative') end
    interval=interval or globals.interval()
    if not finite(interval) or interval<=0 or interval>.1 then return fail('invalid tick interval') end
    local n=seconds/interval
    if mode==nil or mode=='nearest' then return math.floor(n+.5) end
    if mode=='ceil' then return math.ceil(n) end
    if mode=='floor' then return math.floor(n) end
    return fail('rounding must be nearest, ceil or floor')
end
function A.schedule(start,run_ticks,delay_ticks)
    if not integer(start,0,9007199254740991) or not integer(run_ticks,0,1024) or not integer(delay_ticks,0,256) then
        return fail('invalid command or timing')
    end
    return {start_command=start,jump_command=start+run_ticks,release_command=start+run_ticks+delay_ticks}
end
function A.buttons(cmd,states,when)
    when=when or 0;local ok,err=button_options(states,when);if not ok then return nil,err end
    local cn;cn,err=command(cmd);if not cn then return nil,err end
    for _,key in ipairs({'attack','attack2','jump','duck','forward','back','left','right','speed','use'}) do
        local wanted=states[key]
        if wanted~=nil then
            local b=button_map[key];cmd:remove_button(b)
            if wanted then cmd:press(b) else cmd:release(b) end
            if not cmd:add_subtick({button=b,pressed=wanted,when=when}) then return fail('could not append button event') end
        end
    end
    return true
end
function A.clear_movement(cmd)
    local cn,err=command(cmd);if not cn then return nil,err end
    local keep={}
    for _,step in ipairs(cmd:subticks()) do
        if type(step.button)=='number' and step.button~=0 then                          
            keep[#keep+1]={button=step.button,pressed=step.pressed,when=step.when or 0}
        end
    end
    cmd:clear_subticks()
    for _,step in ipairs(keep) do
        if not cmd:add_subtick(step) then return fail('could not preserve button event') end
    end
    return true
end
function A.move(cmd,world_yaw,speed,basis,opt)
    speed=speed==nil and 1 or speed
    if not options(opt) or (opt and opt.exact~=nil and type(opt.exact)~='boolean') then return fail('exact must be boolean') end
    local exact=not opt or opt.exact~=false
    if not finite(world_yaw) or not finite(speed) or speed<0 or speed>1 then return fail('invalid world movement') end
    local cn,err=command(cmd);if not cn then return nil,err end
    basis=basis or 'command'
    if basis~='command' and basis~='camera' then return fail('basis must be command or camera') end
    local view
    if basis=='command' then
        local state;state,err=A.command_state(cmd);if not state then return nil,err end
        view=state.angles
    else view=engine.view_angles() end
    if not view or not finite(view.y) then return fail('movement basis unavailable') end
    local rel=rad(yaw(world_yaw-view.y));local f,l=cos(rel)*speed,sin(rel)*speed
    local cleared;cleared,err=A.clear_movement(cmd);if not cleared then return nil,err end
    -- Let the host encode quantized movement and its subtick view delta.
    local ok,result=raw_move(cmd,f,l,true,view.y,view.x,yaw(world_yaw),speed,exact)
    if not ok then return nil,result end
    return true,{forward=f,left=l,basis=basis,basis_yaw=view.y,world_yaw=yaw(world_yaw),speed=speed,exact=exact}
end
function A.apply(cmd,t)
    if type(t)~='table' then return fail('command options must be a table') end
    local a=angle(t.angles);if not a then return fail('valid angles required') end
    if t.visible~=nil and type(t.visible)~='boolean' then return fail('visible must be boolean') end
    local when=t.when or 0
    if t.buttons~=nil then local ok,e=button_options(t.buttons,when);if not ok then return nil,e end end
    if t.movement~=nil and (type(t.movement)~='table' or not finite(t.movement.yaw) or
        (t.movement.speed~=nil and (not finite(t.movement.speed) or t.movement.speed<0 or t.movement.speed>1)) or
        (t.movement.basis~=nil and t.movement.basis~='command' and t.movement.basis~='camera')) then
        return fail('invalid movement options')
    end
    local ok,n=A.set_angles(cmd,a,{visible=t.visible});if not ok then return nil,n end
    if t.require_history==true and n==0 then return fail('input history unavailable') end
    if t.movement then local moved,e=A.move(cmd,t.movement.yaw,t.movement.speed,t.movement.basis);if not moved then return nil,e end end
    if t.buttons then local changed,e=A.buttons(cmd,t.buttons,when);if not changed then return nil,e end end
    -- Movement serialization can touch angles; own the final base/history values.
    return A.set_angles(cmd,a,{visible=t.visible})
end
function A.prepare(cmd,target,strength,opt)
    if strength~=0 and strength~=.5 and strength~=1 then return fail('strength must be 0, 0.5 or 1') end
    if not options(opt) then return fail('options must be a table') end
    opt=opt or {}
    return A.apply(cmd,{angles=target,visible=opt.visible,when=opt.when,
        buttons={attack=strength>0,attack2=strength<1,duck=opt.ducked},movement=opt.movement})
end
function A.release(cmd,target,opt)
    if not options(opt) then return fail('options must be a table') end
    opt=opt or {}
    return A.apply(cmd,{angles=target,visible=opt.visible,when=opt.when,require_history=true,
        movement=opt.movement,buttons={attack=false,attack2=false,jump=opt.jump,duck=opt.ducked}})
end
local function projectiles(s)
    local found={};local ok,all=pcall(entity.all)
    if not ok or type(all)~='table' then return found end
    for i=1,math.min(#all,4096) do
        local e=all[i];local kind=projectile_kind[e:class_name()]
        if kind==s.kind then
            local h=field(e,{'C_BaseCSGrenadeProjectile'},'m_hThrower','handle')
            if h~=nil then
                local good,owner=pcall(entity.from_handle,h)
                if good and owner and owner:address()==s.pawn_id then found[e:address()]=true end
            end
        end
    end
    return found
end
function A.new_tracker(s,opt)
    if type(s)~='table' or not s.grenade_state_valid or not finite(s.command) then return fail('valid grenade snapshot required') end
    if not options(opt) then return fail('options must be a table') end
    opt=opt or {};local timeout=opt.timeout_ticks or 128
    if not integer(timeout,1,4096) then return fail('invalid tracker timeout') end
    local t={phase='armed',weapon_id=s.weapon_id,pawn_id=s.pawn_id,map=s.map,kind=s.kind,
        previous_command=s.command,timeout=timeout,baseline=opt.projectiles~=false and projectiles(s) or {},
        use_projectiles=opt.projectiles~=false}
    function t:mark_release(cmd)
        if not integer(cmd,0,9007199254740991) then return fail('invalid release command') end
        if self.release_command then
            if self.release_command~=cmd then return fail('release already marked') end
            return true
        end
        if cmd<self.previous_command then return fail('release predates current snapshot') end
        self.release_command=cmd;self.phase='released';return true
    end
    function t:update(now)
        if self.phase=='launched' or self.phase=='aborted' then return self.phase,self.reason end
        if type(now)~='table' or not finite(now.command) then return fail('invalid snapshot') end
        if now.command<self.previous_command then return fail('command numbers moved backwards') end
        self.previous_command=now.command
        if now.map~=self.map or now.pawn_id~=self.pawn_id then self.phase,self.reason='aborted','session_changed';return self.phase,self.reason end
        if not self.release_command then return self.phase end
        if self.use_projectiles then
            for id in pairs(projectiles({kind=self.kind,pawn_id=self.pawn_id})) do
                if not self.baseline[id] then self.phase,self.reason='launched','owned_projectile';return self.phase,self.reason end
            end
        end
        if now.weapon_id==self.weapon_id and now.grenade_state_valid then
            if now.throw_time>0 then self.saw_throw_time=true;self.phase='throwing' end
            if self.saw_throw_time and now.throw_time==0 and now.pin==false then
                self.phase,self.reason='launched','throw_time_completed';return self.phase,self.reason
            end
        end
        if now.command-self.release_command>self.timeout then self.phase,self.reason='aborted','timeout' end
        return self.phase,self.reason
    end
    return t
end

-- Recovered contract adapter, revision 1. Deliberately reports partial coverage.
-- Existing events.on and raw wl.cmd methods keep their original behavior.
do
local C=neverlose_api
local native_button=C._button
C._button=nil
C.version='0.1.0'
C.complete=false
C.dump_sha256='3224604483481c57a18ccfb20448a5e634a9583421abfac3a2712bba5cc77f27'
local function finite(n) return type(n)=='number' and n==n and n~=math.huge and n~=-math.huge end
local function checked(cmd)
    local ok,n=pcall(function() return cmd:number() end)
    if not ok or not finite(n) then error('expected an active createmove command',3) end
end
local function state(cmd,index,op,value)
    local n,err=native_button(cmd,index,op or 0,value or 0)
    if n==nil then error(err,3) end
    return n
end
local function button(cmd,index,valid)
    if not finite(index) or index%1~=0 or index<0 or index>63 then error('expected button bit index [0,63]',3) end
    local function guard() if valid and not valid() then error('command callback has ended',3) end;checked(cmd) end
    return setmetatable({}, {
        __index=function(_,k)
            guard()
            local s=state(cmd,index)
            if k=='state' then return s end
            if k=='down' then return s%2==1 end
            if k=='pressed' then return s>=3 end
            if k=='released' then return s>=4 or s==2 end
        end,
        __newindex=function(_,k,v)
            guard()
            if k=='state' then
                if not finite(v) or v%1~=0 or v<0 or v>7 then error('button state must be an integer [0,7]',2) end
                state(cmd,index,1,v)
            elseif k=='down' then
                if type(v)~='boolean' then error('button down must be boolean',2) end
                state(cmd,index,2,v and 1 or 0)
            else error('button property is read-only or unknown: '..tostring(k),2) end
        end,
        __metatable='cmd.in_button (ported)'
    })
end
-- Extension entry point uses a bit index, avoiding Lua-number precision loss
-- for combined masks above 2^53. Index 63 is supported without FFI.
function C.button(cmd,index) checked(cmd);return button(cmd,index) end
local fields={in_attack=0,in_jump=1,in_duck=2,in_forward=3,in_back=4,in_use=5,
    in_moveleft=9,in_moveright=10,in_attack2=11,in_reload=13,in_speed=16}
local function command(cmd,valid)
    local function guard() if not valid() then error('command callback has ended',3) end;checked(cmd) end
    local function angles()
        return setmetatable({}, {
            __index=function(_,k)
                guard();local a=cmd:view_angles()
                if k=='x' or k==1 then return a.x end
                if k=='y' or k==2 then return a.y end
                if k=='z' or k==3 then return a.z end
            end,
            __newindex=function(_,k,v)
                guard();if not finite(v) then error('angle must be finite',2) end
                local a=cmd:view_angles()
                if k=='x' or k==1 then a.x=v elseif k=='y' or k==2 then a.y=v
                elseif k=='z' or k==3 then error('roll writes are not ported',2) else error('unknown angle component',2) end
                cmd:set_view_angles(a)
            end,
            __metatable='cmd.viewangles (ported)'
        })
    end
    return setmetatable({}, {
        __index=function(_,k)
            guard()
            if fields[k] then return button(cmd,fields[k],valid) end
            if k=='forwardmove' then local f=cmd:move();return f end
            if k=='leftmove' then local _,l=cmd:move();return l end
            if k=='upmove' then return cmd:upmove() end
            if k=='viewangles' then return angles() end
            if k=='mousedx' then local x=cmd:mouse_delta();return x end
            if k=='mousedy' then local _,y=cmd:mouse_delta();return y end
            -- Unsupported fields stay absent; no invented simulation results.
        end,
        __newindex=function(_,k,v)
            guard()
            if k=='forwardmove' or k=='leftmove' or k=='upmove' then
                if not finite(v) or v< -1 or v>1 then error('movement must be finite in [-1,1]',2) end
                local f,l=cmd:move()
                if k=='forwardmove' then cmd:set_move(v,l)
                elseif k=='leftmove' then cmd:set_move(f,v) else cmd:set_upmove(v) end
            elseif k=='viewangles' then
                if type(v)~='table' or not finite(v.x) or not finite(v.y) or (v.z or 0)~=0 then error('expected finite viewangles with zero roll',2) end
                cmd:set_view_angles(vector(v.x,v.y,v.z or 0))
            else error('command property is read-only or not ported: '..tostring(k),2) end
        end,
        __metatable='cmd (ported subset)'
    })
end
local on,off=events.on,events.off
local cache={}
local function event(name)
    local subscriptions={}
    local e={}
    function e:set(fn)
        if type(fn)~='function' then error('event callback must be a function',2) end
        if subscriptions[fn]~=nil then return end
        local wrapper=fn
        if name=='createmove' then
            wrapper=function(raw,...)
                local active=true
                local proxy=command(raw,function() return active end)
                local ok,err=pcall(fn,proxy,...)
                active=false
                if not ok then error(err,0) end
            end
        end
        subscriptions[fn]=on(name,wrapper)
    end
    function e:unset(fn)
        local id=subscriptions[fn]
        if id~=nil then off(id);subscriptions[fn]=nil end
    end
    return setmetatable(e,{__tostring=function() return name end,__metatable='event (ported set/unset)'})
end
-- Preserve any pre-existing metatable and its lookup rules.
local old=getmetatable(events)
if old==nil then
    setmetatable(events,{__index=function(_,name)
        if type(name)~='string' then return end
        if not cache[name] then cache[name]=event(name) end
        return cache[name]
    end})
    C.event_objects=true
else C.event_objects=false end
function C.capabilities()
    return {complete=false,button_state=true,button_down=true,button_pressed=true,button_released=true,
        event_set_unset=C.event_objects,command_properties=C.event_objects,
        simulation_player=false,input_history_container=false,subtick_container=false}
end
end

-- Grenade-specific API. Recovered fields use this host's live schema; offsets
-- from the other binary are never copied into the running game.
do
local G=grenade
local flight,sweep,sphere_mode=G._flight,G._sweep,G._sphere
G._flight,G._sweep,G._sphere=nil,nil,nil
G.version='1.0.3'
local abs,sqrt,min,max,rad,sin,cos=math.abs,math.sqrt,math.min,math.max,math.rad,math.sin,math.cos
local function finite(n) return type(n)=='number' and n==n and n~=math.huge and n~=-math.huge end
local function fail(s) return nil,s end
local function vec(v)
    if type(v)~='table' then return end
    local x,y,z=v.x or v[1],v.y or v[2],v.z or v[3]
    if finite(x) and finite(y) and finite(z) then return vector(x,y,z) end
end
local function command(c)
    local ok,n=pcall(function() return c:number() end)
    if ok and finite(n) then return n end
end
local function get(e,cl,name,t)
    local ok,v=pcall(e.get,e,cl,name,t)
    if ok then return v end
end
local function cv(name)
    local ok,c=pcall(cvar.find,name)
    if not ok or not c then return end
    local good,n=pcall(function() return c:get_float() end)
    if good and finite(n) then return n end
end
local kinds={C_Flashbang='flash',C_HEGrenade='he',C_SmokeGrenade='smoke',
    C_MolotovGrenade='molotov',C_IncendiaryGrenade='incendiary',C_DecoyGrenade='decoy'}
local defs={flash=43,he=44,smoke=45,molotov=46,decoy=47,incendiary=48}
local projectile={C_FlashbangProjectile='flash',C_HEGrenadeProjectile='he',C_SmokeGrenadeProjectile='smoke',
    C_MolotovProjectile='molotov',C_DecoyProjectile='decoy'}
local function map()
    if type(game)=='table' and type(game.map)=='function' then return game.map() end
    if type(engine.map_name)=='function' then return engine.map_name() end
end
local function strength(s)
    if not s.pin and s.throw_time==0 and (s.held==true or s.redraw~=true) then return 1 end
    local n=min(1,max(0,s.strength))
    if abs(n-.5)<=.1 then return .5 end
    return n
end
function G.capabilities()
    return {live_state=true,stashed_parameters=true,native_flight=true,native_sweep=true,
        movement_forecast=type(engine.simulate)=='function',movement_only=true,
        projectile_snapshots=true,glowing_path=true,initial_state_flight=true,arbitrary_player_simulation=false,
        original_api_complete=false}
end
function G.state(cmd)
    local n=command(cmd);if not n then return fail('expected active createmove command') end
    local p=entity.local_pawn();if not p or not p:alive() then return fail('local player unavailable') end
    local w=p:weapon();local kind=w and kinds[w:class_name()]
    if not kind then return fail('held weapon is not a supported grenade') end
    local eye,origin,velocity=vec(p:eye_position()),vec(p:origin()),vec(p:velocity())
    local a=vec(cmd:view_angles());local now,dt=globals.curtime(),globals.interval()
    if not eye or not origin or not velocity or not a or not finite(now) or not finite(dt) or dt<=0 or dt>.1 then return fail('invalid player state') end
    local s={command=n,map=map(),time=now,interval=dt,kind=kind,definition=defs[kind],
        pawn_id=p:address(),weapon_id=w:address(),eye=eye,origin=origin,velocity=velocity,angles=a,
        on_ground=p:on_ground(),flags=p:flags()}
    -- Command angles may contain anti-aim pitch; they are not the visible aim.
    local camera_ok,camera=pcall(engine.view_angles)
    if camera_ok then s.camera_angles=vec(camera) end
    s.pin=get(w,'C_BaseCSGrenade','m_bPinPulled','bool')
    s.strength=get(w,'C_BaseCSGrenade','m_flThrowStrength','float')
    s.throw_time=get(w,'C_BaseCSGrenade','m_fThrowTime','float')
    if type(s.pin)~='boolean' or not finite(s.strength) or not finite(s.throw_time) then return fail('grenade weapon schema unavailable') end
    s.jump_throw=get(w,'C_BaseCSGrenade','m_bJumpThrow','bool')
    s.held=get(w,'C_BaseCSGrenade','m_bIsHeldByPlayer','bool')
    s.redraw=get(w,'C_BaseCSGrenade','m_bRedraw','bool')
    s.just_pulled_pin=get(w,'C_BaseCSGrenade','m_bJustPulledPin','bool')
    s.effective_strength=strength(s)
    local ok,tv=pcall(w.vdata,w,'m_flThrowVelocity','float','CCSWeaponBaseVData')
    if ok and finite(tv) and tv>0 and tv<=10000 then s.throw_velocity=tv end
    s.stash={stashed=get(p,'C_CSPlayerPawn','m_bGrenadeParametersStashed','bool'),
        time=get(p,'C_CSPlayerPawn','m_grenadeParameterStashTime','float'),
        position=vec(get(p,'C_CSPlayerPawn','m_vecStashedGrenadeThrowPosition','vector')),
        angles=vec(get(p,'C_CSPlayerPawn','m_angStashedShootAngles','vector')),
        velocity=vec(get(p,'C_CSPlayerPawn','m_vecStashedVelocity','vector')),
        pawn_center=vec(get(p,'C_CSPlayerPawn','m_vecStashedGrenadeThrowPawnCenter','vector'))}
    local t=s.stash
    t.available=type(t.stashed)=='boolean' and finite(t.time) and t.position~=nil and t.angles~=nil and t.velocity~=nil
    t.valid=t.available and t.stashed and G.is_jump_throw(s)
    return s
end
-- Recovered simulation.player::is_jump_throw at dump RVA 0x338c90:
-- 0 < curtime + offset - grenadeParameterStashTime <= float(0.2).
function G.is_jump_throw(s,offset)
    offset=offset or 0
    if type(s)~='table' or type(s.stash)~='table' or not finite(s.time) or not finite(s.stash.time) or not finite(offset) then return false end
    local age=s.time+offset-s.stash.time
    return age>0 and age<=.20000000298023224
end
function G.physics()
    local gravity,slope,fuse=cv('sv_gravity'),cv('weapon_molotov_maxdetonateslope'),cv('molotov_throw_detonate_time')
    local sphere
    if type(sphere_mode)=='function' then sphere=sphere_mode()
    else
        local ok,c=pcall(cvar.find,'sv_grenade_collision_sphere')
        if ok and c and type(c.get_bool)=='function' then local good,b=pcall(c.get_bool,c);if good then sphere=b end end
    end
    if not finite(gravity) or gravity<=0 or gravity>4000 or not finite(slope) or slope<0 or slope>90
        or not finite(fuse) or fuse<=0 or fuse>20 or type(sphere)~='boolean' then return fail('grenade physics cvars unavailable') end
    return {gravity=gravity,slope_cos=cos(rad(slope)),molotov_fuse=fuse,collision_sphere=sphere}
end
function G.launch_state(s,opt)
    opt=opt or {};if type(s)~='table' or type(opt)~='table' then return fail('expected grenade snapshot and options') end
    local kind=opt.kind or s.kind
    if not defs[kind] then return fail('unsupported grenade kind') end
    local st=opt.strength;if st==nil then st=s.effective_strength end
    local tv=opt.throw_velocity or s.throw_velocity
    if not finite(st) or st<0 or st>1 or not finite(tv) or tv<=0 or tv>10000 then return fail('valid strength and weapon throw velocity required') end
    if opt.use_stash~=nil and opt.use_stash~=true and opt.use_stash~=false and opt.use_stash~='require' then return fail('invalid use_stash option') end
    local source=opt.angle_source or 'command'
    if source~='command' and source~='camera' then return fail('angle_source must be command or camera') end
    local explicit=opt.eye~=nil or opt.angles~=nil or opt.player_velocity~=nil or source=='camera'
    local use=opt.use_stash~=false and not explicit and s.stash and s.stash.valid==true
    if opt.use_stash=='require' and not use then return fail('valid saved grenade parameters unavailable or overridden') end
    local eye=vec(opt.eye or (use and s.stash.position or s.eye))
    local angles=opt.angles
    if angles==nil then
        if use then angles=s.stash.angles elseif source=='camera' then angles=s.camera_angles else angles=s.angles end
    end
    local a=vec(angles)
    local vel=vec(opt.player_velocity or (use and s.stash.velocity or s.velocity))
    if not eye then return fail('valid eye position required') end
    if not vel then return fail('valid player velocity required') end
    if not a then return fail('valid '..source..' angles unavailable') end
    if a.x< -90 or a.x>90 then return fail('grenade pitch outside [-90,90]: '..tostring(a.x)..' ('..source..')') end
    local pitch=a.x-(90-abs(a.x))*10/90;local y=rad(a.y%360);local p=rad(pitch)
    local d=vector(cos(p)*cos(y),cos(p)*sin(y),-sin(p))
    local speed=min(750,max(15,tv*.9))*(st*.7+.3)
    return {kind=kind,definition=defs[kind],position=vector(eye.x,eye.y,eye.z+st*12-12),
        direction=d,velocity=vector(vel.x*1.25+d.x*speed,vel.y*1.25+d.y*speed,vel.z*1.25+d.z*speed),
        angles=a,player_velocity=vel,strength=st,throw_speed=speed,used_stash=use==true,
        source=use and 'saved_grenade_parameters' or 'explicit_or_current_state',angle_source=opt.angles and 'explicit' or (use and 'stash' or source)}
end
function G.predict_state(cmd,s,opt)
    if not command(cmd) then return fail('expected active createmove command') end
    local launch,err=G.launch_state(s,opt);if not launch then return nil,err end
    local physics;physics,err=G.physics();if not physics then return nil,err end
    local molotov=launch.kind=='molotov' or launch.kind=='incendiary'
    local p,v,d=launch.position,launch.velocity,launch.direction
    local points,complete,bounces=flight(cmd,launch.definition,p.x,p.y,p.z,v.x,v.y,v.z,
        physics.gravity,physics.slope_cos,molotov and physics.molotov_fuse or 1.5,d.x,d.y,d.z,physics.collision_sphere)
    if not points then return nil,complete end
    return {points=points,complete=complete,bounces=bounces,launch=launch,physics=physics,
        endpoint=vec(points[#points]),source='native',launch_profile=physics.collision_sphere and 'host_sphere' or 'host_hull16',
        command=cmd:number(),pawn_id=s.pawn_id,map=s.map}
end
function G.predict(cmd,opt)
    local s,err=G.state(cmd);if not s then return nil,err end
    return G.predict_state(cmd,s,opt)
end
-- Already released projectile: its schema initial position includes the launch
-- sweep. Running that sweep a second time shifts collisions near edges.
function G.predict_initial(cmd,spec)
    if not command(cmd) then return fail('expected active createmove command') end
    if type(spec)~='table' or not defs[spec.kind] then return fail('initial projectile specification required') end
    local p,v=vec(spec.position),vec(spec.velocity)
    if not p or not v then return fail('initial projectile position and velocity required') end
    local speed=sqrt(v.x*v.x+v.y*v.y+v.z*v.z)
    if speed<1 then return fail('initial projectile velocity too small') end
    local physics,err=G.physics();if not physics then return nil,err end
    local molotov=spec.kind=='molotov' or spec.kind=='incendiary'
    -- true selects the existing no-launch-sweep entry. Flight physics is unchanged.
    local points,complete,bounces=flight(cmd,defs[spec.kind],p.x,p.y,p.z,v.x,v.y,v.z,
        physics.gravity,physics.slope_cos,molotov and physics.molotov_fuse or 1.5,v.x/speed,v.y/speed,v.z/speed,true)
    if not points then return nil,complete end
    return {points=points,complete=complete,bounces=bounces,endpoint=vec(points[#points]),
        launch={kind=spec.kind,position=p,velocity=v},physics=physics,command=cmd:number(),
        source='measured_launch_native_flight',launch_profile='projectile_initial'}
end
-- Native MOVEMENT prediction only. It intentionally strips attacks, so this
-- does not model weapon release or generate an authentic future grenade stash.
function G.forecast(cmd,spec)
    spec=spec or {};if type(spec)~='table' then return fail('forecast specification required') end
    local ticks=spec.ticks;local a=vec(spec.angles)
    if not finite(ticks) or ticks%1~=0 or ticks<1 or ticks>63 or not a or a.x< -89 or a.x>89 then return fail('ticks [1,63] and angles required') end
    local f,l=spec.forward or 0,spec.left or 0
    if not finite(f) or not finite(l) or abs(f)>1 or abs(l)>1 then return fail('invalid movement') end
    local jump=spec.jump_tick
    if jump~=nil and (not finite(jump) or jump%1~=0 or jump<0 or jump>=ticks) then return fail('invalid jump tick') end
    if spec.duck~=nil and type(spec.duck)~='boolean' then return fail('duck must be boolean') end
    local before,err=G.state(cmd);if not before then return nil,err end
    if type(engine.simulate)~='function' then return fail('native movement prediction unavailable') end
    local captured,problem
    local ok,result=pcall(engine.simulate,ticks+1,function(n,input)
        if n==ticks then captured,problem=G.state(cmd);return false end
        input.pitch,input.yaw,input.forward,input.left=a.x,a.y,f,l
        input.buttons=(spec.duck and 4 or 0)+(n==jump and 2 or 0)
        input.events={}
        if n==jump then input.events[1]={button=2,pressed=true,when=0} end
        return true
    end)
    if not ok then return fail(tostring(result)) end
    if not captured then return fail(problem or 'movement prediction did not reach requested tick') end
    local last=type(result)=='table' and result[ticks]
    if not last or not last.valid or not vec(last.origin) or not vec(last.velocity) then return fail('invalid native movement result') end
    local offset=vector(captured.eye.x-captured.origin.x,captured.eye.y-captured.origin.y,captured.eye.z-captured.origin.z)
    captured.origin,captured.velocity=vec(last.origin),vec(last.velocity)
    captured.eye=vector(captured.origin.x+offset.x,captured.origin.y+offset.y,captured.origin.z+offset.z)
    captured.angles=a;captured.stash.valid=false
    captured.forecast={ticks=ticks,source='native_movement',weapon_simulated=false,from_command=before.command}
    return captured,result
end
function G.trace(cmd,a,b,opt)
    a,b=vec(a),vec(b);opt=opt or {}
    if not a or not b or type(opt)~='table' then return fail('trace endpoints and options required') end
    local phase=opt.phase or 'flight';local radius=opt.radius or (phase=='launch' and 2.02 or 2)
    if not finite(radius) or radius<0 or radius>16 or (phase~='launch' and phase~='flight') then return fail('invalid trace radius/phase') end
    local f,x,y,z,nx,ny,nz,solid=sweep(cmd,a.x,a.y,a.z,b.x,b.y,b.z,radius,phase=='launch' and 0 or 1)
    if f==nil then return nil,x end
    return {fraction=f,hit=f<1,position=vector(x,y,z),normal=vector(nx,ny,nz),start_solid=solid,phase=phase}
end
function G.projectiles()
    local result={};local ok,all=pcall(entity.all)
    if not ok or type(all)~='table' then return fail('entities unavailable') end
    for i=1,min(#all,4096) do
        local e=all[i];local kind=projectile[e:class_name()]
        if kind then
            local cl='C_BaseCSGrenadeProjectile'
            if kind=='molotov' and get(e,'C_MolotovProjectile','m_bIsIncGrenade','bool') then kind='incendiary' end
            result[#result+1]={id=e:address(),kind=kind,origin=vec(e:origin()),velocity=vec(e:velocity()),
                initial_position=vec(get(e,cl,'m_vInitialPosition','vector')),
                initial_velocity=vec(get(e,cl,'m_vInitialVelocity','vector')),
                bounces=get(e,cl,'m_nBounces','int'),spawn_time=get(e,cl,'m_flSpawnTime','float'),
                detonate_time=get(e,'C_BaseGrenade','m_flDetonateTime','float'),
                owner=get(e,'C_BaseGrenade','m_hThrower','handle')}
        end
    end
    return result
end
function G.draw_path(path,opt)
    opt=opt or {};if type(path)~='table' or type(path.points)~='table' or type(opt)~='table' then return fail('trajectory result required') end
    local points=path.points;if #points<2 or #points>4096 then return fail('invalid point count') end
    for _,p in ipairs(points) do if not vec(p) then return fail('invalid path point') end end
    local c=opt.color or {r=180,g=163,b=255};local alpha=opt.alpha or 1
    if type(c)~='table' or not finite(alpha) or alpha<0 or alpha>1 then return fail('invalid drawing style') end
    for _,key in ipairs({'r','g','b'}) do if not finite(c[key]) or c[key]<0 or c[key]>255 then return fail('invalid path color') end end
    local previous,count=nil,0
    for _,p in ipairs(points) do
        local x,y=render.world_to_screen(vec(p))
        if finite(x) and finite(y) then
            if previous then
                for _,s in ipairs({{7,14},{3.5,38},{1.2,220}}) do
                    render.line(previous[1],previous[2],x,y,{r=c.r,g=c.g,b=c.b,a=s[2]*alpha},s[1])
                end
                count=count+1
            end
            previous={x,y}
        else previous=nil end
    end
    if path.complete and previous then
        local x,y=previous[1],previous[2]
        -- A marker is attached to the actual endpoint, never the last visible
        -- earlier segment when the endpoint is outside the camera frustum.
        render.circle_gradient(x,y,12,{r=188,g=255,b=126,a=60*alpha},{r=188,g=255,b=126,a=0},32)
        render.circle(x,y,4.5,{r=188,g=255,b=126,a=240*alpha},24,1.2)
        render.circle_filled(x,y,1.6,{r=235,g=255,b=224,a=250*alpha})
    end
    return true,count
end
end


-- ==== helpDat_00E000.lua ====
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


