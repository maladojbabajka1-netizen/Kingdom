-- Kingdom map generator
-- Place this Script in ServerScriptService and press Play.
-- It builds a complete, compact medieval starter kingdom.

local Workspace = game:GetService("Workspace")
local old = Workspace:FindFirstChild("KingdomMap")
if old then old:Destroy() end

local map = Instance.new("Folder")
map.Name = "KingdomMap"
map.Parent = Workspace

local C = {
	grass = Color3.fromRGB(91, 126, 70),
	grassLight = Color3.fromRGB(112, 145, 81),
	dirt = Color3.fromRGB(116, 87, 58),
	stone = Color3.fromRGB(111, 111, 105),
	stoneDark = Color3.fromRGB(72, 75, 74),
	wood = Color3.fromRGB(105, 68, 42),
	woodDark = Color3.fromRGB(69, 45, 31),
	plaster = Color3.fromRGB(218, 196, 151),
	plasterWhite = Color3.fromRGB(224, 218, 194),
	roof = Color3.fromRGB(104, 49, 39),
	roofBlue = Color3.fromRGB(58, 76, 91),
	gold = Color3.fromRGB(205, 164, 75),
	leaf = Color3.fromRGB(55, 94, 48),
	leaf2 = Color3.fromRGB(75, 112, 55),
	water = Color3.fromRGB(73, 132, 151),
}
local function folder(name, parent)
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = parent or map
	return f
end
local function part(parent, name, size, cf, color, material, shape)
	local p = Instance.new("Part")
	p.Name = name
	p.Size = size
	p.CFrame = cf
	p.Anchored = true
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Color = color
	p.Material = material or Enum.Material.SmoothPlastic
	if shape then p.Shape = shape end
	p.Parent = parent
	return p
end
local function block(parent, name, x, y, z, sx, sy, sz, color, material)
	return part(parent, name, Vector3.new(sx, sy, sz), CFrame.new(x,y,z), color, material)
end
local function roof(parent, name, x, y, z, sx, sz, color, angle)
	local p = part(parent, name, Vector3.new(sx, 1.2, sz), CFrame.new(x,y,z) * CFrame.Angles(0,0,math.rad(angle)), color, Enum.Material.Slate)
	return p
end
local function tree(parent, x, z, scale)
	scale = scale or 1
	block(parent,"Tree trunk",x,3*scale,z,2*scale,6*scale,2*scale,C.wood,Enum.Material.Wood)
	part(parent,"Tree crown",Vector3.new(9,10,9)*scale,CFrame.new(x,9*scale,z),C.leaf,Enum.Material.Grass,Enum.PartType.Ball)
	part(parent,"Tree crown",Vector3.new(7,8,7)*scale,CFrame.new(x+2*scale,12*scale,z+1*scale),C.leaf2,Enum.Material.Grass,Enum.PartType.Ball)
end
local function lamp(parent,x,z)
	block(parent,"Lamp post",x,4,z,0.7,8,0.7,C.woodDark,Enum.Material.Wood)
	block(parent,"Lantern frame",x,8.5,z,2,2,2,C.woodDark,Enum.Material.Wood)
	local glow = block(parent,"Warm lantern",x,8.5,z,1.25,1.25,1.25,Color3.fromRGB(255,205,111),Enum.Material.Neon)
	glow.Transparency = 0.18
	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255,196,112)
	light.Brightness = 1.1
	light.Range = 16
	light.Parent = glow
end
local function house(parent, name, x, z, w, d, wallColor, roofColor)
	local m = folder(name,parent)
	block(m,"Stone foundation",x,1.2,z,w+1,2,d+1,C.stone,Enum.Material.Cobblestone)
	block(m,"House walls",x,5,z,w,7,d,wallColor,Enum.Material.WoodPlanks)
	block(m,"Front door",x,3.8,z-d/2-0.08,3.2,5.2,0.35,C.woodDark,Enum.Material.Wood)
	block(m,"Door handle",x+0.9,4,z-d/2-0.3,0.25,0.25,0.2,C.gold,Enum.Material.Metal)
	for _, side in ipairs({-1,1}) do
		block(m,"Window",x+side*w*0.28,5.5,z-d/2-0.12,2.1,2.3,0.3,C.woodDark,Enum.Material.Wood)
		block(m,"Window glass",x+side*w*0.28,5.5,z-d/2-0.3,1.35,1.55,0.12,C.water,Enum.Material.Glass)
		block(m,"Window crossbar",x+side*w*0.28,5.5,z-d/2-0.4,0.18,2,0.12,C.wood,Enum.Material.Wood)
	end
	roof(m,"Left roof slope",x-w*0.24,9,z,w*0.72,d+2,roofColor,-27)
	roof(m,"Right roof slope",x+w*0.24,9,z,w*0.72,d+2,roofColor,27)
	block(m,"Chimney",x+w*0.28,11,z+1,2,5,2,C.stone,Enum.Material.Brick)
	return m
