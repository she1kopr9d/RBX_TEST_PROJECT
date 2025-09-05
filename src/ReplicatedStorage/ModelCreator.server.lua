local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Models = require(ReplicatedStorage.Models)

-- Функция создания модели дерева
local function createTreeModel()
	local tree = Instance.new("Part")
	tree.Name = "Tree"
	tree.Size = Vector3.new(2, 8, 2)
	tree.Position = Vector3.new(0, 4, 0)
	tree.BrickColor = BrickColor.new("Bright green")
	tree.Material = Enum.Material.Wood
	tree.Anchored = true
	tree.CanCollide = true
	
	-- Крона дерева
	local leaves = Instance.new("Part")
	leaves.Name = "Leaves"
	leaves.Shape = Enum.PartType.Ball
	leaves.Size = Vector3.new(4, 4, 4)
	leaves.Position = Vector3.new(0, 8, 0)
	leaves.BrickColor = BrickColor.new("Bright green")
	leaves.Material = Enum.Material.Grass
	leaves.Anchored = true
	leaves.CanCollide = false
	leaves.Parent = tree
	
	return tree
end

-- Функция создания модели камня
local function createRockModel()
	local rock = Instance.new("Part")
	rock.Name = "Rock"
	rock.Size = Vector3.new(3, 2, 3)
	rock.Position = Vector3.new(0, 1, 0)
	rock.BrickColor = BrickColor.new("Medium stone grey")
	rock.Material = Enum.Material.Rock
	rock.Anchored = true
	rock.CanCollide = true
	
	return rock
end

-- Функция создания модели дома
local function createHouseModel()
	local house = Instance.new("Part")
	house.Name = "House"
	house.Size = Vector3.new(6, 4, 6)
	house.Position = Vector3.new(0, 2, 0)
	house.BrickColor = BrickColor.new("Brown")
	house.Material = Enum.Material.Wood
	house.Anchored = true
	house.CanCollide = true
	
	-- Крыша
	local roof = Instance.new("Part")
	roof.Name = "Roof"
	roof.Size = Vector3.new(7, 1, 7)
	roof.Position = Vector3.new(0, 5.5, 0)
	roof.BrickColor = BrickColor.new("Dark stone grey")
	roof.Material = Enum.Material.Slate
	roof.Anchored = true
	roof.CanCollide = true
	roof.Parent = house
	
	return house
end

-- Функция создания модели замка
local function createCastleModel()
	local castle = Instance.new("Part")
	castle.Name = "Castle"
	castle.Size = Vector3.new(8, 8, 8)
	castle.Position = Vector3.new(0, 4, 0)
	castle.BrickColor = BrickColor.new("Light stone grey")
	castle.Material = Enum.Material.Concrete
	castle.Anchored = true
	castle.CanCollide = true
	
	-- Башни
	for i = 1, 4 do
		local tower = Instance.new("Part")
		tower.Name = "Tower" .. i
		tower.Size = Vector3.new(2, 10, 2)
		tower.Position = Vector3.new(
			(i == 1 or i == 2) and -3 or 3,
			5,
			(i == 1 or i == 3) and -3 or 3
		)
		tower.BrickColor = BrickColor.new("Light stone grey")
		tower.Material = Enum.Material.Concrete
		tower.Anchored = true
		tower.CanCollide = true
		tower.Parent = castle
	end
	
	return castle
end

-- Функция создания модели города
local function createCityModel()
	local city = Instance.new("Part")
	city.Name = "City"
	city.Size = Vector3.new(12, 6, 12)
	city.Position = Vector3.new(0, 3, 0)
	city.BrickColor = BrickColor.new("Medium stone grey")
	city.Material = Enum.Material.Concrete
	city.Anchored = true
	city.CanCollide = true
	
	-- Небоскребы
	for i = 1, 6 do
		local building = Instance.new("Part")
		building.Name = "Building" .. i
		building.Size = Vector3.new(1.5, math.random(8, 15), 1.5)
		building.Position = Vector3.new(
			math.random(-4, 4),
			building.Size.Y / 2,
			math.random(-4, 4)
		)
		building.BrickColor = BrickColor.new("Really blue")
		building.Material = Enum.Material.Glass
		building.Anchored = true
		building.CanCollide = true
		building.Parent = city
	end
	
	return city
end

-- Создаем модели в ReplicatedStorage для использования
local modelFolder = Instance.new("Folder")
modelFolder.Name = "ClickerModels"
modelFolder.Parent = ReplicatedStorage

-- Создаем все модели
local treeModel = createTreeModel()
treeModel.Parent = modelFolder

local rockModel = createRockModel()
rockModel.Parent = modelFolder

local houseModel = createHouseModel()
houseModel.Parent = modelFolder

local castleModel = createCastleModel()
castleModel.Parent = modelFolder

local cityModel = createCityModel()
cityModel.Parent = modelFolder

print("Clicker models created!")

-- Возвращаем функцию для require
return function()
	print("ModelCreator module loaded")
end
