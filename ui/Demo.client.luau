-- LocalScript inside a ScreenGui with a sibling ModuleScript named Interface.
local gui=script.Parent
gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets
gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
local UI=require(gui:WaitForChild("Interface"))
local data={
    coins=340, health=86, maxHealth=100, message="Démo locale • Aucun achat réel",
    items={
        {id="bag",label="Sac de récolte",price=120},
        {id="boots",label="Bottes de neige",price=240},
        {id="lamp",label="Lanterne",owned=true,equipped=true},
        {id="map",label="Carte",owned=true},
    },
    goals={{label="Explorer la vallée",done=2,total=5,hint="Rejoins le pont au nord."},
           {label="Récolter des fruits",done=4,total=8,hint="Cherche les arbres à fruits mûrs."}}
}
local controller
controller=UI.mount(gui,data,function(action,id)
    if action=="inspect" then
        data.message="Aperçu uniquement • Aucun débit"
    elseif action=="equip" then
        for _,item in ipairs(data.items) do
            item.equipped=item.owned and item.id==id
        end
        data.message="Équipé dans la démo locale"
    end
    controller.update(data)
end,"Forest")