end
local function tower(parent,x,z)
	local m = folder("Castle tower",parent)
	part(m,"Tower base",Vector3.new(17,25,17),CFrame.new(x,12.5,z),C.stone,Enum.Material.Cobblestone,Enum.PartType.Cylinder)
	part(m,"Tower top",Vector3.new(19,3,19),CFrame.new(x,25,z),C.stoneDark,Enum.Material.Cobblestone,Enum.PartType.Cylinder)
	part(m,"Tower roof",Vector3.new(18,13,18),CFrame.new(x,33,z),C.roofBlue,Enum.Material.Slate,Enum.PartType.Cylinder)
	block(m,"Arrow slit",x,14,z-8.7,1,6,0.4,C.stoneDark,Enum.Material.Slate)
	return m
end

-- Ground and gentle outer landscape
local terrain = folder("Landscape")
block(terrain,"Kingdom meadow",0,-2,0,520,4,520,C.grass,Enum.Material.Grass)
block(terrain,"North meadow rise",-160,2,-170,95,9,85,C.grassLight,Enum.Material.Grass)
block(terrain,"East meadow rise",185,1,-100,75,7,110,C.grassLight,Enum.Material.Grass)
block(terrain,"South meadow rise",150,1,185,100,7,75,C.grassLight,Enum.Material.Grass)

-- Main road: village gate to market to castle
local roads = folder("Roads")
block(roads,"Main dirt road",0,0,80,22,0.35,300,C.dirt,Enum.Material.Ground)
block(roads,"Market crossroad",0,0.08,5,210,0.4,18,C.dirt,Enum.Material.Ground)
block(roads,"Castle approach",0,0.12,-105,28,0.45,100,C.dirt,Enum.Material.Ground)
block(roads,"West lane",-92,0.08,28,100,0.4,12,C.dirt,Enum.Material.Ground)
block(roads,"East lane",92,0.08,30,100,0.4,12,C.dirt,Enum.Material.Ground)

-- Castle grounds and keep
local castle = folder("Royal Castle")
block(castle,"Castle courtyard",0,0.3,-160,150,1,112,Color3.fromRGB(139,133,117),Enum.Material.Cobblestone)
block(castle,"Outer rear wall",0,9,-219,154,18,6,C.stone,Enum.Material.Cobblestone)
block(castle,"Outer left wall",-75,9,-160,6,18,112,C.stone,Enum.Material.Cobblestone)
block(castle,"Outer right wall",75,9,-160,6,18,112,C.stone,Enum.Material.Cobblestone)
for x=-70,70,14 do
	block(castle,"Wall merlon",x,19,-219,5,4,6,C.stoneDark,Enum.Material.Cobblestone)
end
for z=-205,-115,14 do
	block(castle,"Wall merlon",-75,19,z,6,4,5,C.stoneDark,Enum.Material.Cobblestone)
	block(castle,"Wall merlon",75,19,z,6,4,5,C.stoneDark,Enum.Material.Cobblestone)
end
tower(castle,-75,-215)
tower(castle,75,-215)
tower(castle,-75,-105)
tower(castle,75,-105)
-- Gatehouse
block(castle,"Gatehouse",0,12,-105,36,24,12,C.stoneDark,Enum.Material.Cobblestone)
block(castle,"Gate opening",0,7,-98,13,14,0.7,C.woodDark,Enum.Material.Wood)
block(castle,"Gate portcullis",0,7,-97,11,13,0.4,C.gold,Enum.Material.Metal)
for x=-5,5,2 do block(castle,"Gate bars",x,7,-96.7,0.35,13,0.35,C.stoneDark,Enum.Material.Metal) end
-- Great hall
block(castle,"Great hall foundation",0,2,-170,66,4,48,C.stoneDark,Enum.Material.Cobblestone)
block(castle,"Great hall",0,18,-170,60,30,42,C.plasterWhite,Enum.Material.Brick)
roof(castle,"Great hall roof left",-14,35,-170,38,48,C.roofBlue,-29)
roof(castle,"Great hall roof right",14,35,-170,38,48,C.roofBlue,29)
block(castle,"Great hall main door",0,10,-148.5,9,17,1,C.woodDark,Enum.Material.Wood)
block(castle,"Royal crest",0,29,-148.8,10,8,0.5,C.gold,Enum.Material.Metal)
for x=-22,22,22 do
	block(castle,"Hall window",x,21,-148.8,5,8,0.6,C.water,Enum.Material.Glass)
