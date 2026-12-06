-- KINGDOM: enhanced medieval map generator
-- Put this Script in ServerScriptService, then press Play.
-- Safe to rerun: only Workspace.KingdomMap is replaced.

local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

local previous = Workspace:FindFirstChild("KingdomMap")
if previous then previous:Destroy() end

local MAP = Instance.new("Folder")
MAP.Name = "KingdomMap"
MAP.Parent = Workspace

local COLORS = {
	grass = Color3.fromRGB(91, 126, 70),
	meadow = Color3.fromRGB(112, 145, 81),
	grassDark = Color3.fromRGB(65, 98, 54),
	dirt = Color3.fromRGB(119, 88, 57),
	dirtLight = Color3.fromRGB(151, 119, 80),
	stone = Color3.fromRGB(125, 124, 115),
	stoneDark = Color3.fromRGB(77, 78, 75),
	stoneLight = Color3.fromRGB(164, 158, 143),
	wood = Color3.fromRGB(111, 73, 45),
	woodDark = Color3.fromRGB(68, 45, 32),
	plaster = Color3.fromRGB(220, 199, 157),
	plasterWhite = Color3.fromRGB(230, 222, 198),
	roof = Color3.fromRGB(112, 54, 43),
	roofBlue = Color3.fromRGB(60, 78, 91),
	gold = Color3.fromRGB(207, 169, 82),
	water = Color3.fromRGB(68, 130, 151),
	leaf = Color3.fromRGB(54, 91, 47),
	leafLight = Color3.fromRGB(81, 117, 57),
	iron = Color3.fromRGB(63, 68, 70),
}

local function folder(name, parent)
	local f = Instance.new("Folder")
	f.Name = name
	f.Parent = parent or MAP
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

local function block(parent, name, x, y, z, sx, sy, sz, color, material, rotation)
	local cf = CFrame.new(x, y, z)
	if rotation then cf = cf * CFrame.Angles(math.rad(rotation[1] or 0), math.rad(rotation[2] or 0), math.rad(rotation[3] or 0)) end
	return part(parent, name, Vector3.new(sx, sy, sz), cf, color, material)
end

local function ball(parent, name, x, y, z, sx, sy, sz, color, material)
	return part(parent, name, Vector3.new(sx, sy, sz), CFrame.new(x,y,z), color, material, Enum.PartType.Ball)
end

local function cylinder(parent, name, x, y, z, sx, sy, sz, color, material, rotation)
	local cf = CFrame.new(x,y,z)
	if rotation then cf = cf * CFrame.Angles(math.rad(rotation[1] or 0), math.rad(rotation[2] or 0), math.rad(rotation[3] or 0)) end
	return part(parent, name, Vector3.new(sx,sy,sz), cf, color, material, Enum.PartType.Cylinder)
end

local function label(parent, text, x, y, z, width, height)
	local sign = block(parent, "Sign board", x,y,z,width,height,0.6,COLORS.woodDark,Enum.Material.Wood)
	local gui = Instance.new("SurfaceGui")
	gui.Face = Enum.NormalId.Front
	gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
	gui.PixelsPerStud = 45
	gui.Parent = sign
	local t = Instance.new("TextLabel")
	t.Size = UDim2.fromScale(1,1)
	t.BackgroundTransparency = 1
	t.Text = text
	t.TextColor3 = Color3.fromRGB(245,224,175)
	t.TextScaled = true
	t.Font = Enum.Font.Garamond
	t.Parent = gui
	return sign
end

local function lantern(parent, x, z, height)
	height = height or 10
	block(parent,"Lantern post",x,height/2,z,0.65,height,0.65,COLORS.woodDark,Enum.Material.Wood)
	block(parent,"Lantern bracket",x+1,height-1,z,2.4,0.35,0.35,COLORS.iron,Enum.Material.Metal)
	block(parent,"Lantern frame",x+2,height-2,z,2.2,2.4,2.2,COLORS.woodDark,Enum.Material.Wood)
	local glow = block(parent,"Golden lantern glass",x+2,height-2,z,1.35,1.55,1.35,Color3.fromRGB(255,195,103),Enum.Material.Neon)
	glow.Transparency = 0.18
	local light = Instance.new("PointLight")
	light.Color = Color3.fromRGB(255,190,105)
	light.Brightness = 1.15
	light.Range = 19
	light.Parent = glow
