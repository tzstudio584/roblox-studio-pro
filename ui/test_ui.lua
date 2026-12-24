-- Minimal Lua harness for layout, interactions and disposal. No rendering.
local function vector(x,y) return {X=x,Y=y} end
Vector2={new=vector}
UDim2={fromOffset=vector,fromScale=vector,new=function(...) return {...} end}
UDim={new=vector}
Color3={fromRGB=function(...) return {...} end}
Enum=setmetatable({},{__index=function(_,k)
    return setmetatable({},{__index=function(_,v) return k.."."..v end})
end})
local focus={}
game={GetService=function() return focus end}
table.find=table.find or function(t,v) for i,x in ipairs(t) do if x==v then return i end end end
local function signal()
    return {Connect=function(self,f) self.fire=f end}
end
Instance={new=function(kind)
    local obj={ClassName=kind,AbsoluteSize=vector(360,640),Activated=signal(),resize=signal()}
    function obj:GetPropertyChangedSignal() return self.resize end
    function obj:Destroy() self.Parent[self.Name]=nil self.dead=true end
    return setmetatable(obj,{__newindex=function(self,k,v)
        rawset(self,k,v)
        if k=="Parent" and self.Name then v[self.Name]=self end
    end})
end}
local UI=dofile("ui/Interface.luau")
local gui={}
local state={health=80,coins=50,items={{label="A",price=20,id="one"},
    {label="B",owned=true,id="two"}},goals={{label="C",done=1,total=2,hint="D"}}}
local action,id
local app=UI.mount(gui,state,function(a,b) action,id=a,b end)
local root=gui.ProUI
local panel=root.Backdrop.Panel
local rows=panel.Actions
for _,size in ipairs({{280,240},{320,568},{640,280},{390,844},{844,390},{768,1024},{1920,1080}}) do
    local w,h=size[1],size[2]
    root.AbsoluteSize=vector(w,h)
    root.resize.fire()
    assert(root.Status.Position.X+root.Status.Size.X < root.Menu.Position.X)
    assert(panel.Size.X<=w and panel.Size.Y<=h and rows.Size.Y>=56)
end
assert(root.Status.HealthTrack.Health.Size.X==0.8)
focus.SelectedObject=root.Menu
root.Menu.Activated.fire()
assert(root.Backdrop.Visible and not root.Status.Visible and focus.SelectedObject==rows.Action1)
rows.Action1.Activated.fire()
assert(panel.Title.Text=="Boutique")
rows.Action1.Activated.fire()
assert(action=="inspect" and id=="one" and state.coins==50)
panel.Close.Activated.fire()
rows.Action2.Activated.fire()
rows.Action1.Activated.fire()
assert(action=="equip" and id=="two")
panel.Close.Activated.fire()
rows.Action3.Activated.fire()
rows.Action1.Activated.fire()
assert(panel.Feedback.Text=="D")
panel.Close.Activated.fire()
rows.Action4.Activated.fire()
for _,style in ipairs({"Frost","Voxel","Forest"}) do
    rows.Action1.Activated.fire()
    assert(rows.Action1.Text:find(style))
end
panel.Close.Activated.fire()
panel.Close.Activated.fire()
assert(root.Menu.Visible and focus.SelectedObject==root.Menu)
app.update({health=-10,maxHealth=0})
assert(root.Status.HealthTrack.Health.Size.X==0)
root.Menu.Activated.fire()
rows.Action2.Activated.fire()
assert(panel.Feedback.Text=="Aucun élément disponible." and not rows.Action1)
app.destroy()
app.destroy()
assert(not gui.ProUI)
print("UI mock checks passed")
