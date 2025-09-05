local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")

-- Функция создания земли
local function createGround()
	local ground = Instance.new("Part")
	ground.Name = "Ground"
	ground.Size = Vector3.new(200, 1, 200)
	ground.Position = Vector3.new(0, -0.5, 0)
	ground.BrickColor = BrickColor.new("Dark green")
	ground.Material = Enum.Material.Grass
	ground.Anchored = true
	ground.CanCollide = true
	ground.Parent = Workspace
	
	return ground
end

-- Функция создания декоративного дерева
local function createDecorativeTree(position)
	local tree = Instance.new("Part")
	tree.Name = "DecorativeTree"
	tree.Size = Vector3.new(2, 8, 2)
	tree.Position = position + Vector3.new(0, 4, 0)
	tree.BrickColor = BrickColor.new("Bright green")
	tree.Material = Enum.Material.Wood
	tree.Anchored = true
	tree.CanCollide = true
	
	-- Крона дерева
	local leaves = Instance.new("Part")
	leaves.Name = "Leaves"
	leaves.Shape = Enum.PartType.Ball
	leaves.Size = Vector3.new(4, 4, 4)
	leaves.Position = position + Vector3.new(0, 8, 0)
	leaves.BrickColor = BrickColor.new("Bright green")
	leaves.Material = Enum.Material.Grass
	leaves.Anchored = true
	leaves.CanCollide = false
	leaves.Parent = tree
	
	return tree
end

-- Функция создания декоративного камня
local function createDecorativeRock(position)
	local rock = Instance.new("Part")
	rock.Name = "DecorativeRock"
	rock.Size = Vector3.new(3, 2, 3)
	rock.Position = position + Vector3.new(0, 1, 0)
	rock.BrickColor = BrickColor.new("Medium stone grey")
	rock.Material = Enum.Material.Rock
	rock.Anchored = true
	rock.CanCollide = true
	
	return rock
end

-- Функция создания цветка
local function createFlower(position)
	local flower = Instance.new("Part")
	flower.Name = "Flower"
	flower.Size = Vector3.new(0.5, 1, 0.5)
	flower.Position = position + Vector3.new(0, 0.5, 0)
	flower.BrickColor = BrickColor.new("Hot pink")
	flower.Material = Enum.Material.Plastic
	flower.Anchored = true
	flower.CanCollide = false
	
	-- Лепестки
	local petals = Instance.new("Part")
	petals.Name = "Petals"
	petals.Shape = Enum.PartType.Ball
	petals.Size = Vector3.new(1, 0.5, 1)
	petals.Position = position + Vector3.new(0, 1.25, 0)
	petals.BrickColor = BrickColor.new("Hot pink")
	petals.Material = Enum.Material.Plastic
	petals.Anchored = true
	petals.CanCollide = false
	petals.Parent = flower
	
	return flower
end

-- Функция создания куста
local function createBush(position)
	local bush = Instance.new("Part")
	bush.Name = "Bush"
	bush.Shape = Enum.PartType.Ball
	bush.Size = Vector3.new(3, 2, 3)
	bush.Position = position + Vector3.new(0, 1, 0)
	bush.BrickColor = BrickColor.new("Dark green")
	bush.Material = Enum.Material.Grass
	bush.Anchored = true
	bush.CanCollide = true
	
	return bush
end

-- Функция создания озера
local function createLake()
	local lake = Instance.new("Part")
	lake.Name = "Lake"
	lake.Size = Vector3.new(20, 1, 15)
	lake.Position = Vector3.new(50, 0, 30)
	lake.BrickColor = BrickColor.new("Bright blue")
	lake.Material = Enum.Material.Water
	lake.Anchored = true
	lake.CanCollide = false
	lake.Transparency = 0.3
	
	return lake
end

-- Функция создания горы
local function createMountain(position)
	local mountain = Instance.new("Part")
	mountain.Name = "Mountain"
	mountain.Size = Vector3.new(15, 20, 15)
	mountain.Position = position + Vector3.new(0, 10, 0)
	mountain.BrickColor = BrickColor.new("Medium stone grey")
	mountain.Material = Enum.Material.Rock
	mountain.Anchored = true
	mountain.CanCollide = true
	
	return mountain
end

-- Функция создания облака
local function createCloud(position)
	local cloud = Instance.new("Part")
	cloud.Name = "Cloud"
	cloud.Shape = Enum.PartType.Ball
	cloud.Size = Vector3.new(8, 4, 6)
	cloud.Position = position
	cloud.BrickColor = BrickColor.new("White")
	cloud.Material = Enum.Material.Cloud
	cloud.Anchored = true
	cloud.CanCollide = false
	cloud.Transparency = 0.2
	
	return cloud