end

local function tree(parent, x, z, scale)
	scale = scale or 1
	cylinder(parent,"Tree trunk",x,3*scale,z,2*scale,6*scale,2*scale,COLORS.wood,Enum.Material.Wood)
	ball(parent,"Tree canopy",x,8*scale,z,10*scale,10*scale,10*scale,COLORS.leaf,Enum.Material.Grass)
	ball(parent,"Tree canopy",x+2*scale,11*scale,z-1*scale,7*scale,8*scale,7*scale,COLORS.leafLight,Enum.Material.Grass)
end

local function bush(parent,x,z,scale)
	scale = scale or 1
	ball(parent,"Bush",x,1.7*scale,z,4*scale,3*scale,4*scale,COLORS.leafLight,Enum.Material.Grass)
	ball(parent,"Bush",x+2*scale,1.5*scale,z+1*scale,3*scale,2.5*scale,3*scale,COLORS.leaf,Enum.Material.Grass)
end

local function fence(parent, x1,z1,x2,z2)
	local dx,dz = x2-x1,z2-z1
	local length = math.sqrt(dx*dx+dz*dz)
	local angle = math.deg(math.atan2(-dx,dz))
	block(parent,"Fence rail", (x1+x2)/2,2.2,(z1+z2)/2,length,0.5,0.6,COLORS.wood,Enum.Material.Wood,{0,angle,0})
	block(parent,"Fence rail", (x1+x2)/2,3.8,(z1+z2)/2,length,0.5,0.6,COLORS.wood,Enum.Material.Wood,{0,angle,0})
	local count = math.max(2,math.floor(length/5))
	for i=0,count do
		local t=i/count
		local x=x1+dx*t
		local z=z1+dz*t
		block(parent,"Fence post",x,2.8,z,0.9,5.6,0.9,COLORS.woodDark,Enum.Material.Wood)
	end
end

local function roofSlope(parent,name,x,y,z,sx,sz,color,angle)
	return block(parent,name,x,y,z,sx,1.3,sz,color,Enum.Material.Slate,{0,0,angle})
end

