-- ==== refmenu_67D800.lua ====
!function(e){if("undefined"!=typeof WlNlScoreboard&&WlNlScoreboard&&WlNlScoreboard.reset)try{WlNlScoreboard.reset()}catch(e){}var r={o:88,w:100,money:!1,equip:0,players:{},cursor:0,root:null,force:!0,rows:{},revealed:{},boxes:[],handlers:[],said:{}},t=[["marginLeft","0px"],["marginRight","2px"],["height","18px"],["verticalAlign","center"],["transitionProperty","opacity"],["transitionDuration","0.1s"],["transitionTimingFunction","ease-in-out"]];function n(e){return!!e&&"function"==typeof e.IsValid&&e.IsValid()}function a(e,t){r.said[e]||(r.said[e]=!0,$.Msg("[neverwin] scoreboard | "+t))}function l(e,r){try{return e.FindChildrenWithClassTraverse(r)||[]}catch(e){return[]}}function i(e){for(var r=e;n(r);r=r.GetParent())if("string"==typeof r.id&&r.id.indexOf("EndOfMatch")>=0)return!0;return!1}function o(){if(n(r.root))return r.root;var e=$.GetContextPanel();if(!n(e))return null;for(var t=null,o=null,s=l(e,"sb-main"),d=0;d<s.length&&!t;++d)if(!i(s[d])){for(var c=null,u=s[d];n(u)&&u!==e;u=u.GetParent())if(c=u,"CSGOScoreboard"===u.paneltype){t=u;break}o||(o=c)}return!t&&o&&(t=o,a("spare","no CSGOScoreboard above .sb-main, using "+o.paneltype+" #"+o.id)),t?(r.root=t,r.rows={},r.force=!0,a("root:"+t.id,"root "+t.paneltype+" #"+t.id),t):null}function s(p,width){if (!n(p)) return;if (!p.BHasClass("nl-scoreboard-width")) p.AddClass("nl-scoreboard-width");var st=p.style;if (st.width!==width) st.width=width;}function d(f){var q=o();if (!q || !f && !r.force && r.layoutOpacity===r.o && r.layoutWidth===r.w) return;r.layoutOpacity=r.o;r.layoutWidth=r.w;r.force=false;var ms=l(q,"sb-main");var color=r.o===88 ? null : "rgba(0,0,0,"+(Math.floor(255*r.o/100)/255).toFixed(4)+")";for(var i=0;i<ms.length;++i){var p=ms[i];if (!n(p)) continue;var k=p.BHasClass("nl-scoreboard-color");if (color===null){if(k){p.style.backgroundColor=null;p.RemoveClass("nl-scoreboard-color")}}else{if(!k)p.AddClass("nl-scoreboard-color");var st=p.style;if(st.backgroundColor!==color)st.backgroundColor=color;}}if (r.w===100){var wide=l(q,"nl-scoreboard-width");for(var i=0;i<wide.length;++i){var p=wide[i];if(n(p)){p.style.width=null;p.RemoveClass("nl-scoreboard-width")}}return;}var extra=960*(r.w-100)/100;var rw=(830+extra).toFixed(2)+"px",hw=(770+extra).toFixed(2)+"px",mw=(860+extra).toFixed(2)+"px";var rows=l(q,"sb-row"),high=l(q,"highlight-row"),meta=l(q,"meta-row");for(var i=0;i<rows.length;++i)s(rows[i],rw);for(var i=0;i<high.length;++i)s(high[i],hw);for(var i=0;i<meta.length;++i)s(meta[i],mw);s(q.FindChildTraverse("id-sb-players-table__labels-row__inner"),hw);}function c(e,t,a){var l=t.FindChildTraverse("label");if(n(l)){var i=r.revealed[e];i&&i.label===l&&n(i.label)||(r.revealed[e]={label:l,hidden:l.BHasClass("hidden")}),l.SetHasClass("hidden",!1),l.SetDialogVariableInt("stat_d_money",a)}}function u(){for(var e in r.revealed){var t=r.revealed[e];t&&n(t.label)&&t.label.SetHasClass("hidden",t.hidden)}r.revealed={}}function f(e){for(var r=[],t=e.Children()||[],a=0;a<t.length;++a){var l=t[a];n(l)&&!l.wlGone&&"string"==typeof l.id&&"nvl_"===l.id.substr(0,4)&&r.push(l)}return r}function h(e,r,n){var a=$.CreatePanel("Image",e,"nvl_"+r);a.SetAttributeInt("data-weapon",n),a.style.width=/^(flashbang|hegrenade|smokegrenade|molotov|incgrenade|decoy|c4|defuser|kevlar|armor|armor_helmet)$/.test(r)?"18px":/^(ssg08|awp|scar20|g3sg1)$/.test(r)?"46px":"28px","function"==typeof a.SetImage&&a.SetImage("s2r://panorama/images/icons/equipment/"+r+".vsvg"),"function"==typeof a.SetScaling&&a.SetScaling("stretch-to-fit-preserve-aspect");for(var l=0;l<t.length;++l)a.style[t[l][0]]=t[l][1];return a}function v(e,t){var a=function(e){var t=e.FindChildTraverse("nl_weapons");if(n(t)&&!t.wlGone)return r.boxes.indexOf(t)<0&&(r.boxes=b(r.boxes,t)),t;(t=$.CreatePanel("Panel",e,"nl_weapons")).style.height="100%",t.style.width="fit-children",t.style.verticalAlign="center",t.style.flowChildren="right",t.style.textAlign="right",t.style.horizontalAlign="right";var a=e.FindChildTraverse("id-sb-name__musickit");return n(a)&&e.MoveChildAfter(t,a),r.boxes=b(r.boxes,t),t}(e),l=t.e||[];if(a.wlEquipmentTeam!==t.ct||!function(e,r){if(!e||e.length!==r.length)return!1;for(var t=0;t<r.length;t++){if(!Array.isArray(r[t])||e[t].length!==r[t].length)return!1;for(var n=0;n<r[t].length;n++)if("object"==typeof r[t][n]&&null!==r[t][n]||e[t][n]!==r[t][n])return!1}return!0}(a.wlEquipmentItems,l)){var i,o=f(a),s={},d={},c={};for(i=0;i<l.length;++i)d[l[i][2]]=l[i][3],c["nvl_"+l[i][0]]=!0;for(i=0;i<o.length;++i)c[o[i].id]?s[o[i].id]=o[i]:(o[i].wlGone=!0,o[i].DeleteAsync(0));for(i=0;i<l.length;++i){var u="nvl_"+l[i][0],v=s[u];v||(v=h(a,l[i][0],l[i][2]),s[u]=v);var p=l[i][1]?"rgba(255,255,255,1)":"rgba(128,128,128,1)";"1"!==v.wlOpacity&&(v.style.opacity="1",v.wlOpacity="1"),v.wlWash!==p&&(v.style.washColor=p,v.wlWash=p)}!function(e,r){for(var t=f(e),n=0;n<t.length;++n)t[n].wlOrder=n;t.sort(function(e,t){var n=r[e.GetAttributeInt("data-weapon",0)],a=r[t.GetAttributeInt("data-weapon",0)];return void 0===n&&(n=8),void 0===a&&(a=8),n!==a?n-a:e.wlOrder-t.wlOrder});for(var a=1;a<t.length;++a)e.MoveChildAfter(t[a],t[a-1])}(a,d),a.wlEquipmentTeam=t.ct,a.wlEquipmentItems=function(e){for(var r=[],t=0;t<e.length;t++)r.push(Array.isArray(e[t])?e[t].slice():e[t]);return r}(l)}}function p(e){var t=r.rows[e],a=t?t.row:null,l=n(a)?a.FindChildTraverse("nl_weapons"):null;n(l)&&(l.wlGone=!0,l.DeleteAsync(0));var i=r.revealed[e];i&&n(i.label)&&i.label.SetHasClass("hidden",i.hidden),delete r.revealed[e],delete r.rows[e],r.boxes=r.boxes.filter(function(e){return e!==l&&n(e)&&!e.wlGone})}function g(){for(var e in r.rows){var t=r.rows[e]?r.rows[e].row:null,a=n(t)?t.FindChildTraverse("nl_weapons"):null;n(a)&&r.boxes.indexOf(a)<0&&r.boxes.push(a)}for(var l=0;l<r.boxes.length;++l)n(r.boxes[l])&&r.boxes[l].DeleteAsync(0);r.boxes=[]}var y={ids:{},rows:{},until:0,panels:[],alive:!0,enabled:!0,assetReady:!1};function b(e,r){return e.length>=64&&(e=e.filter(function(e){return n(e)&&!e.wlGone})),e.push(r),e}function localPeerXuid(){if(y.local)return y.local;try{var e=String(GameStateAPI.GetLocalPlayerXuid());if(/^\d{17}$/.test(e))return y.local=e,e}catch(e){}return""}function w(badge) {
    if (!n(badge)) return;
    if (n(badge.wlStatus)) {
        badge.wlStatus.style.opacity = badge.wlStatusOpacity;
        if (badge.wlInline) badge.wlStatus.style.visibility = badge.wlStatusVisibility;
    }
    badge.wlStatus = null;
    badge.wlInline = false;
    for (var i = 0; i < (badge.wlEquipment || []).length; ++i) {
        var item = badge.wlEquipment[i];
        if (n(item.panel)) item.panel.style.visibility = item.visibility;
    }
    badge.wlEquipment = [];
}
function setPeerEquipment(row, badge) {
    ["nvl_c4", "nvl_defuser"].forEach(function(id) {
        var panel = row.FindChildTraverse(id);
        if (!n(panel)) return;
        var saved = badge.wlEquipment || (badge.wlEquipment = []);
        if (!saved.some(function(item) { return item.panel === panel; }))
            saved.push({panel: panel, visibility: panel.style.visibility || null});
        if (panel.style.visibility !== "collapse") panel.style.visibility = "collapse";
    });
}
function m(row, xuid) {
    if (!n(row)) return;
    var badge = row.wlPeerBadge;
    var local = localPeerXuid();
    var show = y.enabled && ((local && xuid === local) || (Date.now() < y.until && y.ids[xuid] === true));
    var status = row.FindChildTraverse("id-sb-status");
    if (!show || !n(status)) {
        if (n(badge)) { badge.visible = false; w(badge); }
        return;
    }

    var slotParent = status.GetParent();
    var inline = n(slotParent) && typeof slotParent.MoveChildBefore === "function";
    if (!inline) slotParent = row;
    if (n(badge) && badge.GetParent() !== slotParent) {
        w(badge);
        badge.DeleteAsync(0);
        badge = null;
    }
    if (!n(badge)) {
        badge = $.CreatePanel("Panel", slotParent, "nightless_peer");
        badge.style.width = "17px";
        badge.style.height = "17px";
        badge.style.verticalAlign = "center";
        badge.style.marginRight = "3px";
        badge.style.backgroundColor = "#0c1321";
        badge.style.borderRadius = "4px";
        badge.hittest = false;
        if (!inline) {
            badge.style.ignoreParentFlow = "true";
            badge.style.horizontalAlign = "left";
            badge.style.marginLeft = "5px";
            badge.style.zIndex = 10;
        }
        var label = $.CreatePanel("Label", badge, "nightless_badge");
        label.text = "NL";
        label.hittest = false;
        label.style.horizontalAlign = "center";
        label.style.verticalAlign = "center";
        label.style.fontFamily = "Arial";
        label.style.fontSize = "10px";
        label.style.fontWeight = "bold";
        badge.wlLabel = label;
        badge.wlRow = row;
        y.panels = b(y.panels, badge);
        row.wlPeerBadge = badge;
    }

    if (badge.wlStatus !== status) {
        w(badge);
        badge.wlStatus = status;
        badge.wlStatusOpacity = status.style.opacity || null;
        badge.wlStatusVisibility = status.style.visibility || null;
        badge.wlInline = inline;
        if (inline) slotParent.MoveChildBefore(badge, status);
    }

    var team = "";
    try { team = GameStateAPI.GetPlayerTeamName(xuid); } catch (error) {}
    var color = team === "CT" ? "#acd4f6" : team === "TERRORIST" ? "#f0cf80" : "#ccd6e3";
    if (badge.wlLabel.style.color !== color) badge.wlLabel.style.color = color;
    if (status.style.opacity !== "0") status.style.opacity = "0";
    if (inline && status.style.visibility !== "collapse") status.style.visibility = "collapse";
    badge.wlXuid = xuid;
    if (badge.visible !== true) badge.visible = true;
    setPeerEquipment(row, badge);
}
function clearExpiredPeerBadges() {
    var local = localPeerXuid();
    var expired = Date.now() >= y.until;
    for (var i = 0; i < y.panels.length; ++i) {
        var badge = y.panels[i];
        if (!n(badge) || !badge.visible) continue;
        if (badge.wlXuid !== local && (expired || !y.ids[badge.wlXuid])) {
            badge.visible = false;
            w(badge);
        }
    }
}
function S(e){var t=r.players[e];if(t&&t.v){var i=o();if(i){var s=function(e,t,a){var l=r.rows[e];if(l&&l.x===t&&n(l.row))return l.row;delete r.rows[e];var i=a.FindChildTraverse("player-"+t);return n(i)?(r.rows[e]={x:t,row:i},i):null}(e,t.x,i);if(s){for(var d=l(s,"spectator-hidden"),u=!1,f=!1,h=0;h<d.length;++h){var g=d[h];n(g)&&(r.money&&"money"===g.GetAttributeString("data-stat","")?(u=!0,t.m>=0&&c(e,g,t.m)):r.equip>0&&"id-sb-name__nameicons"===g.id&&(f=!0,v(g,t)))}if(r.money&&!u){var y=function(e){var r=[],t=[];try{t=e.FindChildrenWithAttributeTraverse("data-stat")||[]}catch(e){t=[]}for(var a=0;a<t.length;++a)n(t[a])&&"money"===t[a].GetAttributeString("data-stat","")&&r.push(t[a]);return r}(s);y.length&&a("money","money cell is not .spectator-hidden, found by data-stat");for(var b=0;b<y.length;++b)t.m>=0&&c(e,y[b],t.m)}if(r.equip>0&&!f){var w=s.FindChildTraverse("id-sb-name__nameicons");n(w)&&(a("icons","id-sb-name__nameicons is not .spectator-hidden, found by id"),v(w,t))}m(s,t.x)}}}else p(e)}function x(e,r){return function(){try{r()}catch(r){a("err:"+e+":"+r,e+": "+r)}}}function C(e){var t=r.players[e];return!!t&&!!t.x}var _=x("job",function(){if(o()){S(r.cursor),d(!1);for(var e=r.cursor+1;e<64&&!C(e);)++e;r.cursor=e>63?0:e}}),A=x("open",function(){if(o()){for(var e=0;e<64;++e)C(e)&&S(e);d(!0)}});function F(){for(var e=0;e<r.handlers.length;++e)try{$.UnregisterForUnhandledEvent(r.handlers[e][0],r.handlers[e][1])}catch(e){}r.handlers=[]}function pr(root,id){if(y.root!==root){y.root=root;y.rows={}}var key="player-"+id,row=y.rows[id];if(n(row)&&row.id===key)for(var p=row;n(p);p=p.GetParent())if(p===root)return row;return y.rows[id]=root.FindChildTraverse(key)}function pt(){y.pending=false;if(!y.alive||!y.enabled)return;clearExpiredPeerBadges();try{var root=o();if(n(root)){var id=localPeerXuid();if(id)m(pr(root,id),id);for(var p in y.ids)m(pr(root,p),p)}}catch(e){}ps()}function ps(){if(y.alive&&y.enabled&&!y.pending){y.pending=true;y.timer=$.Schedule(2,pt)}}var G={presenceEnabled:function(e){y.enabled=!!e;if(e)ps();else{if(y.pending&&y.timer!=null&&$.CancelScheduled)try{$.CancelScheduled(y.timer);y.pending=false}catch(e){}y.ids={},y.rows={},y.input=null,y.until=0;for(var r=0;r<y.panels.length;r++)n(y.panels[r])&&(y.panels[r].visible=!1,w(y.panels[r]))}},presenceAssetReady:function(){y.assetReady=!0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&n(y.panels[e].wlImage)&&!y.panels[e].wlImage.wlLoaded&&y.panels[e].wlImage.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg")},presence:function(e){var N=Math.min(e.length,64),old=y.input,i=0;if(old&&old.length===N)while(i<N&&e[i]===old[i])i++;if(!old||old.length!==N||i!==N){y.input=e.slice(0,N);var ids={};for(i=0;i<N;i++)if(/^\d{17}$/.test(e[i]))ids[e[i]]=true;for(var key in y.rows)if(!ids[key]&&key!==y.local)delete y.rows[key];y.ids=ids}y.until=Date.now()+3e4;if(!y.enabled)return;clearExpiredPeerBadges();var root=o();if(n(root))for(var id in y.ids)m(pr(root,id),id)},gen:e,cfg:function(e,t,n,l){try{if(r.o===e&&r.w===t&&r.money===!!n&&r.equip===l)return;var i=r.money,o=r.equip;r.o=e,r.w=t,r.money=!!n,r.equip=l,i&&!r.money&&u(),o>0&&r.equip<=0&&g(),r.force=!0,d(!0)}catch(e){a("err:cfg:"+e,"cfg: "+e)}},data:function(e){for(var t=0;t<e.length;++t){var n=e[t],a=n[0];if(n[1]){var l=r.players[a];l&&l.x!==n[1]&&p(a),l||(r.players[a]=l={}),l.x=n[1],l.v=1===n[2],l.m=n.length>3?n[3]:-1,l.ct=n.length>4&&1===n[4],l.e=n.length>5?n[5]:null,S(a)}else p(a),delete r.players[a]}},reset:function(){!function(){y.alive=!1,y.local="",y.ids={},y.rows={},y.until=0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&(w(y.panels[e]),y.panels[e].DeleteAsync(0));y.panels=[]}(),F();try{r.o=88,r.w=100,d(!0),u(),g()}catch(e){}r.players={},r.rows={},r.root=null}};try{r.handlers.push(["Scoreboard_UpdateJob",$.RegisterForUnhandledEvent("Scoreboard_UpdateJob",_)]),r.handlers.push(["OnOpenScoreboard",$.RegisterForUnhandledEvent("OnOpenScoreboard",A)]),WlNlScoreboard=G}catch(r){return F(),void $.Msg("[neverwin] scoreboard | define #"+e+" failed: "+r)}pt();var I=$.GetContextPanel();$.Msg("[neverwin] scoreboard | defined #"+e+" on "+(n(I)?I.paneltype+" #"+I.id:"no context panel"))}(

-- ==== refmenu_681000.lua ====
!function(e){if("undefined"!=typeof WlNlScoreboard&&WlNlScoreboard&&WlNlScoreboard.reset)try{WlNlScoreboard.reset()}catch(e){}var r={o:88,w:100,money:!1,equip:0,players:{},cursor:0,root:null,force:!0,rows:{},revealed:{},boxes:[],handlers:[],said:{}},t=[["marginLeft","0px"],["marginRight","2px"],["height","18px"],["verticalAlign","center"],["transitionProperty","opacity"],["transitionDuration","0.1s"],["transitionTimingFunction","ease-in-out"]];function n(e){return!!e&&"function"==typeof e.IsValid&&e.IsValid()}function a(e,t){r.said[e]||(r.said[e]=!0,$.Msg("[neverwin] scoreboard | "+t))}function l(e,r){try{return e.FindChildrenWithClassTraverse(r)||[]}catch(e){return[]}}function i(e){for(var r=e;n(r);r=r.GetParent())if("string"==typeof r.id&&r.id.indexOf("EndOfMatch")>=0)return!0;return!1}function o(){if(n(r.root))return r.root;var e=$.GetContextPanel();if(!n(e))return null;for(var t=null,o=null,s=l(e,"sb-main"),d=0;d<s.length&&!t;++d)if(!i(s[d])){for(var c=null,u=s[d];n(u)&&u!==e;u=u.GetParent())if(c=u,"CSGOScoreboard"===u.paneltype){t=u;break}o||(o=c)}return!t&&o&&(t=o,a("spare","no CSGOScoreboard above .sb-main, using "+o.paneltype+" #"+o.id)),t?(r.root=t,r.rows={},r.force=!0,a("root:"+t.id,"root "+t.paneltype+" #"+t.id),t):null}function s(p,width){if (!n(p)) return;if (!p.BHasClass("nl-scoreboard-width")) p.AddClass("nl-scoreboard-width");var st=p.style;if (st.width!==width) st.width=width;}function d(f){var q=o();if (!q || !f && !r.force && r.layoutOpacity===r.o && r.layoutWidth===r.w) return;r.layoutOpacity=r.o;r.layoutWidth=r.w;r.force=false;var ms=l(q,"sb-main");var color=r.o===88 ? null : "rgba(0,0,0,"+(Math.floor(255*r.o/100)/255).toFixed(4)+")";for(var i=0;i<ms.length;++i){var p=ms[i];if (!n(p)) continue;var k=p.BHasClass("nl-scoreboard-color");if (color===null){if(k){p.style.backgroundColor=null;p.RemoveClass("nl-scoreboard-color")}}else{if(!k)p.AddClass("nl-scoreboard-color");var st=p.style;if(st.backgroundColor!==color)st.backgroundColor=color;}}if (r.w===100){var wide=l(q,"nl-scoreboard-width");for(var i=0;i<wide.length;++i){var p=wide[i];if(n(p)){p.style.width=null;p.RemoveClass("nl-scoreboard-width")}}return;}var extra=960*(r.w-100)/100;var rw=(830+extra).toFixed(2)+"px",hw=(770+extra).toFixed(2)+"px",mw=(860+extra).toFixed(2)+"px";var rows=l(q,"sb-row"),high=l(q,"highlight-row"),meta=l(q,"meta-row");for(var i=0;i<rows.length;++i)s(rows[i],rw);for(var i=0;i<high.length;++i)s(high[i],hw);for(var i=0;i<meta.length;++i)s(meta[i],mw);s(q.FindChildTraverse("id-sb-players-table__labels-row__inner"),hw);}function c(e,t,a){var l=t.FindChildTraverse("label");if(n(l)){var i=r.revealed[e];i&&i.label===l&&n(i.label)||(r.revealed[e]={label:l,hidden:l.BHasClass("hidden")}),l.SetHasClass("hidden",!1),l.SetDialogVariableInt("stat_d_money",a)}}function u(){for(var e in r.revealed){var t=r.revealed[e];t&&n(t.label)&&t.label.SetHasClass("hidden",t.hidden)}r.revealed={}}function f(e){for(var r=[],t=e.Children()||[],a=0;a<t.length;++a){var l=t[a];n(l)&&!l.wlGone&&"string"==typeof l.id&&"nvl_"===l.id.substr(0,4)&&r.push(l)}return r}function h(e,r,n){var a=$.CreatePanel("Image",e,"nvl_"+r);a.SetAttributeInt("data-weapon",n),a.style.width=/^(flashbang|hegrenade|smokegrenade|molotov|incgrenade|decoy|c4|defuser|kevlar|armor|armor_helmet)$/.test(r)?"18px":/^(ssg08|awp|scar20|g3sg1)$/.test(r)?"46px":"28px","function"==typeof a.SetImage&&a.SetImage("s2r://panorama/images/icons/equipment/"+r+".vsvg"),"function"==typeof a.SetScaling&&a.SetScaling("stretch-to-fit-preserve-aspect");for(var l=0;l<t.length;++l)a.style[t[l][0]]=t[l][1];return a}function v(e,t){var a=function(e){var t=e.FindChildTraverse("nl_weapons");if(n(t)&&!t.wlGone)return r.boxes.indexOf(t)<0&&(r.boxes=b(r.boxes,t)),t;(t=$.CreatePanel("Panel",e,"nl_weapons")).style.height="100%",t.style.width="fit-children",t.style.verticalAlign="center",t.style.flowChildren="right",t.style.textAlign="right",t.style.horizontalAlign="right";var a=e.FindChildTraverse("id-sb-name__musickit");return n(a)&&e.MoveChildAfter(t,a),r.boxes=b(r.boxes,t),t}(e),l=t.e||[];if(a.wlEquipmentTeam!==t.ct||!function(e,r){if(!e||e.length!==r.length)return!1;for(var t=0;t<r.length;t++){if(!Array.isArray(r[t])||e[t].length!==r[t].length)return!1;for(var n=0;n<r[t].length;n++)if("object"==typeof r[t][n]&&null!==r[t][n]||e[t][n]!==r[t][n])return!1}return!0}(a.wlEquipmentItems,l)){var i,o=f(a),s={},d={},c={};for(i=0;i<l.length;++i)d[l[i][2]]=l[i][3],c["nvl_"+l[i][0]]=!0;for(i=0;i<o.length;++i)c[o[i].id]?s[o[i].id]=o[i]:(o[i].wlGone=!0,o[i].DeleteAsync(0));for(i=0;i<l.length;++i){var u="nvl_"+l[i][0],v=s[u];v||(v=h(a,l[i][0],l[i][2]),s[u]=v);var p=l[i][1]?"rgba(255,255,255,1)":"rgba(128,128,128,1)";"1"!==v.wlOpacity&&(v.style.opacity="1",v.wlOpacity="1"),v.wlWash!==p&&(v.style.washColor=p,v.wlWash=p)}!function(e,r){for(var t=f(e),n=0;n<t.length;++n)t[n].wlOrder=n;t.sort(function(e,t){var n=r[e.GetAttributeInt("data-weapon",0)],a=r[t.GetAttributeInt("data-weapon",0)];return void 0===n&&(n=8),void 0===a&&(a=8),n!==a?n-a:e.wlOrder-t.wlOrder});for(var a=1;a<t.length;++a)e.MoveChildAfter(t[a],t[a-1])}(a,d),a.wlEquipmentTeam=t.ct,a.wlEquipmentItems=function(e){for(var r=[],t=0;t<e.length;t++)r.push(Array.isArray(e[t])?e[t].slice():e[t]);return r}(l)}}function p(e){var t=r.rows[e],a=t?t.row:null,l=n(a)?a.FindChildTraverse("nl_weapons"):null;n(l)&&(l.wlGone=!0,l.DeleteAsync(0));var i=r.revealed[e];i&&n(i.label)&&i.label.SetHasClass("hidden",i.hidden),delete r.revealed[e],delete r.rows[e],r.boxes=r.boxes.filter(function(e){return e!==l&&n(e)&&!e.wlGone})}function g(){for(var e in r.rows){var t=r.rows[e]?r.rows[e].row:null,a=n(t)?t.FindChildTraverse("nl_weapons"):null;n(a)&&r.boxes.indexOf(a)<0&&r.boxes.push(a)}for(var l=0;l<r.boxes.length;++l)n(r.boxes[l])&&r.boxes[l].DeleteAsync(0);r.boxes=[]}var y={ids:{},rows:{},until:0,panels:[],alive:!0,enabled:!0,assetReady:!1};function b(e,r){return e.length>=64&&(e=e.filter(function(e){return n(e)&&!e.wlGone})),e.push(r),e}function localPeerXuid(){if(y.local)return y.local;try{var e=String(GameStateAPI.GetLocalPlayerXuid());if(/^\d{17}$/.test(e))return y.local=e,e}catch(e){}return""}function w(badge) {
    if (!n(badge)) return;
    if (n(badge.wlStatus)) {
        badge.wlStatus.style.opacity = badge.wlStatusOpacity;
        if (badge.wlInline) badge.wlStatus.style.visibility = badge.wlStatusVisibility;
    }
    for (var j = 0; j < (badge.wlStatusChildren || []).length; ++j) {
        var child = badge.wlStatusChildren[j];
        if (n(child.panel)) child.panel.style.opacity = child.opacity;
    }
    badge.wlStatusChildren = [];
    badge.wlStatus = null;
    badge.wlInline = false;
    for (var i = 0; i < (badge.wlEquipment || []).length; ++i) {
        var item = badge.wlEquipment[i];
        if (n(item.panel)) item.panel.style.visibility = item.visibility;
    }
    badge.wlEquipment = [];
}
function setPeerEquipment(row, badge) {
    ["nvl_c4", "nvl_defuser"].forEach(function(id) {
        var panel = row.FindChildTraverse(id);
        if (!n(panel)) return;
        var saved = badge.wlEquipment || (badge.wlEquipment = []);
        if (!saved.some(function(item) { return item.panel === panel; }))
            saved.push({panel: panel, visibility: panel.style.visibility || null});
        if (panel.style.visibility !== "collapse") panel.style.visibility = "collapse";
    });
}
function m(row, xuid) {
    if (!n(row)) return;
    var badge = row.wlPeerBadge;
    var local = localPeerXuid();
    var show = y.enabled && ((local && xuid === local) || (Date.now() < y.until && y.ids[xuid] === true));
    var status = row.FindChildTraverse("id-sb-status");
    if (!n(status) && typeof row.FindChildrenWithAttributeTraverse === "function") {
        var stats = row.FindChildrenWithAttributeTraverse("data-stat") || [];
        for (var i = 0; i < stats.length; ++i) {
            if (n(stats[i]) && stats[i].GetAttributeString("data-stat", "") === "status") {
                status = stats[i];
                break;
            }
        }
    }
    if (!show) {
        if (n(badge)) { badge.visible = false; w(badge); }
        return;
    }

    // Keep the native status cell and its row background in the layout.
    var inline = n(status);
    var slotParent = inline ? status : row;
    if (n(badge) && badge.GetParent() !== slotParent) {
        w(badge);
        badge.DeleteAsync(0);
        badge = null;
    }
    if (!n(badge)) {
        badge = $.CreatePanel("Panel", slotParent, "nightless_peer");
        badge.style.width = "18px";
        badge.style.height = "16px";
        badge.style.verticalAlign = "center";
        badge.style.marginLeft = inline ? "0px" : "5px";
        badge.style.marginRight = "0px";
        badge.style.backgroundColor = "#0c1321";
        badge.style.borderRadius = "3px";
        badge.hittest = false;
        badge.style.ignoreParentFlow = "true";
        badge.style.horizontalAlign = inline ? "center" : "left";
        badge.style.zIndex = 10;
        var label = $.CreatePanel("Label", badge, "nightless_badge");
        label.text = "NL";
        label.hittest = false;
        label.style.horizontalAlign = "center";
        label.style.verticalAlign = "center";
        label.style.fontFamily = "Arial";
        label.style.width = "100%";
        label.style.textAlign = "center";
        label.style.margin = "0px";
        label.style.fontSize = "11px";
        label.style.lineHeight = "13px";
        label.style.fontWeight = "normal";
        badge.wlLabel = label;
        badge.wlRow = row;
        y.panels = b(y.panels, badge);
        row.wlPeerBadge = badge;
    }

    if (n(status) && badge.wlStatus !== status) {
        w(badge);
        badge.wlStatus = status;
        badge.wlStatusOpacity = status.style.opacity || null;
        badge.wlStatusVisibility = status.style.visibility || null;
        badge.wlInline = inline;

    }

    var team = "";
    try { team = GameStateAPI.GetPlayerTeamName(xuid); } catch (error) {}
    var color = team === "CT" ? "#acd4f6" : team === "TERRORIST" ? "#f0cf80" : "#ccd6e3";
    if (badge.wlLabel.style.color !== color) {
        badge.wlLabel.style.color = color;
    }
    if (n(status)) {
        var kids = typeof status.Children === "function" ? status.Children() : status.children || [];
        var saved = badge.wlStatusChildren || (badge.wlStatusChildren = []);
        for (var k = 0; k < kids.length; ++k) {
            var child = kids[k];
            if (!n(child) || child === badge) continue;
            if (!saved.some(function(item) { return item.panel === child; }))
                saved.push({panel: child, opacity: child.style.opacity || null});
            if (child.style.opacity !== "0") child.style.opacity = "0";
        }
    }
    badge.wlXuid = xuid;
    if (badge.visible !== true) badge.visible = true;
    setPeerEquipment(row, badge);
}
function clearExpiredPeerBadges() {
    var local = localPeerXuid();
    var expired = Date.now() >= y.until;
    for (var i = 0; i < y.panels.length; ++i) {
        var badge = y.panels[i];
        if (!n(badge) || !badge.visible) continue;
        if (badge.wlXuid !== local && (expired || !y.ids[badge.wlXuid])) {
            badge.visible = false;
            w(badge);
        }
    }
}
function S(e){var t=r.players[e];if(t&&t.v){var i=o();if(i){var s=function(e,t,a){var l=r.rows[e];if(l&&l.x===t&&n(l.row))return l.row;delete r.rows[e];var i=a.FindChildTraverse("player-"+t);return n(i)?(r.rows[e]={x:t,row:i},i):null}(e,t.x,i);if(s){for(var d=l(s,"spectator-hidden"),u=!1,f=!1,h=0;h<d.length;++h){var g=d[h];n(g)&&(r.money&&"money"===g.GetAttributeString("data-stat","")?(u=!0,t.m>=0&&c(e,g,t.m)):r.equip>0&&"id-sb-name__nameicons"===g.id&&(f=!0,v(g,t)))}if(r.money&&!u){var y=function(e){var r=[],t=[];try{t=e.FindChildrenWithAttributeTraverse("data-stat")||[]}catch(e){t=[]}for(var a=0;a<t.length;++a)n(t[a])&&"money"===t[a].GetAttributeString("data-stat","")&&r.push(t[a]);return r}(s);y.length&&a("money","money cell is not .spectator-hidden, found by data-stat");for(var b=0;b<y.length;++b)t.m>=0&&c(e,y[b],t.m)}if(r.equip>0&&!f){var w=s.FindChildTraverse("id-sb-name__nameicons");n(w)&&(a("icons","id-sb-name__nameicons is not .spectator-hidden, found by id"),v(w,t))}m(s,t.x)}}}else p(e)}function x(e,r){return function(){try{r()}catch(r){a("err:"+e+":"+r,e+": "+r)}}}function C(e){var t=r.players[e];return!!t&&!!t.x}var _=x("job",function(){if(o()){S(r.cursor),d(!1);for(var e=r.cursor+1;e<64&&!C(e);)++e;r.cursor=e>63?0:e}}),A=x("open",function(){if(o()){for(var e=0;e<64;++e)C(e)&&S(e);d(!0)}});function F(){for(var e=0;e<r.handlers.length;++e)try{$.UnregisterForUnhandledEvent(r.handlers[e][0],r.handlers[e][1])}catch(e){}r.handlers=[]}function pr(root,id){if(y.root!==root){y.root=root;y.rows={}}var key="player-"+id,row=y.rows[id];if(n(row)&&row.id===key)for(var p=row;n(p);p=p.GetParent())if(p===root)return row;return y.rows[id]=root.FindChildTraverse(key)}function pt(){y.pending=false;if(!y.alive||!y.enabled)return;clearExpiredPeerBadges();try{var root=o();if(n(root)){var id=localPeerXuid();if(id)m(pr(root,id),id);for(var p in y.ids)m(pr(root,p),p)}}catch(e){}ps()}function ps(){if(y.alive&&y.enabled&&!y.pending){y.pending=true;y.timer=$.Schedule(2,pt)}}var G={presenceEnabled:function(e){y.enabled=!!e;if(e)ps();else{if(y.pending&&y.timer!=null&&$.CancelScheduled)try{$.CancelScheduled(y.timer);y.pending=false}catch(e){}y.ids={},y.rows={},y.input=null,y.until=0;for(var r=0;r<y.panels.length;r++)n(y.panels[r])&&(y.panels[r].visible=!1,w(y.panels[r]))}},presenceAssetReady:function(){y.assetReady=!0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&n(y.panels[e].wlImage)&&!y.panels[e].wlImage.wlLoaded&&y.panels[e].wlImage.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg")},presence:function(e){var N=Math.min(e.length,64),old=y.input,i=0;if(old&&old.length===N)while(i<N&&e[i]===old[i])i++;if(!old||old.length!==N||i!==N){y.input=e.slice(0,N);var ids={};for(i=0;i<N;i++)if(/^\d{17}$/.test(e[i]))ids[e[i]]=true;for(var key in y.rows)if(!ids[key]&&key!==y.local)delete y.rows[key];y.ids=ids}y.until=Date.now()+3e4;if(!y.enabled)return;clearExpiredPeerBadges();var root=o();if(n(root))for(var id in y.ids)m(pr(root,id),id)},gen:e,cfg:function(e,t,n,l){try{if(r.o===e&&r.w===t&&r.money===!!n&&r.equip===l)return;var i=r.money,o=r.equip;r.o=e,r.w=t,r.money=!!n,r.equip=l,i&&!r.money&&u(),o>0&&r.equip<=0&&g(),r.force=!0,d(!0)}catch(e){a("err:cfg:"+e,"cfg: "+e)}},data:function(e){for(var t=0;t<e.length;++t){var n=e[t],a=n[0];if(n[1]){var l=r.players[a];l&&l.x!==n[1]&&p(a),l||(r.players[a]=l={}),l.x=n[1],l.v=1===n[2],l.m=n.length>3?n[3]:-1,l.ct=n.length>4&&1===n[4],l.e=n.length>5?n[5]:null,S(a)}else p(a),delete r.players[a]}},reset:function(){!function(){y.alive=!1,y.local="",y.ids={},y.rows={},y.until=0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&(w(y.panels[e]),y.panels[e].DeleteAsync(0));y.panels=[]}(),F();try{r.o=88,r.w=100,d(!0),u(),g()}catch(e){}r.players={},r.rows={},r.root=null}};try{r.handlers.push(["Scoreboard_UpdateJob",$.RegisterForUnhandledEvent("Scoreboard_UpdateJob",_)]),r.handlers.push(["OnOpenScoreboard",$.RegisterForUnhandledEvent("OnOpenScoreboard",A)]),WlNlScoreboard=G}catch(r){return F(),void $.Msg("[neverwin] scoreboard | define #"+e+" failed: "+r)}pt();var I=$.GetContextPanel();$.Msg("[neverwin] scoreboard | defined #"+e+" on "+(n(I)?I.paneltype+" #"+I.id:"no context panel"))}(

-- ==== refmenu_684E00.lua ====
!function(e){if("undefined"!=typeof WlNlScoreboard&&WlNlScoreboard&&WlNlScoreboard.reset)try{WlNlScoreboard.reset()}catch(e){}var r={o:88,w:100,money:!1,equip:0,players:{},cursor:0,root:null,force:!0,rows:{},revealed:{},boxes:[],handlers:[],said:{}},t=[["marginLeft","0px"],["marginRight","2px"],["height","18px"],["verticalAlign","center"],["transitionProperty","opacity"],["transitionDuration","0.1s"],["transitionTimingFunction","ease-in-out"]];function n(e){return!!e&&"function"==typeof e.IsValid&&e.IsValid()}function a(e,t){r.said[e]||(r.said[e]=!0,$.Msg("[neverwin] scoreboard | "+t))}function l(e,r){try{return e.FindChildrenWithClassTraverse(r)||[]}catch(e){return[]}}function i(e){for(var r=e;n(r);r=r.GetParent())if("string"==typeof r.id&&r.id.indexOf("EndOfMatch")>=0)return!0;return!1}function o(){if(n(r.root))return r.root;var e=$.GetContextPanel();if(!n(e))return null;for(var t=null,o=null,s=l(e,"sb-main"),d=0;d<s.length&&!t;++d)if(!i(s[d])){for(var c=null,u=s[d];n(u)&&u!==e;u=u.GetParent())if(c=u,"CSGOScoreboard"===u.paneltype){t=u;break}o||(o=c)}return!t&&o&&(t=o,a("spare","no CSGOScoreboard above .sb-main, using "+o.paneltype+" #"+o.id)),t?(r.root=t,r.rows={},r.force=!0,a("root:"+t.id,"root "+t.paneltype+" #"+t.id),t):null}function s(p,width){if (!n(p)) return;if (!p.BHasClass("nl-scoreboard-width")) p.AddClass("nl-scoreboard-width");var st=p.style;if (st.width!==width) st.width=width;}function d(f){var q=o();if (!q || !f && !r.force && r.layoutOpacity===r.o && r.layoutWidth===r.w) return;r.layoutOpacity=r.o;r.layoutWidth=r.w;r.force=false;var ms=l(q,"sb-main");var color=r.o===88 ? null : "rgba(0,0,0,"+(Math.floor(255*r.o/100)/255).toFixed(4)+")";for(var i=0;i<ms.length;++i){var p=ms[i];if (!n(p)) continue;var k=p.BHasClass("nl-scoreboard-color");if (color===null){if(k){p.style.backgroundColor=null;p.RemoveClass("nl-scoreboard-color")}}else{if(!k)p.AddClass("nl-scoreboard-color");var st=p.style;if(st.backgroundColor!==color)st.backgroundColor=color;}}if (r.w===100){var wide=l(q,"nl-scoreboard-width");for(var i=0;i<wide.length;++i){var p=wide[i];if(n(p)){p.style.width=null;p.RemoveClass("nl-scoreboard-width")}}return;}var extra=960*(r.w-100)/100;var rw=(830+extra).toFixed(2)+"px",hw=(770+extra).toFixed(2)+"px",mw=(860+extra).toFixed(2)+"px";var rows=l(q,"sb-row"),high=l(q,"highlight-row"),meta=l(q,"meta-row");for(var i=0;i<rows.length;++i)s(rows[i],rw);for(var i=0;i<high.length;++i)s(high[i],hw);for(var i=0;i<meta.length;++i)s(meta[i],mw);s(q.FindChildTraverse("id-sb-players-table__labels-row__inner"),hw);}function c(e,t,a){var l=t.FindChildTraverse("label");if(n(l)){var i=r.revealed[e];i&&i.label===l&&n(i.label)||(r.revealed[e]={label:l,hidden:l.BHasClass("hidden")}),l.SetHasClass("hidden",!1),l.SetDialogVariableInt("stat_d_money",a)}}function u(){for(var e in r.revealed){var t=r.revealed[e];t&&n(t.label)&&t.label.SetHasClass("hidden",t.hidden)}r.revealed={}}function f(e){for(var r=[],t=e.Children()||[],a=0;a<t.length;++a){var l=t[a];n(l)&&!l.wlGone&&"string"==typeof l.id&&"nvl_"===l.id.substr(0,4)&&r.push(l)}return r}function h(e,r,n){var a=$.CreatePanel("Image",e,"nvl_"+r);a.SetAttributeInt("data-weapon",n),a.style.width=/^(flashbang|hegrenade|smokegrenade|molotov|incgrenade|decoy|c4|defuser|kevlar|armor|armor_helmet)$/.test(r)?"18px":/^(ssg08|awp|scar20|g3sg1)$/.test(r)?"46px":"28px","function"==typeof a.SetImage&&a.SetImage("s2r://panorama/images/icons/equipment/"+r+".vsvg"),"function"==typeof a.SetScaling&&a.SetScaling("stretch-to-fit-preserve-aspect");for(var l=0;l<t.length;++l)a.style[t[l][0]]=t[l][1];return a}function v(e,t){var a=function(e){var t=e.FindChildTraverse("nl_weapons");if(n(t)&&!t.wlGone)return r.boxes.indexOf(t)<0&&(r.boxes=b(r.boxes,t)),t;(t=$.CreatePanel("Panel",e,"nl_weapons")).style.height="100%",t.style.width="fit-children",t.style.verticalAlign="center",t.style.flowChildren="right",t.style.textAlign="right",t.style.horizontalAlign="right";var a=e.FindChildTraverse("id-sb-name__musickit");return n(a)&&e.MoveChildAfter(t,a),r.boxes=b(r.boxes,t),t}(e),l=t.e||[];if(a.wlEquipmentTeam!==t.ct||!function(e,r){if(!e||e.length!==r.length)return!1;for(var t=0;t<r.length;t++){if(!Array.isArray(r[t])||e[t].length!==r[t].length)return!1;for(var n=0;n<r[t].length;n++)if("object"==typeof r[t][n]&&null!==r[t][n]||e[t][n]!==r[t][n])return!1}return!0}(a.wlEquipmentItems,l)){var i,o=f(a),s={},d={},c={};for(i=0;i<l.length;++i)d[l[i][2]]=l[i][3],c["nvl_"+l[i][0]]=!0;for(i=0;i<o.length;++i)c[o[i].id]?s[o[i].id]=o[i]:(o[i].wlGone=!0,o[i].DeleteAsync(0));for(i=0;i<l.length;++i){var u="nvl_"+l[i][0],v=s[u];v||(v=h(a,l[i][0],l[i][2]),s[u]=v);var p=l[i][1]?"rgba(255,255,255,1)":"rgba(128,128,128,1)";"1"!==v.wlOpacity&&(v.style.opacity="1",v.wlOpacity="1"),v.wlWash!==p&&(v.style.washColor=p,v.wlWash=p)}!function(e,r){for(var t=f(e),n=0;n<t.length;++n)t[n].wlOrder=n;t.sort(function(e,t){var n=r[e.GetAttributeInt("data-weapon",0)],a=r[t.GetAttributeInt("data-weapon",0)];return void 0===n&&(n=8),void 0===a&&(a=8),n!==a?n-a:e.wlOrder-t.wlOrder});for(var a=1;a<t.length;++a)e.MoveChildAfter(t[a],t[a-1])}(a,d),a.wlEquipmentTeam=t.ct,a.wlEquipmentItems=function(e){for(var r=[],t=0;t<e.length;t++)r.push(Array.isArray(e[t])?e[t].slice():e[t]);return r}(l)}}function p(e){var t=r.rows[e],a=t?t.row:null,l=n(a)?a.FindChildTraverse("nl_weapons"):null;n(l)&&(l.wlGone=!0,l.DeleteAsync(0));var i=r.revealed[e];i&&n(i.label)&&i.label.SetHasClass("hidden",i.hidden),delete r.revealed[e],delete r.rows[e],r.boxes=r.boxes.filter(function(e){return e!==l&&n(e)&&!e.wlGone})}function g(){for(var e in r.rows){var t=r.rows[e]?r.rows[e].row:null,a=n(t)?t.FindChildTraverse("nl_weapons"):null;n(a)&&r.boxes.indexOf(a)<0&&r.boxes.push(a)}for(var l=0;l<r.boxes.length;++l)n(r.boxes[l])&&r.boxes[l].DeleteAsync(0);r.boxes=[]}var y={ids:{},rows:{},until:0,panels:[],alive:!0,enabled:!0,assetReady:!1};function b(e,r){return e.length>=64&&(e=e.filter(function(e){return n(e)&&!e.wlGone})),e.push(r),e}function localPeerXuid(){if(y.local)return y.local;try{var e=String(GameStateAPI.GetLocalPlayerXuid());if(/^\d{17}$/.test(e))return y.local=e,e}catch(e){}return""}function w(badge) {
    if (!n(badge)) return;
    if (n(badge.wlStatus)) {
        badge.wlStatus.style.opacity = badge.wlStatusOpacity;
        if (badge.wlInline) badge.wlStatus.style.visibility = badge.wlStatusVisibility;
    }
    for (var j = 0; j < (badge.wlStatusChildren || []).length; ++j) {
        var child = badge.wlStatusChildren[j];
        if (n(child.panel)) child.panel.style.opacity = child.opacity;
    }
    badge.wlStatusChildren = [];
    badge.wlStatus = null;
    badge.wlInline = false;
    for (var i = 0; i < (badge.wlEquipment || []).length; ++i) {
        var item = badge.wlEquipment[i];
        if (n(item.panel)) item.panel.style.visibility = item.visibility;
    }
    badge.wlEquipment = [];
}
function setPeerEquipment(row, badge) {
    ["nvl_c4", "nvl_defuser"].forEach(function(id) {
        var panel = row.FindChildTraverse(id);
        if (!n(panel)) return;
        var saved = badge.wlEquipment || (badge.wlEquipment = []);
        if (!saved.some(function(item) { return item.panel === panel; }))
            saved.push({panel: panel, visibility: panel.style.visibility || null});
        if (panel.style.visibility !== "collapse") panel.style.visibility = "collapse";
    });
}
function m(row, xuid) {
    if (!n(row)) return;
    var badge = row.wlPeerBadge;
    var local = localPeerXuid();
    var show = y.enabled && ((local && xuid === local) || (Date.now() < y.until && y.ids[xuid] === true));
    var status = row.FindChildTraverse("id-sb-status");
    if (!n(status) && typeof row.FindChildrenWithAttributeTraverse === "function") {
        var stats = row.FindChildrenWithAttributeTraverse("data-stat") || [];
        for (var i = 0; i < stats.length; ++i) {
            if (n(stats[i]) && stats[i].GetAttributeString("data-stat", "") === "status") {
                status = stats[i];
                break;
            }
        }
    }
    if (!show) {
        if (n(badge)) { badge.visible = false; w(badge); }
        return;
    }

    // Keep the native status cell and its row background in the layout.
    var inline = n(status);
    var slotParent = inline ? status : row;
    if (n(badge) && badge.GetParent() !== slotParent) {
        w(badge);
        badge.DeleteAsync(0);
        badge = null;
    }
    if (!n(badge)) {
        badge = $.CreatePanel("Panel", slotParent, "nightless_peer");
        badge.style.width = "18px";
        badge.style.height = "18px";
        badge.style.verticalAlign = "center";
        badge.style.marginLeft = inline ? "0px" : "5px";
        badge.style.marginRight = "0px";
        badge.style.backgroundColor = "#050c16";
        badge.style.borderRadius = "3px";
        badge.hittest = false;
        badge.style.ignoreParentFlow = "true";
        badge.style.horizontalAlign = inline ? "center" : "left";
        badge.style.zIndex = 10;
        var label = $.CreatePanel("Image", badge, "nightless_badge");
        label.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg");
        if (label.SetScaling) label.SetScaling("stretch-to-fit-preserve-aspect");
        label.hittest = false;
        label.style.horizontalAlign = "center";
        label.style.verticalAlign = "center";
        label.style.width = "18px";
        label.style.height = "18px";
        label.style.margin = "0px";
        badge.wlLabel = label;
        badge.wlImage = label;
        badge.wlRow = row;
        y.panels = b(y.panels, badge);
        row.wlPeerBadge = badge;
    }

    if (n(status) && badge.wlStatus !== status) {
        w(badge);
        badge.wlStatus = status;
        badge.wlStatusOpacity = status.style.opacity || null;
        badge.wlStatusVisibility = status.style.visibility || null;
        badge.wlInline = inline;

    }

    var team = "";
    try { team = GameStateAPI.GetPlayerTeamName(xuid); } catch (error) {}
    badge.wlLabel.style.washColor = "#ffffff";
    if (n(status)) {
        var kids = typeof status.Children === "function" ? status.Children() : status.children || [];
        var saved = badge.wlStatusChildren || (badge.wlStatusChildren = []);
        for (var k = 0; k < kids.length; ++k) {
            var child = kids[k];
            if (!n(child) || child === badge) continue;
            if (!saved.some(function(item) { return item.panel === child; }))
                saved.push({panel: child, opacity: child.style.opacity || null});
            if (child.style.opacity !== "0") child.style.opacity = "0";
        }
    }
    badge.wlXuid = xuid;
    if (badge.visible !== true) badge.visible = true;
    setPeerEquipment(row, badge);
}
function clearExpiredPeerBadges() {
    var local = localPeerXuid();
    var expired = Date.now() >= y.until;
    for (var i = 0; i < y.panels.length; ++i) {
        var badge = y.panels[i];
        if (!n(badge) || !badge.visible) continue;
        if (badge.wlXuid !== local && (expired || !y.ids[badge.wlXuid])) {
            badge.visible = false;
            w(badge);
        }
    }
}
function S(e){var t=r.players[e];if(t&&t.v){var i=o();if(i){var s=function(e,t,a){var l=r.rows[e];if(l&&l.x===t&&n(l.row))return l.row;delete r.rows[e];var i=a.FindChildTraverse("player-"+t);return n(i)?(r.rows[e]={x:t,row:i},i):null}(e,t.x,i);if(s){for(var d=l(s,"spectator-hidden"),u=!1,f=!1,h=0;h<d.length;++h){var g=d[h];n(g)&&(r.money&&"money"===g.GetAttributeString("data-stat","")?(u=!0,t.m>=0&&c(e,g,t.m)):r.equip>0&&"id-sb-name__nameicons"===g.id&&(f=!0,v(g,t)))}if(r.money&&!u){var y=function(e){var r=[],t=[];try{t=e.FindChildrenWithAttributeTraverse("data-stat")||[]}catch(e){t=[]}for(var a=0;a<t.length;++a)n(t[a])&&"money"===t[a].GetAttributeString("data-stat","")&&r.push(t[a]);return r}(s);y.length&&a("money","money cell is not .spectator-hidden, found by data-stat");for(var b=0;b<y.length;++b)t.m>=0&&c(e,y[b],t.m)}if(r.equip>0&&!f){var w=s.FindChildTraverse("id-sb-name__nameicons");n(w)&&(a("icons","id-sb-name__nameicons is not .spectator-hidden, found by id"),v(w,t))}m(s,t.x)}}}else p(e)}function x(e,r){return function(){try{r()}catch(r){a("err:"+e+":"+r,e+": "+r)}}}function C(e){var t=r.players[e];return!!t&&!!t.x}var _=x("job",function(){if(o()){S(r.cursor),d(!1);for(var e=r.cursor+1;e<64&&!C(e);)++e;r.cursor=e>63?0:e}}),A=x("open",function(){if(o()){for(var e=0;e<64;++e)C(e)&&S(e);d(!0)}});function F(){for(var e=0;e<r.handlers.length;++e)try{$.UnregisterForUnhandledEvent(r.handlers[e][0],r.handlers[e][1])}catch(e){}r.handlers=[]}function pr(root,id){if(y.root!==root){y.root=root;y.rows={}}var key="player-"+id,row=y.rows[id];if(n(row)&&row.id===key)for(var p=row;n(p);p=p.GetParent())if(p===root)return row;return y.rows[id]=root.FindChildTraverse(key)}function pt(){y.pending=false;if(!y.alive||!y.enabled)return;clearExpiredPeerBadges();try{var root=o();if(n(root)){var id=localPeerXuid();if(id)m(pr(root,id),id);for(var p in y.ids)m(pr(root,p),p)}}catch(e){}ps()}function ps(){if(y.alive&&y.enabled&&!y.pending){y.pending=true;y.timer=$.Schedule(2,pt)}}var G={presenceEnabled:function(e){y.enabled=!!e;if(e)ps();else{if(y.pending&&y.timer!=null&&$.CancelScheduled)try{$.CancelScheduled(y.timer);y.pending=false}catch(e){}y.ids={},y.rows={},y.input=null,y.until=0;for(var r=0;r<y.panels.length;r++)n(y.panels[r])&&(y.panels[r].visible=!1,w(y.panels[r]))}},presenceAssetReady:function(){y.assetReady=!0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&n(y.panels[e].wlImage)&&!y.panels[e].wlImage.wlLoaded&&y.panels[e].wlImage.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg")},presence:function(e){var N=Math.min(e.length,64),old=y.input,i=0;if(old&&old.length===N)while(i<N&&e[i]===old[i])i++;if(!old||old.length!==N||i!==N){y.input=e.slice(0,N);var ids={};for(i=0;i<N;i++)if(/^\d{17}$/.test(e[i]))ids[e[i]]=true;for(var key in y.rows)if(!ids[key]&&key!==y.local)delete y.rows[key];y.ids=ids}y.until=Date.now()+3e4;if(!y.enabled)return;clearExpiredPeerBadges();var root=o();if(n(root))for(var id in y.ids)m(pr(root,id),id)},gen:e,cfg:function(e,t,n,l){try{if(r.o===e&&r.w===t&&r.money===!!n&&r.equip===l)return;var i=r.money,o=r.equip;r.o=e,r.w=t,r.money=!!n,r.equip=l,i&&!r.money&&u(),o>0&&r.equip<=0&&g(),r.force=!0,d(!0)}catch(e){a("err:cfg:"+e,"cfg: "+e)}},data:function(e){for(var t=0;t<e.length;++t){var n=e[t],a=n[0];if(n[1]){var l=r.players[a];l&&l.x!==n[1]&&p(a),l||(r.players[a]=l={}),l.x=n[1],l.v=1===n[2],l.m=n.length>3?n[3]:-1,l.ct=n.length>4&&1===n[4],l.e=n.length>5?n[5]:null,S(a)}else p(a),delete r.players[a]}},reset:function(){!function(){y.alive=!1,y.local="",y.ids={},y.rows={},y.until=0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&(w(y.panels[e]),y.panels[e].DeleteAsync(0));y.panels=[]}(),F();try{r.o=88,r.w=100,d(!0),u(),g()}catch(e){}r.players={},r.rows={},r.root=null}};try{r.handlers.push(["Scoreboard_UpdateJob",$.RegisterForUnhandledEvent("Scoreboard_UpdateJob",_)]),r.handlers.push(["OnOpenScoreboard",$.RegisterForUnhandledEvent("OnOpenScoreboard",A)]),WlNlScoreboard=G}catch(r){return F(),void $.Msg("[neverwin] scoreboard | define #"+e+" failed: "+r)}pt();var I=$.GetContextPanel();$.Msg("[neverwin] scoreboard | defined #"+e+" on "+(n(I)?I.paneltype+" #"+I.id:"no context panel"))}(

-- ==== refmenu_688A00.lua ====
!function(e){if("undefined"!=typeof WlNlScoreboard&&WlNlScoreboard&&WlNlScoreboard.reset)try{WlNlScoreboard.reset()}catch(e){}var r={o:88,w:100,money:!1,equip:0,players:{},cursor:0,root:null,force:!0,rows:{},revealed:{},boxes:[],handlers:[],said:{}},t=[["marginLeft","0px"],["marginRight","1px"],["height","22px"],["verticalAlign","center"],["transitionProperty","opacity"],["transitionDuration","0.1s"],["transitionTimingFunction","ease-in-out"]];function n(e){return!!e&&"function"==typeof e.IsValid&&e.IsValid()}function a(e,t){r.said[e]||(r.said[e]=!0,$.Msg("[neverwin] scoreboard | "+t))}function l(e,r){try{return e.FindChildrenWithClassTraverse(r)||[]}catch(e){return[]}}function i(e){for(var r=e;n(r);r=r.GetParent())if("string"==typeof r.id&&r.id.indexOf("EndOfMatch")>=0)return!0;return!1}function o(){if(n(r.root))return r.root;if(r.root)dropScoreboardRoot();var e=$.GetContextPanel();if(!n(e))return null;for(var t=null,o=null,s=l(e,"sb-main"),d=0;d<s.length&&!t;++d)if(!i(s[d])){for(var c=null,u=s[d];n(u)&&u!==e;u=u.GetParent())if(c=u,"CSGOScoreboard"===u.paneltype){t=u;break}o||(o=c)}return!t&&o&&(t=o,a("spare","no CSGOScoreboard above .sb-main, using "+o.paneltype+" #"+o.id)),t?(r.root=t,r.rows={},r.force=!0,a("root:"+t.id,"root "+t.paneltype+" #"+t.id),t):null}function s(p,width){if (!n(p)) return;if (!p.BHasClass("nl-scoreboard-width")) p.AddClass("nl-scoreboard-width");var st=p.style;if (st.width!==width) st.width=width;}function d(f){var q=o();if (!q || !f && !r.force && r.layoutOpacity===r.o && r.layoutWidth===r.w) return;r.layoutOpacity=r.o;r.layoutWidth=r.w;r.force=false;var ms=l(q,"sb-main");var color=r.o===88 ? null : "rgba(0,0,0,"+(Math.floor(255*r.o/100)/255).toFixed(4)+")";for(var i=0;i<ms.length;++i){var p=ms[i];if (!n(p)) continue;var k=p.BHasClass("nl-scoreboard-color");if (color===null){if(k){p.style.backgroundColor=null;p.RemoveClass("nl-scoreboard-color")}}else{if(!k)p.AddClass("nl-scoreboard-color");var st=p.style;if(st.backgroundColor!==color)st.backgroundColor=color;}}if (r.w===100){var wide=l(q,"nl-scoreboard-width");for(var i=0;i<wide.length;++i){var p=wide[i];if(n(p)){p.style.width=null;p.RemoveClass("nl-scoreboard-width")}}return;}var extra=960*(r.w-100)/100;var rw=(830+extra).toFixed(2)+"px",hw=(770+extra).toFixed(2)+"px",mw=(860+extra).toFixed(2)+"px";var rows=l(q,"sb-row"),high=l(q,"highlight-row"),meta=l(q,"meta-row");for(var i=0;i<rows.length;++i)s(rows[i],rw);for(var i=0;i<high.length;++i)s(high[i],hw);for(var i=0;i<meta.length;++i)s(meta[i],mw);s(q.FindChildTraverse("id-sb-players-table__labels-row__inner"),hw);}function c(e,t,a){var l=t.FindChildTraverse("label");if(n(l)){var i=r.revealed[e];i&&i.label===l&&n(i.label)||(r.revealed[e]={label:l,hidden:l.BHasClass("hidden")}),l.SetHasClass("hidden",!1),l.SetDialogVariableInt("stat_d_money",a)}}function u(){for(var e in r.revealed){var t=r.revealed[e];t&&n(t.label)&&t.label.SetHasClass("hidden",t.hidden)}r.revealed={}}function f(e){for(var r=[],t=e.Children()||[],a=0;a<t.length;++a){var l=t[a];n(l)&&!l.wlGone&&"string"==typeof l.id&&"nvl_"===l.id.substr(0,4)&&r.push(l)}return r}function h(e,r,n){var a=$.CreatePanel("Image",e,"nvl_"+r);a.SetAttributeInt("data-weapon",n),a.style.width=/^(flashbang|hegrenade|smokegrenade|molotov|incgrenade|decoy|c4|defuser|kevlar|armor|armor_helmet)$/.test(r)?"22px":/^(ak47|m4a1|m4a1_silencer|ssg08|awp|scar20|g3sg1)$/.test(r)?"52px":"34px","function"==typeof a.SetImage&&a.SetImage("s2r://panorama/images/icons/equipment/"+r+".vsvg"),"function"==typeof a.SetScaling&&a.SetScaling("stretch-to-fit-preserve-aspect");for(var l=0;l<t.length;++l)a.style[t[l][0]]=t[l][1];return a}function sameEquipment(e,r){if(!e||e.length!==r.length)return!1;for(var t=0;t<r.length;t++){if(!Array.isArray(r[t])||e[t].length!==r[t].length)return!1;for(var n=0;n<r[t].length;n++)if("object"==typeof r[t][n]&&null!==r[t][n]||e[t][n]!==r[t][n])return!1}return!0}function v(e,t){var a=function(e){var t=e.FindChildTraverse("nl_weapons");if(n(t)&&!t.wlGone)return r.boxes.indexOf(t)<0&&(r.boxes=b(r.boxes,t)),t;(t=$.CreatePanel("Panel",e,"nl_weapons")).style.height="100%",t.style.width="fit-children",t.style.verticalAlign="center",t.style.flowChildren="right",t.style.textAlign="right",t.style.horizontalAlign="right";var a=e.FindChildTraverse("id-sb-name__musickit");return n(a)&&e.MoveChildAfter(t,a),r.boxes=b(r.boxes,t),t}(e),l=t.e||[];if(a.wlEquipmentTeam!==t.ct||!sameEquipment(a.wlEquipmentItems,l)){var i,o=f(a),s={},d={},c={};for(i=0;i<l.length;++i)d[l[i][2]]=l[i][3],c["nvl_"+l[i][0]]=!0;for(i=0;i<o.length;++i)c[o[i].id]?s[o[i].id]=o[i]:(o[i].wlGone=!0,o[i].DeleteAsync(0));for(i=0;i<l.length;++i){var u="nvl_"+l[i][0],v=s[u];v||(v=h(a,l[i][0],l[i][2]),s[u]=v);var p=l[i][1]?"rgba(255,255,255,1)":"rgba(128,128,128,1)";"1"!==v.wlOpacity&&(v.style.opacity="1",v.wlOpacity="1"),v.wlWash!==p&&(v.style.washColor=p,v.wlWash=p)}!function(e,r){for(var t=f(e),n=0;n<t.length;++n)t[n].wlOrder=n;t.sort(function(e,t){var n=r[e.GetAttributeInt("data-weapon",0)],a=r[t.GetAttributeInt("data-weapon",0)];return void 0===n&&(n=8),void 0===a&&(a=8),n!==a?n-a:e.wlOrder-t.wlOrder});for(var a=1;a<t.length;++a)e.MoveChildAfter(t[a],t[a-1])}(a,d),a.wlEquipmentTeam=t.ct,a.wlEquipmentItems=function(e){for(var r=[],t=0;t<e.length;t++)r.push(Array.isArray(e[t])?e[t].slice():e[t]);return r}(l)}}function p(e){var t=r.rows[e],a=t?t.row:null,l=n(a)?a.FindChildTraverse("nl_weapons"):null;n(l)&&(l.wlGone=!0,l.DeleteAsync(0));var i=r.revealed[e];i&&n(i.label)&&i.label.SetHasClass("hidden",i.hidden),delete r.revealed[e],delete r.rows[e];if(l)compactPanels(r.boxes)}function g(){for(var e in r.rows){var t=r.rows[e]?r.rows[e].row:null,a=n(t)?t.FindChildTraverse("nl_weapons"):null;n(a)&&r.boxes.indexOf(a)<0&&r.boxes.push(a)}for(var l=0;l<r.boxes.length;++l)n(r.boxes[l])&&r.boxes[l].DeleteAsync(0);r.boxes=[]}var y={ids:{},rows:{},until:0,panels:[],alive:!0,enabled:!0,assetReady:!1};function compactPanels(items) {
    var write = 0;
    for (var i = 0; i < items.length; ++i)
        if (n(items[i]) && !items[i].wlGone) items[write++] = items[i];
    items.length = write;
}
function b(items, panel) {
    if (items.length >= 64) compactPanels(items);
    items.push(panel);
    return items;
}
function forgetPeerBadge(badge) {
    if (!n(badge) || badge.wlGone) return;
    w(badge);
    var row = badge.wlRow;
    if (n(row) && row.wlPeerBadge === badge) row.wlPeerBadge = null;
    badge.wlRow = null;
    badge.wlGone = true;
    badge.DeleteAsync(0);
}
function dropPeerPanels() {
    for (var i = 0; i < y.panels.length; ++i) forgetPeerBadge(y.panels[i]);
    y.panels.length = 0;
}
function dropScoreboardRoot() {
    u();
    g();
    dropPeerPanels();
    r.root = null;
    r.rows = {};
    r.said = {};
    y.root = null;
    y.rows = {};
}
function rememberPanel(records, panel, field) {
    var write = 0, found = false;
    for (var i = 0; i < records.length; ++i) {
        var entry = records[i];
        if (!n(entry.panel) || entry.panel.wlGone) continue;
        records[write++] = entry;
        if (entry.panel === panel) found = true;
    }
    records.length = write;
    if (!found) {
        var entry = {panel: panel};
        entry[field] = panel.style[field] || null;
        records.push(entry);
    }
}
function localPeerXuid(){if(y.local)return y.local;try{var e=String(GameStateAPI.GetLocalPlayerXuid());if(/^\d{17}$/.test(e))return y.local=e,e}catch(e){}return""}function w(badge) {
    if (!n(badge)) return;
    if (n(badge.wlStatus)) {
        badge.wlStatus.style.opacity = badge.wlStatusOpacity;
        if (badge.wlInline) badge.wlStatus.style.visibility = badge.wlStatusVisibility;
    }
    for (var j = 0; j < (badge.wlStatusChildren || []).length; ++j) {
        var child = badge.wlStatusChildren[j];
        if (n(child.panel)) child.panel.style.opacity = child.opacity;
    }
    badge.wlStatusChildren = [];
    badge.wlStatus = null;
    badge.wlInline = false;
    for (var i = 0; i < (badge.wlEquipment || []).length; ++i) {
        var item = badge.wlEquipment[i];
        if (n(item.panel)) item.panel.style.visibility = item.visibility;
    }
    badge.wlEquipment = [];
}
function setPeerEquipment(row, badge) {
    ["nvl_c4", "nvl_defuser"].forEach(function(id) {
        var panel = row.FindChildTraverse(id);
        if (!n(panel)) return;
        var saved = badge.wlEquipment || (badge.wlEquipment = []);
        rememberPanel(saved, panel, "visibility");
        if (panel.style.visibility !== "collapse") panel.style.visibility = "collapse";
    });
}
function m(row, xuid) {
    if (!n(row)) return;
    var badge = row.wlPeerBadge;
    var local = localPeerXuid();
    var show = y.enabled && ((local && xuid === local) || (Date.now() < y.until && y.ids[xuid] === true));
    var status = row.FindChildTraverse("id-sb-status");
    if (!n(status) && typeof row.FindChildrenWithAttributeTraverse === "function") {
        var stats = row.FindChildrenWithAttributeTraverse("data-stat") || [];
        for (var i = 0; i < stats.length; ++i) {
            if (n(stats[i]) && stats[i].GetAttributeString("data-stat", "") === "status") {
                status = stats[i];
                break;
            }
        }
    }
    if (!show) {
        if (n(badge)) { badge.visible = false; w(badge); }
        return;
    }

    var team = "";
    try { team = GameStateAPI.GetPlayerTeamName(xuid); } catch (error) {}
    var neutral = !n(status) || /^(spec(tators?)?|unassigned)$/i.test(team);
    var inline = n(status) && !neutral;
    var slotParent = inline ? status : row;
    if (n(badge) && (badge.GetParent() !== slotParent || badge.wlNeutral !== neutral)) {
        forgetPeerBadge(badge);
        badge = null;
    }
    if (!n(badge)) {
        badge = $.CreatePanel("Panel", slotParent, "nightless_peer");
        badge.style.width = "18px";
        badge.style.height = "18px";
        badge.style.verticalAlign = "center";
        badge.style.marginLeft = inline ? "0px" : "5px";
        badge.style.marginRight = "0px";
        badge.style.backgroundColor = "#050c16";
        badge.style.borderRadius = "3px";
        badge.hittest = false;
        badge.style.ignoreParentFlow = "true";
        badge.style.horizontalAlign = inline ? "center" : "left";
        badge.style.zIndex = 10;
        var label = $.CreatePanel(neutral ? "Label" : "Image", badge, "nightless_badge");
        label.hittest = false;
        label.style.horizontalAlign = "center";
        label.style.verticalAlign = "center";
        label.style.margin = "0px";
        if (neutral) {
            label.text = "NL";
            label.style.color = "#ffffff";
            label.style.fontSize = "10px";
            label.style.fontWeight = "bold";
        } else {
            label.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg");
            if (label.SetScaling) label.SetScaling("stretch-to-fit-preserve-aspect");
            label.style.width = "18px";
            label.style.height = "18px";
            badge.wlImage = label;
        }
        badge.wlLabel = label;
        badge.wlNeutral = neutral;
        badge.wlRow = row;
        y.panels = b(y.panels, badge);
        row.wlPeerBadge = badge;
    }

    if (inline && badge.wlStatus !== status) {
        w(badge);
        badge.wlStatus = status;
        badge.wlStatusOpacity = status.style.opacity || null;
        badge.wlStatusVisibility = status.style.visibility || null;
        badge.wlInline = inline;

    }

    var tint = team === "CT" ? "#acd4f6" : team === "TERRORIST" ? "#f0cf80" : "#ffffff";
    if (!neutral && badge.wlLabel.style.washColor !== tint) badge.wlLabel.style.washColor = tint;
    if (inline) {
        var kids = typeof status.Children === "function" ? status.Children() : status.children || [];
        var saved = badge.wlStatusChildren || (badge.wlStatusChildren = []);
        for (var k = 0; k < kids.length; ++k) {
            var child = kids[k];
            if (!n(child) || child === badge) continue;
            rememberPanel(saved, child, "opacity");
            if (child.style.opacity !== "0") child.style.opacity = "0";
        }
    }
    badge.wlXuid = xuid;
    if (badge.visible !== true) badge.visible = true;
    if (inline) setPeerEquipment(row, badge);
}
function clearExpiredPeerBadges() {
    var local = localPeerXuid();
    var expired = Date.now() >= y.until;
    for (var i = 0; i < y.panels.length; ++i) {
        var badge = y.panels[i];
        if (!n(badge) || !badge.visible) continue;
        if (badge.wlXuid !== local && (expired || !y.ids[badge.wlXuid])) {
            badge.visible = false;
            w(badge);
        }
    }
}
function S(e){var t=r.players[e];if(t&&t.v){var i=o();if(i){var s=function(e,t,a){var l=r.rows[e];if(l&&l.x===t&&n(l.row))return l.row;delete r.rows[e];var i=a.FindChildTraverse("player-"+t);return n(i)?(r.rows[e]={x:t,row:i},i):null}(e,t.x,i);if(s){for(var d=r.money||r.equip>0?l(s,"spectator-hidden"):[],u=!1,f=!1,h=0;h<d.length;++h){var g=d[h];n(g)&&(r.money&&"money"===g.GetAttributeString("data-stat","")?(u=!0,t.m>=0&&c(e,g,t.m)):r.equip>0&&"id-sb-name__nameicons"===g.id&&(f=!0,v(g,t)))}if(r.money&&!u){var y=function(e){var r=[],t=[];try{t=e.FindChildrenWithAttributeTraverse("data-stat")||[]}catch(e){t=[]}for(var a=0;a<t.length;++a)n(t[a])&&"money"===t[a].GetAttributeString("data-stat","")&&r.push(t[a]);return r}(s);y.length&&a("money","money cell is not .spectator-hidden, found by data-stat");for(var b=0;b<y.length;++b)t.m>=0&&c(e,y[b],t.m)}if(r.equip>0&&!f){var w=s.FindChildTraverse("id-sb-name__nameicons");n(w)&&(a("icons","id-sb-name__nameicons is not .spectator-hidden, found by id"),v(w,t))}m(s,t.x)}}}else p(e)}function x(e,r){return function(){try{r()}catch(r){a("err:"+e+":"+r,e+": "+r)}}}function C(e){var t=r.players[e];return!!t&&!!t.x}var _=x("job",function(){if(o()){S(r.cursor),d(!1);for(var e=r.cursor+1;e<64&&!C(e);)++e;r.cursor=e>63?0:e}}),A=x("open",function(){if(o()){for(var e=0;e<64;++e)C(e)&&S(e);d(!0)}});function F(){for(var e=0;e<r.handlers.length;++e)try{$.UnregisterForUnhandledEvent(r.handlers[e][0],r.handlers[e][1])}catch(e){}r.handlers=[]}function pr(root,id){if(y.root!==root){y.root=root;y.rows={}}var key="player-"+id,row=y.rows[id];if(n(row)&&row.id===key)for(var p=row;n(p);p=p.GetParent())if(p===root)return row;return y.rows[id]=root.FindChildTraverse(key)}function pt(){y.pending=false;y.timer=null;if(!y.alive||!y.enabled)return;compactPanels(y.panels);clearExpiredPeerBadges();try{var root=o();if(n(root)){var id=localPeerXuid();if(id)m(pr(root,id),id);for(var p in y.ids)m(pr(root,p),p)}}catch(e){}ps()}function ps(){if(y.alive&&y.enabled&&!y.pending){y.pending=true;y.timer=$.Schedule(2,pt)}}var G={presenceEnabled:function(e){y.enabled=!!e;if(e)ps();else{if(y.pending&&y.timer!=null&&$.CancelScheduled)try{$.CancelScheduled(y.timer);y.pending=false}catch(e){}y.ids={},y.rows={},y.input=null,y.until=0;for(var r=0;r<y.panels.length;r++)n(y.panels[r])&&(y.panels[r].visible=!1,w(y.panels[r]))}},presenceAssetReady:function(){y.assetReady=!0;for(var e=0;e<y.panels.length;e++)n(y.panels[e])&&n(y.panels[e].wlImage)&&!y.panels[e].wlImage.wlLoaded&&y.panels[e].wlImage.SetImage("s2r://panorama/images/nightless_logo_v16.vsvg")},presence:function(e){var N=Math.min(e.length,64),old=y.input,i=0;if(old&&old.length===N)while(i<N&&e[i]===old[i])i++;var same=old&&old.length===N&&i===N,now=Date.now(),current=same&&now<y.until&&n(r.root);if(!same){y.input=e.slice(0,N);var ids={};for(i=0;i<N;i++)if(/^\d{17}$/.test(e[i]))ids[e[i]]=true;for(var key in y.rows)if(!ids[key]&&key!==y.local)delete y.rows[key];y.ids=ids}y.until=now+3e4;if(!y.enabled||current)return;clearExpiredPeerBadges();var root=o();if(n(root))for(var id in y.ids)m(pr(root,id),id)},gen:e,cfg:function(e,t,n,l){try{if(r.o===e&&r.w===t&&r.money===!!n&&r.equip===l)return;var i=r.money,o=r.equip;r.o=e,r.w=t,r.money=!!n,r.equip=l,i&&!r.money&&u(),o>0&&r.equip<=0&&g(),r.force=!0,d(!0)}catch(e){a("err:cfg:"+e,"cfg: "+e)}},data:function(e){for(var t=0;t<e.length;++t){var n=e[t],a=n[0];if(n[1]){var l=r.players[a];l&&l.x!==n[1]&&p(a),l||(r.players[a]=l={}),l.x===n[1]&&l.v===(1===n[2])&&l.m===(n.length>3?n[3]:-1)&&l.ct===(n.length>4&&1===n[4])&&(l.e==null&&n[5]==null||l.e&&n[5]&&sameEquipment(l.e,n[5]))||(l.x=n[1],l.v=1===n[2],l.m=n.length>3?n[3]:-1,l.ct=n.length>4&&1===n[4],l.e=n.length>5?n[5]:null,S(a))}else p(a),delete r.players[a]}},reset:function(){!function(){y.alive=!1,y.local="",y.ids={},y.rows={},y.until=0;if(y.pending&&y.timer!=null&&$.CancelScheduled)try{$.CancelScheduled(y.timer)}catch(e){}y.pending=false;y.timer=null;dropPeerPanels()}(),F();try{r.o=88,r.w=100,d(!0),u(),g()}catch(e){}r.players={},r.rows={},r.root=null}};try{r.handlers.push(["Scoreboard_UpdateJob",$.RegisterForUnhandledEvent("Scoreboard_UpdateJob",_)]),r.handlers.push(["OnOpenScoreboard",$.RegisterForUnhandledEvent("OnOpenScoreboard",A)]),WlNlScoreboard=G}catch(r){return F(),void $.Msg("[neverwin] scoreboard | define #"+e+" failed: "+r)}pt();var I=$.GetContextPanel();$.Msg("[neverwin] scoreboard | defined #"+e+" on "+(n(I)?I.paneltype+" #"+I.id:"no context panel"))}(

