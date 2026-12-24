-- Plain Lua harness. No Roblox installation required. This is not a Studio test.
Enum = {Material={Neon=288}, PartType={Block=1}, AutomaticSize={None=0}}
local function block(x)
    return {class="Part", Material=256, Transparency=0, Anchored=true, Shape=1,
        Size={X=4,Y=1,Z=4}, CFrame={GetComponents=function() return x,0,0,1,0,0,0,1,0,0,0,1 end}}
end
local world = {block(0),block(0),block(8),block(8),block(8),block(16),
    {class="Light", Enabled=true, Shadows=true}, {class="Light", Enabled=false},
    {class="ParticleEmitter", Enabled=true}, {class="BloomEffect", Enabled=true},
    {class="GuiButton", Visible=true, Active=true, AutomaticSize=0,
     Size={X={Scale=0,Offset=32},Y={Scale=0,Offset=64}}}}
world[1].Material = 288
world[4].Transparency, world[4].CanCollide = 1, true
world[5].Anchored = false
world[6].Shape = 2
local data = {Workspace=world,ServerStorage={block(0)}}
game = {}
function game:FindFirstChildOfClass(name)
    if not data[name] then return nil end
    for i, o in ipairs(data[name]) do
        function o:IsA(k) return k == self.class or (k == "BasePart" and self.class == "Part") end
        function o:GetFullName() return name .. "." .. i end
    end
    return {GetDescendants=function() return data[name] end}
end
local issues, totals = dofile("scripts/audit_studio.luau")
assert(totals.parts == 7 and totals.objects == 12 and totals.emitters == 1 and totals.lights == 1)
for _,code in ipairs({"NEON","INVISIBLE_COLLIDER","COINCIDENT_BLOCK","SMALL_BUTTON_CANDIDATE","SHADOW_LIGHT","BLOOM"}) do
    assert(issues[code] == 1,code)
end
data = {Workspace={block(0),block(5)}}
local clean = dofile("scripts/audit_studio.luau")
assert(next(clean) == nil)
print("Studio mock checks passed")