local function house(parent,name,x,z,w,d,wallColor,roofColor,signText)
	local m=folder(name,parent)
	block(m,"Stone foundation",x,1.2,z,w+2,2,d+2,COLORS.stoneDark,Enum.Material.Cobblestone)
	block(m,"Main walls",x,5.8,z,w,8,d,wallColor,Enum.Material.WoodPlanks)
	-- exposed timber framing
	for side=-1,1,2 do
		block(m,"Corner timber",x+side*(w/2-0.6),5.8,z-d/2-0.12,0.8,8.2,0.5,COLORS.woodDark,Enum.Material.Wood)
		block(m,"Corner timber",x+side*(w/2-0.6),5.8,z+d/2+0.12,0.8,8.2,0.5,COLORS.woodDark,Enum.Material.Wood)
	end
	block(m,"Front crossbeam",x,9.3,z-d/2-0.16,w,0.7,0.5,COLORS.woodDark,Enum.Material.Wood)
	block(m,"Back crossbeam",x,9.3,z+d/2+0.16,w,0.7,0.5,COLORS.woodDark,Enum.Material.Wood)
	-- front door and small canopy
	block(m,"Front door",x,3.8,z-d/2-0.28,3.5,5.5,0.45,COLORS.woodDark,Enum.Material.Wood)
	block(m,"Door planks",x-0.8,3.8,z-d/2-0.53,0.18,5,0.12,COLORS.wood,Enum.Material.Wood)
	block(m,"Door planks",x+0.8,3.8,z-d/2-0.53,0.18,5,0.12,COLORS.wood,Enum.Material.Wood)
	ball(m,"Door handle",x+1.05,4,z-d/2-0.65,0.35,0.35,0.2,COLORS.gold,Enum.Material.Metal)
	block(m,"Door lintel",x,6.8,z-d/2-0.3,5,0.5,0.7,COLORS.woodDark,Enum.Material.Wood)
	-- windows with shutters
	for _,wx in ipairs({x-w*0.29,x+w*0.29}) do
		block(m,"Window recess",wx,6.6,z-d/2-0.22,3.3,3.2,0.35,COLORS.woodDark,Enum.Material.Wood)
		block(m,"Window glass",wx,6.6,z-d/2-0.43,2.2,2.3,0.12,COLORS.water,Enum.Material.Glass)
		block(m,"Window mullion",wx,6.6,z-d/2-0.54,0.18,2.4,0.12,COLORS.woodDark,Enum.Material.Wood)
		block(m,"Window crossbar",wx,6.6,z-d/2-0.55,2.4,0.18,0.12,COLORS.woodDark,Enum.Material.Wood)
		block(m,"Left shutter",wx-1.8,6.6,z-d/2-0.5,0.7,3.1,0.35,COLORS.wood,Enum.Material.Wood)
		block(m,"Right shutter",wx+1.8,6.6,z-d/2-0.5,0.7,3.1,0.35,COLORS.wood,Enum.Material.Wood)
	end
	-- pitched roof look
	roofSlope(m,"Roof left slope",x-w*0.24,10.5,z,w*0.72,d+3,roofColor,-27)
	roofSlope(m,"Roof right slope",x+w*0.24,10.5,z,w*0.72,d+3,roofColor,27)
	block(m,"Roof ridge",x,12,z,1.2,d+3,1.2,COLORS.stoneDark,Enum.Material.Slate)
	block(m,"Chimney",x+w*0.29,13,z+1.2,2.6,7,2.6,COLORS.stone,Enum.Material.Brick)
	block(m,"Chimney cap",x+w*0.29,16.7,z+1.2,3.4,0.7,3.4,COLORS.stoneDark,Enum.Material.Brick)
	if signText then label(m,signText,x,10,z-d/2-1.1,9,3) end
	-- simple warm interior floor and furnishings visible through doorway
	block(m,"Interior floor",x,2.35,z,w-2,0.35,d-2,COLORS.wood,Enum.Material.WoodPlanks)
	block(m,"Interior table",x+4,3.6,z+2,5,1,3,COLORS.woodDark,Enum.Material.Wood)
	for _,dx in ipairs({2,6}) do
		block(m,"Table leg",x+dx,2.9,z+1,0.5,1.5,0.5,COLORS.woodDark,Enum.Material.Wood)
		block(m,"Table leg",x+dx,2.9,z+3,0.5,1.5,0.5,COLORS.woodDark,Enum.Material.Wood)
	end
	return m
end

local function roundTower(parent,x,z,scale)
	scale=scale or 1
	local m=folder("Round stone tower",parent)
	cylinder(m,"Tower shaft",x,13*scale,z,15*scale,26*scale,15*scale,COLORS.stone,Enum.Material.Cobblestone)
	cylinder(m,"Tower crown rim",x,26*scale,z,18*scale,3*scale,18*scale,COLORS.stoneDark,Enum.Material.Cobblestone)
	cylinder(m,"Tower roof",x,34*scale,z,17*scale,13*scale,17*scale,COLORS.roofBlue,Enum.Material.Slate)
	for a=0,7 do
		local ang=math.rad(a*45)
		local px=x+math.cos(ang)*8.4*scale
		local pz=z+math.sin(ang)*8.4*scale
		block(m,"Battlement",px,28*scale,pz,3*scale,4*scale,3*scale,COLORS.stoneLight,Enum.Material.Cobblestone,{0,-a*45,0})
	end
	block(m,"Arrow slit",x,15*scale,z-7.7*scale,1.2*scale,6*scale,0.35,COLORS.stoneDark,Enum.Material.Slate)
	return m
end

