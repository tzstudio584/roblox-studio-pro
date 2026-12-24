-- ModuleScript. Local UI only. Feed it confirmed state from your game.
local UI = {}
local themes = {
    Forest = {0x112C27, 0x21483C, 0xF5FFF1, 0xFFD66B, 0x98E9AF, 12},
    Frost = {0x132339, 0x233E5D, 0xF0F9FF, 0x91E1FF, 0xB4C7FF, 8},
    Voxel = {0x201D22, 0x38333A, 0xFFF3DC, 0xFFA678, 0xE2CE9A, 2},
}
function UI.layout(w, h)
    local compact = w < 520 or h < 360
    local pad = compact and 8 or 16
    local width = math.min(464, math.max(0, w - 2*pad))
    return {compact=compact, pad=pad, width=width,
        height=math.min(516, math.max(0, h - 2*pad)),
        hud=math.min(352, math.max(0,w - 2*pad - 88))}
end

function UI.mount(gui, initial, onAction, theme)
    local service = game:GetService("GuiService")
    local state = initial
    local style = themes[theme] and theme or "Forest"
    local palette, paint = {}, {}
    local function create(kind, parent, props)
        local o = Instance.new(kind)
        for k,v in pairs(props) do o[k] = v end
        o.Parent = parent
        return o
    end
    local root = create("Frame", gui, {Name="ProUI",Size=UDim2.fromScale(1,1),
        BackgroundTransparency=1,BorderSizePixel=0})
    local function color(o, key, slot)
        o[key] = palette[slot]
        table.insert(paint, {o,key,slot})
    end
    local function updateTheme()
        local spec = themes[style]
        for i=1,5 do palette[i] = Color3.fromRGB(
            math.floor(spec[i]/65536), math.floor(spec[i]/256)%256, spec[i]%256) end
        palette[6] = UDim.new(0,spec[6])
        for _,v in ipairs(paint) do v[1][v[2]] = palette[v[3]] end
    end
    updateTheme()
    local function round(o)
        color(create("UICorner",o,{}),"CornerRadius",6)
    end
    local function box(parent,name,slot)
        local o = create("Frame",parent,{Name=name,BorderSizePixel=0})
        color(o,"BackgroundColor3",slot)
        round(o)
        return o
    end
    local function text(parent,name,caption,button,accent)
        local o = create(button and "TextButton" or "TextLabel",parent,{
            Name=name, Text=caption, TextWrapped=true, TextScaled=true,
            Font=Enum.Font.GothamBold, BorderSizePixel=0,
            BackgroundTransparency=button and 0 or 1})
        create("UITextSizeConstraint",o,{MinTextSize=12,MaxTextSize=18})
        color(o,"TextColor3",accent and 1 or 3)
        if button then
            color(o,"BackgroundColor3",accent and 4 or 2)
            round(o)
        end
        return o
    end
    local function place(o,x,y,w,h)
        o.Position=UDim2.fromOffset(x,y)
        o.Size=UDim2.fromOffset(w,h)
    end
    local hud=box(root,"Status",1)
    local info=text(hud,"Wallet","")
    local track=box(hud,"HealthTrack",2)
    local meter=box(track,"Health",5)
    local menu=text(root,"Menu","MENU",true,true)
    local modal=create("TextButton",root,{Name="Backdrop",Text="",Visible=false,
        Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(5,9,16),
        BackgroundTransparency=0.25,AutoButtonColor=false,Selectable=false,Modal=true})
    local panel=box(modal,"Panel",1)
    panel.AnchorPoint=Vector2.new(0.5,0.5)
    panel.Position=UDim2.fromScale(0.5,0.5)
    local title=text(panel,"Title","")
    local close=text(panel,"Close","Fermer",true)
    local list=create("ScrollingFrame",panel,{Name="Actions",BorderSizePixel=0,
        BackgroundTransparency=1,ScrollBarThickness=4,CanvasSize=UDim2.fromOffset(0,0),
        AutomaticCanvasSize=Enum.AutomaticSize.Y,ScrollingDirection=Enum.ScrollingDirection.Y})
    create("UIListLayout",list,{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder})
    local notice=text(panel,"Feedback","")
    local page="Menu"
    local fixed=#paint
    local rows={}
    local alive=true
    local function resize()
        local v=root.AbsoluteSize
        local l=UI.layout(v.X,v.Y)
        local p=l.pad
        place(hud,p,p,l.hud,54)
        place(info,8,4,math.max(0,l.hud-16),28)
        place(track,10,37,math.max(0,l.hud-20),8)
        place(menu,v.X-p-80,p,80,54)
        panel.Size=UDim2.fromOffset(l.width,l.height)
        place(title,12,8,math.max(0,l.width-120),44)
        place(close,l.width-98,8,86,44)
        place(list,12,64,math.max(0,l.width-24),math.max(0,l.height-120))
        place(notice,12,l.height-50,math.max(0,l.width-24),44)
    end
    root:GetPropertyChangedSignal("AbsoluteSize"):Connect(resize)
    resize()
    local render
    local function row(label,callback,accent)
        local n=#rows+1
        local o=text(list,"Action"..n,label,true,accent)
        o.Size=UDim2.new(1,-8,0,56)
        o.LayoutOrder=n
        o.Activated:Connect(callback)
        rows[n]=o
    end
    local function go(name)
        page=name
        list.CanvasPosition=Vector2.new(0,0)
        render()
    end
    local function changeStyle()
        style=({Forest="Frost",Frost="Voxel",Voxel="Forest"})[style]
        updateTheme()
        render()
    end
    render=function()
        local max=math.max(1,state.maxHealth or 100)
        local health=math.max(0,math.min(max,state.health or max))
        info.Text=string.format("%d PV   /   %d pièces",math.floor(health),math.floor(state.coins or 0))
        meter.Size=UDim2.fromScale(health/max,1)
        if not modal.Visible then return end
        local focus=service.SelectedObject
        local selected=focus and table.find(rows,focus)
        for _,o in ipairs(rows) do o:Destroy() end
        rows={}
        for i=#paint,fixed+1,-1 do paint[i]=nil end
        close.Text=page=="Menu" and "Fermer" or "Retour"
        title.Text=page
        notice.Text=state.message or ""
        if page=="Menu" then
            for _,label in ipairs({"Boutique","Inventaire","Objectifs","Réglages"}) do
                row(label,function() go(label) end,label=="Boutique")
            end
        elseif page=="Réglages" then
            row("Style  /  "..style,changeStyle,true)
        elseif page=="Objectifs" then
            for _,goal in ipairs(state.goals or {}) do
                row(goal.label.."   "..goal.done.." / "..goal.total,function()
                    notice.Text=goal.hint or "Continue ta progression."
                end)
            end
        else
            for _,item in ipairs(state.items or {}) do
                if page=="Boutique" and not item.owned then
                    row(item.label.."   /   "..item.price.." pièces",function()
                        onAction("inspect",item.id)
                    end,true)
                elseif page=="Inventaire" and item.owned then
                    row(item.label..(item.equipped and "   /   Équipé" or "   /   Équiper"),function()
                        if not item.equipped then onAction("equip",item.id) end
                    end,item.equipped)
                end
            end
        end
        if #rows==0 then notice.Text="Aucun élément disponible." end
        if focus then service.SelectedObject=rows[selected or 1] or close end
    end
    menu.Activated:Connect(function()
        local focused=service.SelectedObject==menu
        menu.Visible=false
        hud.Visible=false
        modal.Visible=true
        go("Menu")
        if focused then service.SelectedObject=rows[1] or close end
    end)
    close.Activated:Connect(function()
        if page~="Menu" then go("Menu") return end
        local focused=service.SelectedObject~=nil
        modal.Visible=false
        hud.Visible=true
        menu.Visible=true
        if focused then service.SelectedObject=menu end
    end)
    render()
    return {
        update=function(nextState)
            if alive then state=nextState render() end
        end,
        destroy=function()
            if alive then alive=false root:Destroy() end
        end
    }
end
return UI
