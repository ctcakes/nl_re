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