-- Lighting: clear late-afternoon medieval atmosphere.
Lighting.ClockTime=16.2
Lighting.Brightness=2
Lighting.Ambient=Color3.fromRGB(112,111,102)
Lighting.OutdoorAmbient=Color3.fromRGB(145,145,132)
Lighting.EnvironmentDiffuseScale=0.45
Lighting.EnvironmentSpecularScale=0.35
local atmosphere=Lighting:FindFirstChildOfClass("Atmosphere") or Instance.new("Atmosphere")
atmosphere.Density=0.28
atmosphere.Offset=0.1
atmosphere.Color=Color3.fromRGB(207,213,196)
atmosphere.Decay=Color3.fromRGB(115,126,133)
atmosphere.Glare=0.15
atmosphere.Haze=1.2
atmosphere.Parent=Lighting

-- LANDSCAPE
local land=folder("Landscape")
block(land,"Main grassy valley",0,-2,0,560,4,560,COLORS.grass,Enum.Material.Grass)
block(land,"Northwest rolling hill",-190,2,-170,115,10,110,COLORS.meadow,Enum.Material.Grass)
block(land,"Northeast rolling hill",195,1,-160,110,8,115,COLORS.meadow,Enum.Material.Grass)
block(land,"Southern hill",120,1,205,130,8,100,COLORS.meadow,Enum.Material.Grass)
block(land,"Far western hill",-235,1,55,80,7,150,COLORS.grassDark,Enum.Material.Grass)

-- RIVER on west side, with banks and a stone bridge.
local river=folder("River and bridge")
block(river,"River channel",-205,0,-5,30,0.5,350,COLORS.water,Enum.Material.Glass)
block(river,"Near river bank",-187,0.2,-5,7,1,355,COLORS.dirtLight,Enum.Material.Ground)
block(river,"Far river bank",-223,0.2,-5,7,1,355,COLORS.dirtLight,Enum.Material.Ground)
for z=-155,145,28 do
	ball(river,"River rock",-204,0.7,z,5,2,4,COLORS.stone,Enum.Material.Slate)
end
block(river,"Bridge deck",-205,2,30,48,3,18,COLORS.stoneLight,Enum.Material.Cobblestone)
for x=-227,-183,44 do
	block(river,"Bridge parapet",x,4,30,2,3,18,COLORS.stoneDark,Enum.Material.Cobblestone)
end
for x=-224,-185,8 do
	block(river,"Bridge paving stone",x,3.7,30,6,0.25,17,COLORS.stone,Enum.Material.Cobblestone)
end

-- ROADS and paths
local roads=folder("Roads and paths")
block(roads,"South road",0,0,105,24,0.35,300,COLORS.dirt,Enum.Material.Ground)
block(roads,"Market crossroad",0,0.08,5,230,0.4,20,COLORS.dirt,Enum.Material.Ground)
block(roads,"Castle approach",0,0.12,-112,30,0.45,100,COLORS.dirt,Enum.Material.Ground)
block(roads,"West village lane",-105,0.08,35,100,0.4,12,COLORS.dirt,Enum.Material.Ground)
block(roads,"East village lane",105,0.08,35,100,0.4,12,COLORS.dirt,Enum.Material.Ground)
block(roads,"Church path",110,0.08,-45,12,0.4,75,COLORS.dirtLight,Enum.Material.Ground)
block(roads,"Farm path",165,0.08,105,12,0.4,100,COLORS.dirtLight,Enum.Material.Ground)
-- cobble edging gives the main road a built-up feel
for z=-35,180,18 do
	block(roads,"Roadside stone",-13,0.35,z,1.1,0.7,4,COLORS.stone,Enum.Material.Cobblestone)
	block(roads,"Roadside stone",13,0.35,z,1.1,0.7,4,COLORS.stone,Enum.Material.Cobblestone)
end

-- ROYAL CASTLE
local castle=folder("Royal Castle")
block(castle,"Castle raised foundation",0,1,-168,166,3,132,COLORS.stoneDark,Enum.Material.Cobblestone)
block(castle,"Castle courtyard",0,2.8,-168,150,0.5,116,Color3.fromRGB(151,145,128),Enum.Material.Cobblestone)
-- outer curtain walls, deliberately leave front gate opening
block(castle,"North curtain wall",0,13,-234,166,22,7,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"West curtain wall",-80,13,-168,7,22,132,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"East curtain wall",80,13,-168,7,22,132,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"South west wall",-51,13,-102,64,22,7,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"South east wall",51,13,-102,64,22,7,COLORS.stone,Enum.Material.Cobblestone)
-- wall walk and crenellations
for x=-75,75,12 do
	if math.abs(x)>15 then
		block(castle,"Wall merlon",x,26,-234,5,5,7,COLORS.stoneLight,Enum.Material.Cobblestone)
		block(castle,"Front wall merlon",x,26,-102,5,5,7,COLORS.stoneLight,Enum.Material.Cobblestone)
	end