end

-- Функция создания солнца
local function createSun()
	local sun = Instance.new("Part")
	sun.Name = "Sun"
	sun.Shape = Enum.PartType.Ball
	sun.Size = Vector3.new(10, 10, 10)
	sun.Position = Vector3.new(0, 80, -50)
	sun.BrickColor = BrickColor.new("Bright yellow")
	sun.Material = Enum.Material.Neon
	sun.Anchored = true
	sun.CanCollide = false
	
	return sun
end

-- Функция создания радуги
local function createRainbow()
	local rainbow = Instance.new("Part")
	rainbow.Name = "Rainbow"
	rainbow.Size = Vector3.new(40, 1, 20)
	rainbow.Position = Vector3.new(0, 40, -30)
	rainbow.BrickColor = BrickColor.new("Hot pink")
	rainbow.Material = Enum.Material.Neon
	rainbow.Anchored = true
	rainbow.CanCollide = false
	rainbow.Transparency = 0.3
	
	return rainbow
end

-- Создаем папку для декораций
local decorationsFolder = Instance.new("Folder")
decorationsFolder.Name = "MapDecorations"
decorationsFolder.Parent = Workspace

-- Создаем землю
local ground = createGround()
ground.Parent = decorationsFolder

-- Создаем озеро
local lake = createLake()
lake.Parent = decorationsFolder

-- Создаем горы
for i = 1, 3 do
	local mountain = createMountain(Vector3.new(-80 + (i-1) * 30, 0, -40))
	mountain.Parent = decorationsFolder
end

-- Создаем декоративные деревья
local treePositions = {
	Vector3.new(-30, 0, -20),
	Vector3.new(30, 0, -25),
	Vector3.new(-40, 0, 40),
	Vector3.new(45, 0, 35),
	Vector3.new(-60, 0, 10),
	Vector3.new(60, 0, -10),
	Vector3.new(-20, 0, 60),
	Vector3.new(25, 0, -60)
}

for _, position in pairs(treePositions) do
	local tree = createDecorativeTree(position)
	tree.Parent = decorationsFolder
end

-- Создаем декоративные камни
local rockPositions = {
	Vector3.new(-15, 0, -15),
	Vector3.new(20, 0, -30),
	Vector3.new(-35, 0, 25),
	Vector3.new(40, 0, 20),
	Vector3.new(-50, 0, -5),
	Vector3.new(55, 0, 15)
}

for _, position in pairs(rockPositions) do
	local rock = createDecorativeRock(position)
	rock.Parent = decorationsFolder
end

-- Создаем цветы
for i = 1, 20 do
	local x = math.random(-80, 80)
	local z = math.random(-80, 80)
	local position = Vector3.new(x, 0, z)
	
	-- Проверяем, что цветок не на воде или горе
	if (x - 50)^2 + (z - 30)^2 > 100 and x > -60 then
		local flower = createFlower(position)
		flower.Parent = decorationsFolder
	end
end

-- Создаем кусты
for i = 1, 15 do
	local x = math.random(-70, 70)
	local z = math.random(-70, 70)
	local position = Vector3.new(x, 0, z)
	
	-- Проверяем, что куст не на воде
	if (x - 50)^2 + (z - 30)^2 > 100 then
		local bush = createBush(position)
		bush.Parent = decorationsFolder
	end
end

-- Создаем облака
local cloudPositions = {
	Vector3.new(-30, 60, -40),
	Vector3.new(40, 70, -50),
	Vector3.new(-50, 65, -30),
	Vector3.new(60, 75, -60),
	Vector3.new(-20, 80, -70)
}

for _, position in pairs(cloudPositions) do
	local cloud = createCloud(position)
	cloud.Parent = decorationsFolder
end

-- Создаем солнце
local sun = createSun()
sun.Parent = decorationsFolder

-- Создаем радугу
local rainbow = createRainbow()
rainbow.Parent = decorationsFolder

-- Настраиваем освещение
Lighting.Ambient = Color3.fromRGB(100, 150, 255)
Lighting.Brightness = 2
Lighting.ClockTime = 12
Lighting.GeographicLatitude = 45
Lighting.OutdoorAmbient = Color3.fromRGB(120, 180, 255)

print("Beautiful map created!")

-- Возвращаем функцию для require
return function()
	print("MapBuilder module loaded")
end