end
-- Keep and flags
block(castle,"Keep base",0,2,-192,42,4,30,C.stoneDark,Enum.Material.Cobblestone)
block(castle,"Keep",0,22,-192,36,38,26,C.stone,Enum.Material.Cobblestone)
block(castle,"Keep roof",0,43,-192,42,5,32,C.roofBlue,Enum.Material.Slate)
for x=-13,13,13 do
	block(castle,"Keep tower",x,45,-205,9,16,9,C.stoneDark,Enum.Material.Cobblestone)
	part(castle,"Keep turret roof",Vector3.new(11,9,11),CFrame.new(x,57,-205),C.roof,Enum.Material.Slate,Enum.PartType.Cylinder)
end
local flag = block(castle,"Royal banner",0,34,-177,10,15,0.5,Color3.fromRGB(116,35,39),Enum.Material.Fabric)
block(castle,"Banner emblem",0,35,-177.4,3,5,0.25,C.gold,Enum.Material.Metal)
block(castle,"Flag pole",0,48,-177,0.7,28,0.7,C.gold,Enum.Material.Metal)

-- Village square and fountain
local town = folder("Town Square")
block(town,"Square paving",0,0.45,18,112,1,76,Color3.fromRGB(155,148,130),Enum.Material.Cobblestone)
part(town,"Fountain basin",Vector3.new(22,3,22),CFrame.new(0,2,18),C.stone,Enum.Material.Cobblestone,Enum.PartType.Cylinder)
part(town,"Fountain water",Vector3.new(17,0.5,17),CFrame.new(0,3.6,18),C.water,Enum.Material.Glass,Enum.PartType.Cylinder)
block(town,"Fountain pillar",0,6,18,3,6,3,C.stoneDark,Enum.Material.Cobblestone)
part(town,"Fountain bowl",Vector3.new(10,1.5,10),CFrame.new(0,9,18),C.stone,Enum.Material.Cobblestone,Enum.PartType.Cylinder)
lamp(town,-46,-6); lamp(town,46,-6); lamp(town,-46,48); lamp(town,46,48)

-- Market stalls
local market = folder("Market")
for i, x in ipairs({-42,-14,14,42}) do
	local stall = folder("Market stall "..i,market)
	block(stall,"Counter",x,3,53,18,4,10,C.wood,Enum.Material.WoodPlanks)
	block(stall,"Canopy",x,7,53,20,1,12,(i%2==0) and Color3.fromRGB(150,55,48) or Color3.fromRGB(190,166,112),Enum.Material.Fabric)
	for dx=-8,8,16 do
		block(stall,"Support post",x+dx,5,49,0.8,7,0.8,C.woodDark,Enum.Material.Wood)
	end
	for n=1,3 do
		part(stall,"Produce basket",Vector3.new(3,2,3),CFrame.new(x-5+n*5,5.5,53),({Color3.fromRGB(173,112,52),Color3.fromRGB(120,145,61),Color3.fromRGB(167,67,48)})[n],Enum.Material.Wood,Enum.PartType.Ball)
	end
end

-- Village homes and services
local village = folder("Village")
house(village,"Baker's house",-100,-4,22,20,C.plaster, C.roof)
house(village,"Merchant's house",-130,28,24,22,C.plasterWhite,C.roofBlue)
house(village,"Farmer's cottage",105,-8,22,20,C.plaster,C.roof)
house(village,"Inn",135,28,30,24,C.plasterWhite,C.roof)
house(village,"Blacksmith",105,76,26,22,C.plaster,C.roof)
house(village,"Cottage by the gate",-112,78,20,18,C.plasterWhite,C.roof)
-- Inn sign
block(village,"Inn sign arm",135,10,15,1,1,6,C.woodDark,Enum.Material.Wood)
block(village,"Inn sign",135,8,11,7,5,0.8,C.gold,Enum.Material.Wood)
-- Forge
block(village,"Forge chimney",117,10,76,5,13,5,C.stoneDark,Enum.Material.Brick)
block(village,"Anvil",105,3,65,5,2,3,C.stoneDark,Enum.Material.Metal)
local fire = block(village,"Forge fire",117,2,65,4,2,4,Color3.fromRGB(255,115,35),Enum.Material.Neon)
fire.Transparency = 0.15