end
for z=-220,-116,12 do
	block(castle,"West wall merlon",-80,26,z,7,5,5,COLORS.stoneLight,Enum.Material.Cobblestone)
	block(castle,"East wall merlon",80,26,z,7,5,5,COLORS.stoneLight,Enum.Material.Cobblestone)
end
roundTower(castle,-80,-234,1)
roundTower(castle,80,-234,1)
roundTower(castle,-80,-102,1)
roundTower(castle,80,-102,1)
-- gatehouse and portcullis
block(castle,"Gatehouse left", -14,16,-103,18,30,16,COLORS.stoneDark,Enum.Material.Cobblestone)
block(castle,"Gatehouse right",14,16,-103,18,30,16,COLORS.stoneDark,Enum.Material.Cobblestone)
block(castle,"Gatehouse upper bridge",0,29,-103,12,5,16,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"Gate tunnel shadow",0,10,-94.5,11,20,0.5,COLORS.woodDark,Enum.Material.Wood)
for x=-4,4,2 do
	block(castle,"Portcullis iron bar",x,10,-94,0.35,18,0.35,COLORS.gold,Enum.Material.Metal)
end
block(castle,"Portcullis crossbar",0,18,-94,10,0.35,0.35,COLORS.gold,Enum.Material.Metal)
-- great hall
block(castle,"Great hall foundation",0,4,-164,70,6,52,COLORS.stoneDark,Enum.Material.Cobblestone)
block(castle,"Great hall",0,19,-164,64,26,46,COLORS.plasterWhite,Enum.Material.Brick)
roofSlope(castle,"Great hall left roof",-15,34,-164,43,53,COLORS.roofBlue,-29)
roofSlope(castle,"Great hall right roof",15,34,-164,43,53,COLORS.roofBlue,29)
block(castle,"Great hall main doors",0,12,-140.5,10,17,0.8,COLORS.woodDark,Enum.Material.Wood)
block(castle,"Great hall door split",0,12,-141,0.3,15,0.2,COLORS.gold,Enum.Material.Metal)
for x=-24,24,16 do
	block(castle,"Hall tall window",x,22,-140.8,5,9,0.5,COLORS.water,Enum.Material.Glass)
	block(castle,"Hall window frame",x,22,-141.15,5.8,0.5,0.35,COLORS.woodDark,Enum.Material.Wood)
end
-- keep / royal tower
block(castle,"Keep foundation",0,5,-194,48,8,36,COLORS.stoneDark,Enum.Material.Cobblestone)
block(castle,"Royal keep",0,26,-194,42,38,30,COLORS.stone,Enum.Material.Cobblestone)
block(castle,"Keep roof",0,47,-194,48,5,36,COLORS.roofBlue,Enum.Material.Slate)
for _,x in ipairs({-16,16}) do
	block(castle,"Keep corner turret",x,51,-208,10,17,10,COLORS.stoneDark,Enum.Material.Cobblestone)
	cylinder(castle,"Turret roof",x,61,-208,12,10,12,COLORS.roof,Enum.Material.Slate)
end
block(castle,"Royal banner pole",0,55,-177,0.8,35,0.8,COLORS.gold,Enum.Material.Metal)
block(castle,"Royal crimson banner",0,45,-177,11,16,0.5,Color3.fromRGB(120,35,42),Enum.Material.Fabric)
block(castle,"Banner gold crest",0,45,-177.4,4,6,0.3,COLORS.gold,Enum.Material.Metal)
-- courtyard details
for _,pos in ipairs({{-48,-150},{48,-150},{-48,-190},{48,-190}}) do
	ball(castle,"Trimmed courtyard shrub",pos[1],3,pos[2],8,5,8,COLORS.leaf,Enum.Material.Grass)
