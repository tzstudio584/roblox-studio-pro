-- Read-only. Run once in Studio's Command Bar in Edit mode.
-- Output may contain private instance names. Keep it local.
local roots = {"Workspace", "Lighting", "ReplicatedStorage", "ServerStorage", "StarterGui"}
local counts, totals, seen = {}, {objects=0, parts=0, lights=0, emitters=0}, {}
local function flag(code, object, other)
    counts[code] = (counts[code] or 0) + 1
    if counts[code] <= 5 then
        local name = object:GetFullName():gsub("%c", "?"):sub(1, 200)
        local extra = other and (" <> " .. other:GetFullName():gsub("%c", "?"):sub(1, 200)) or ""
        print("[RBX] " .. code .. " " .. name .. extra)
    end
end

local function geometryKey(part)
    local values = {part.CFrame:GetComponents()}
    table.insert(values, part.Size.X)
    table.insert(values, part.Size.Y)
    table.insert(values, part.Size.Z)
    for i, v in ipairs(values) do
        values[i] = string.format("%.5f", math.abs(v) < 0.000005 and 0 or v)
    end
    return table.concat(values, "/")
end

local function inspect(obj, inWorld)
    totals.objects = totals.objects + 1
    if obj:IsA("BasePart") and not obj:IsA("Terrain") then
        totals.parts = totals.parts + 1
        if obj.Material == Enum.Material.Neon then flag("NEON", obj) end
        if obj.Transparency == 1 and obj.CanCollide then flag("INVISIBLE_COLLIDER", obj) end
        if inWorld and obj:IsA("Part") and obj.Shape == Enum.PartType.Block
            and obj.Transparency < 1 and obj.Anchored then
            local key = geometryKey(obj)
            if seen[key] then flag("COINCIDENT_BLOCK", obj, seen[key])
            else seen[key] = obj end
        end
    elseif obj:IsA("Light") and obj.Enabled then
        totals.lights = totals.lights + 1
        if obj.Shadows then flag("SHADOW_LIGHT", obj) end
    elseif obj:IsA("BloomEffect") and obj.Enabled then
        flag("BLOOM", obj)
    elseif obj:IsA("ParticleEmitter") and obj.Enabled then
        totals.emitters = totals.emitters + 1
    elseif obj:IsA("GuiButton") and obj.Visible and obj.Active
        and obj.Size.X.Scale == 0 and obj.Size.Y.Scale == 0
        and obj.AutomaticSize == Enum.AutomaticSize.None
        and math.min(obj.Size.X.Offset, obj.Size.Y.Offset) < 40 then
        flag("SMALL_BUTTON_CANDIDATE", obj)
    end
end

for _, name in ipairs(roots) do
    local root = game:FindFirstChildOfClass(name)
    if root then
        for index, obj in ipairs(root:GetDescendants()) do
            inspect(obj, name == "Workspace")
            if index % 2000 == 0 then task.wait() end
        end
    end
end
print("[RBX] Summary (includes templates)")
for _, key in ipairs({"objects", "parts", "lights", "emitters"}) do print(key, totals[key]) end
local codes = {}
for code in pairs(counts) do table.insert(codes, code) end
table.sort(codes)
for _, code in ipairs(codes) do print(code, counts[code]) end
return counts, totals