-- Church and graveyard
local church = folder("Church")
block(church,"Church base",145,2,-50,34,4,28,C.stone,Enum.Material.Cobblestone)
block(church,"Church nave",145,13,-50,30,22,24,C.plasterWhite,Enum.Material.Brick)
roof(church,"Church roof left",138,26,-50,20,29,C.roof,-28)
roof(church,"Church roof right",152,26,-50,20,29,C.roof,28)
block(church,"Church tower",145,24,-65,11,24,11,C.stone,Enum.Material.Cobblestone)
part(church,"Church spire",Vector3.new(12,17,12),CFrame.new(145,43,-65),C.roofBlue,Enum.Material.Slate,Enum.PartType.Cylinder)
block(church,"Church door",145,7,-37.5,6,10,0.5,C.woodDark,Enum.Material.Wood)
block(church,"Church cross",145,51,-65,1,9,1,C.gold,Enum.Material.Metal)
block(church,"Church crossbar",145,53,-65,6,1,1,C.gold,Enum.Material.Metal)

-- Farmland
local farm = folder("Farmland")
block(farm,"Farm field",155,0.1,112,100,0.5,76,Color3.fromRGB(105,91,55),Enum.Material.Ground)
for row=0,7 do
	block(farm,"Crop row",155,0.7,82+row*8,88,0.8,1.3,Color3.fromRGB(132,151,66),Enum.Material.Grass)
	for col=0,10 do
		block(farm,"Crop",115+col*8,2,82+row*8,1.3,3,1.3,Color3.fromRGB(172,157,73),Enum.Material.Grass)
	end
end
block(farm,"Farm fence north",155,2,72,106,4,2,C.wood,Enum.Material.Wood)
block(farm,"Farm fence south",155,2,152,106,4,2,C.wood,Enum.Material.Wood)
block(farm,"Farm fence west",102,2,112,2,4,80,C.wood,Enum.Material.Wood)
block(farm,"Farm fence east",208,2,112,2,4,80,C.wood,Enum.Material.Wood)
house(farm,"Farm barn",230,104,28,24,C.wood,C.roof)

-- Barracks and training yard
local barracks = folder("Barracks")
house(barracks,"Guard barracks",-145,-105,34,26,C.plasterWhite,C.roofBlue)
block(barracks,"Training yard",-145,0.2,-65,72,0.5,48,C.dirt,Enum.Material.Ground)
for x=-170,-120,25 do
	block(barracks,"Training dummy post",x,5,-65,1.5,10,1.5,C.wood,Enum.Material.Wood)
	block(barracks,"Training dummy",x,8,-65,5,4,3,C.woodDark,Enum.Material.Wood)
end

-- Forest perimeter, keeping clear space around town
local forest = folder("Forests")
for _, pos in ipairs({
	{-220,-180},{-195,-135},{-220,-75},{-205,5},{-220,95},{-185,170},
	{220,-210},{205,-155},{225,-35},{225,45},{235,175},{-115,205},
	{-45,220},{55,220},{125,205},{190,210},{-235,205}
}) do
	tree(forest,pos[1],pos[2],1.0)
	tree(forest,pos[1]+13,pos[2]+9,0.8)
end

-- Decorative stones and roadside lamps
for z=-45,125,42 do
	lamp(roads,-15,z)
	lamp(roads,15,z)
end
for i=1,18 do
	local x = -240 + (i*27)%470
	local z = 185 + (i*19)%48
	part(forest,"Meadow boulder",Vector3.new(5,3,4),CFrame.new(x,1,z),C.stone,Enum.Material.Slate,Enum.PartType.Ball)
end

-- Spawn location in the village square
local spawn = Instance.new("SpawnLocation")
spawn.Name = "KingdomSpawn"
spawn.Size = Vector3.new(8,1,8)
spawn.CFrame = CFrame.new(0,1.3,82)
spawn.Anchored = true
spawn.Neutral = true
spawn.Transparency = 1
spawn.CanCollide = false
spawn.Parent = map

print("Kingdom map generated successfully.")