end
block(castle,"Courtyard well rim",0,4,-119,10,3,10,COLORS.stone,Enum.Material.Cobblestone)
cylinder(castle,"Courtyard well water",0,5.7,-119,7,0.3,7,COLORS.water,Enum.Material.Glass)
block(castle,"Well roof support",0,9,-119,0.8,8,0.8,COLORS.woodDark,Enum.Material.Wood)
block(castle,"Well roof",0,13,-119,14,1,12,COLORS.roof,Enum.Material.Slate)
lantern(castle,-55,-120,10)
lantern(castle,55,-120,10)

-- TOWN SQUARE
local town=folder("Town Square")
block(town,"Paved central square",0,0.6,18,120,1.2,82,Color3.fromRGB(158,151,135),Enum.Material.Cobblestone)
-- central fountain
cylinder(town,"Fountain stone basin",0,2.8,18,24,3,24,COLORS.stone,Enum.Material.Cobblestone)
cylinder(town,"Fountain water",0,4.5,18,19,0.35,19,COLORS.water,Enum.Material.Glass)
cylinder(town,"Fountain pedestal",0,7,18,5,5,5,COLORS.stoneDark,Enum.Material.Cobblestone)
cylinder(town,"Fountain upper bowl",0,10,18,12,1.5,12,COLORS.stoneLight,Enum.Material.Cobblestone)
cylinder(town,"Fountain top",0,12,18,2,3,2,COLORS.stone,Enum.Material.Cobblestone)
for _,pos in ipairs({{-50,-10},{50,-10},{-50,48},{50,48}}) do
	lantern(town,pos[1],pos[2],10)
end
-- market stalls with fabric awnings and produce
local market=folder("Market stalls")
for i,x in ipairs({-43,-15,15,43}) do
	local stall=folder("Stall "..i,market)
	block(stall,"Wooden counter",x,3,55,18,4,10,COLORS.wood,Enum.Material.WoodPlanks)
	block(stall,"Counter front",x,3,49.8,18,3.5,0.5,COLORS.woodDark,Enum.Material.Wood)
	block(stall,"Striped canopy",x,7.5,55,21,1,13,(i%2==0) and Color3.fromRGB(153,58,50) or Color3.fromRGB(190,166,116),Enum.Material.Fabric)
	for _,dx in ipairs({-9,9}) do
		block(stall,"Canopy support",x+dx,5,55,0.8,8,0.8,COLORS.woodDark,Enum.Material.Wood)
	end
	for n=1,4 do
		ball(stall,"Market produce",x-6+n*3,5.6,54,2.2,1.7,2.2,({Color3.fromRGB(178,61,48),Color3.fromRGB(119,149,62),Color3.fromRGB(209,166,70),Color3.fromRGB(172,105,54)})[n],Enum.Material.SmoothPlastic)
	end
end

-- VILLAGE BUILDINGS
local village=folder("Village")
house(village,"Baker's house",-111,-5,24,22,COLORS.plaster,COLORS.roof,"BAKERY")
house(village,"Merchant's house",-145,34,25,23,COLORS.plasterWhite,COLORS.roofBlue,"GOODS")
house(village,"Farmer's cottage",111,-8,23,21,COLORS.plaster,COLORS.roof,"")
house(village,"The Stag Inn",148,34,32,26,COLORS.plasterWhite,COLORS.roof,"THE STAG")
house(village,"Blacksmith",112,83,27,23,COLORS.plaster,COLORS.roof,"FORGE")
house(village,"Gate cottage",-112,88,21,20,COLORS.plasterWhite,COLORS.roofBlue,"")
-- inn hanging sign and sign bracket
block(village,"Inn sign arm",148,12,20,1,1,7,COLORS.woodDark,Enum.Material.Wood)
label(village,"THE STAG",148,9,16,9,4)
-- forge, anvil and coal pile
block(village,"Forge chimney",126,11,82,5,14,5,COLORS.stoneDark,Enum.Material.Brick)
block(village,"Forge hearth",112,3,72,8,4,6,COLORS.stoneDark,Enum.Material.Brick)
local forgeFire=block(village,"Forge glowing coals",112,5,68,4,1,3,Color3.fromRGB(255,105,32),Enum.Material.Neon)
forgeFire.Transparency=0.1
block(village,"Anvil base",104,2.8,70,4,2,4,COLORS.iron,Enum.Material.Metal)
block(village,"Anvil top",104,4.2,70,7,1,3,COLORS.iron,Enum.Material.Metal)
for i=1,5 do
	ball(village,"Coal",119+i*1.5,1.2,76,1.4,1,1.4,COLORS.iron,Enum.Material.Slate)
end

-- CHURCH and graveyard
local church=folder("Church and graveyard")
block(church,"Church stone foundation",145,2,-54,40,4,34,COLORS.stoneDark,Enum.Material.Cobblestone)
block(church,"Church nave",145,14,-54,34,22,28,COLORS.plasterWhite,Enum.Material.Brick)
roofSlope(church,"Church roof left",137,27,-54,22,34,COLORS.roof,-28)
roofSlope(church,"Church roof right",153,27,-54,22,34,COLORS.roof,28)
block(church,"Church tower",145,27,-73,13,28,13,COLORS.stone,Enum.Material.Cobblestone)
cylinder(church,"Church spire",145,48,-73,14,15,14,COLORS.roofBlue,Enum.Material.Slate)
block(church,"Church door",145,8,-39.5,7,12,0.6,COLORS.woodDark,Enum.Material.Wood)
block(church,"Church cross upright",145,59,-73,1,9,1,COLORS.gold,Enum.Material.Metal)
block(church,"Church cross beam",145,61,-73,6,1,1,COLORS.gold,Enum.Material.Metal)
for x=120,170,10 do
	block(church,"Grave marker",x,2,-17,2,4,1,COLORS.stoneLight,Enum.Material.Slate)
	block(church,"Grave crossbar",x,3,-17,4,1,1,COLORS.stoneLight,Enum.Material.Slate)
end
fence(church,116,-8,174,-8)
fence(church,116,-8,116,-28)
fence(church,174,-8,174,-28)

-- FARMLAND and barn
local farm=folder("Farmland")
block(farm,"Farm field",170,0.1,130,112,0.5,90,Color3.fromRGB(111,91,56),Enum.Material.Ground)
for row=0,9 do
	block(farm,"Furrow",170,0.65,91+row*8,100,0.35,1.2,Color3.fromRGB(83,71,48),Enum.Material.Ground)
	for col=0,12 do
		local crop=block(farm,"Wheat crop",122+col*8,2,91+row*8,1.2,3,1.2,Color3.fromRGB(177,157,73),Enum.Material.Grass)
		crop.CFrame=crop.CFrame*CFrame.Angles(0,0,math.rad((col%2==0) and 8 or -8))
	end
end
fence(farm,114,84,226,84)
fence(farm,114,176,226,176)
fence(farm,114,84,114,176)
fence(farm,226,84,226,176)
house(farm,"Farm barn",245,122,30,28,COLORS.wood,COLORS.roof,"BARN")
-- hay bales
for i=1,5 do
	cylinder(farm,"Hay bale",235+(i%3)*7,2,151+math.floor(i/3)*6,4,5,4,Color3.fromRGB(190,157,83),Enum.Material.Grass,{0,0,90})
end

-- BARRACKS and training yard
local barracks=folder("Barracks and training yard")
house(barracks,"Guard barracks",-151,-125,36,28,COLORS.plasterWhite,COLORS.roofBlue,"GUARD")
block(barracks,"Training ground",-150,0.25,-67,82,0.5,54,COLORS.dirt,Enum.Material.Ground)
for x=-178,-122,28 do
	block(barracks,"Training dummy pole",x,5,-67,1.5,10,1.5,COLORS.wood,Enum.Material.Wood)
	block(barracks,"Training dummy body",x,8,-67,5,4,3,COLORS.woodDark,Enum.Material.Wood)
	block(barracks,"Training dummy arms",x,8,-67,9,1,1,COLORS.wood,Enum.Material.Wood)
end
for i=1,3 do
	block(barracks,"Weapon rack upright",-177+i*12,5,-91,1,8,1,COLORS.woodDark,Enum.Material.Wood)
end
block(barracks,"Weapon rack beam",-153,8,-91,38,1,1,COLORS.wood,Enum.Material.Wood)

-- SMALL STONE TOWN WALL and gate
local townWall=folder("Village wall")
block(townWall,"West town wall",-178,7,30,5,14,220,COLORS.stone,Enum.Material.Cobblestone)
block(townWall,"East town wall",178,7,30,5,14,220,COLORS.stone,Enum.Material.Cobblestone)
block(townWall,"South town wall",0,7,140,360,14,5,COLORS.stone,Enum.Material.Cobblestone)
-- gate gap in south wall with two gate towers
roundTower(townWall,-22,140,0.55)
roundTower(townWall,22,140,0.55)
block(townWall,"Town gate arch",0,12,140,16,5,5,COLORS.stoneDark,Enum.Material.Cobblestone)
block(townWall,"Town gate wooden doors",0,6,137,15,12,1,COLORS.woodDark,Enum.Material.Wood)
for x=-6,6,3 do
	block(townWall,"Gate iron stud",x,6,136.3,0.5,0.5,0.3,COLORS.gold,Enum.Material.Metal)
end
for z=-70,-40,30 do
	for x=-178,178,356 do
		block(townWall,"Wall torch bracket",x,10,z,2,0.6,0.6,COLORS.iron,Enum.Material.Metal)
		local flame=block(townWall,"Wall torch",x,12,z,1,2,1,Color3.fromRGB(255,145,55),Enum.Material.Neon)
		flame.Transparency=0.15
	end
end

-- COUNTRYSIDE details and woodland ring
local woods=folder("Woodlands and scenery")
local treePositions={
	{-245,-210},{-220,-160},{-245,-95},{-235,-25},{-245,75},{-225,185},
	{-175,210},{-115,220},{-45,235},{45,235},{110,220},{185,210},
	{230,180},{245,105},{235,20},{245,-70},{225,-155},{205,-220},
	{-250,145},{-205,245},{250,245},{-250,-225}
}
for _,pos in ipairs(treePositions) do
	tree(woods,pos[1],pos[2],1)
	tree(woods,pos[1]+12,pos[2]+9,0.78)
	bush(woods,pos[1]-7,pos[2]+7,0.9)
end
-- scattered flowers beside roads
for i=1,45 do
	local x=-165+(i*37)%330
	local z=-75+(i*23)%270
	if math.abs(x)>95 or math.abs(z)>90 then
		local color=({Color3.fromRGB(218,190,113),Color3.fromRGB(190,112,104),Color3.fromRGB(224,218,180)})[(i%3)+1]
		ball(woods,"Wildflower",x,0.8,z,0.7,0.7,0.7,color,Enum.Material.Grass)
	end
end
-- decorative boulders
for i=1,24 do
	local x=-245+(i*41)%490
	local z=-245+(i*29)%490
	if math.abs(x)>185 or math.abs(z)>190 then
		ball(woods,"Meadow boulder",x,1.2,z,5,3,4,COLORS.stone,Enum.Material.Slate)
	end
end

-- ROAD LIGHTS and small roadside details
for z=-35,145,45 do
	lantern(roads,-18,z,9)
	lantern(roads,18,z,9)
end
for _,pos in ipairs({{-75,78},{75,78},{-75,-35},{75,-35},{-130,115},{130,115}}) do
	bush(woods,pos[1],pos[2],1)
end

-- SPAWN in the village square, facing the castle road
local spawn=Instance.new("SpawnLocation")
spawn.Name="KingdomSpawn"
spawn.Size=Vector3.new(8,1,8)
spawn.CFrame=CFrame.new(0,1.5,83)
spawn.Anchored=true
spawn.Neutral=true
spawn.Transparency=1
spawn.CanCollide=false
spawn.Parent=MAP

print("KINGDOM MAP: enhanced medieval town generated.")
