local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

-- Функция создания спавн-точки
local function createSpawnPoint()
	local spawnPart = Instance.new("Part")
	spawnPart.Name = "SpawnPoint"
	spawnPart.Size = Vector3.new(10, 1, 10)
	spawnPart.Position = Vector3.new(0, 0, 0)
	spawnPart.BrickColor = BrickColor.new("Bright blue")
	spawnPart.Material = Enum.Material.Neon
	spawnPart.Anchored = true
	spawnPart.CanCollide = true
	spawnPart.Transparency = 0.5
	spawnPart.Parent = Workspace
	
	-- Добавляем текст
	local spawnText = Instance.new("TextLabel")
	spawnText.Name = "SpawnText"
	spawnText.Size = UDim2.new(1, 0, 0.5, 0)
	spawnText.Position = UDim2.new(0, 0, 0, 0)
	spawnText.BackgroundTransparency = 1
	spawnText.Text = "ДОБРО ПОЖАЛОВАТЬ!"
	spawnText.TextColor3 = Color3.fromRGB(255, 255, 255)
	spawnText.TextScaled = true
	spawnText.Font = Enum.Font.GothamBold
	spawnText.Parent = spawnPart
	
	-- Создаем BillboardGui для отображения текста в 3D
	local billboardGui = Instance.new("BillboardGui")
	billboardGui.Name = "SpawnBillboard"
	billboardGui.Size = UDim2.new(0, 200, 0, 50)
	billboardGui.StudsOffset = Vector3.new(0, 5, 0)
	billboardGui.Adornee = spawnPart
	billboardGui.Parent = spawnPart
	
	local billboardText = Instance.new("TextLabel")
	billboardText.Name = "BillboardText"
	billboardText.Size = UDim2.new(1, 0, 1, 0)
	billboardText.BackgroundTransparency = 1
	billboardText.Text = "КЛИКЕР ИГРА"
	billboardText.TextColor3 = Color3.fromRGB(255, 255, 255)
	billboardText.TextScaled = true
	billboardText.Font = Enum.Font.GothamBold
	billboardText.Parent = billboardGui
	
	return spawnPart
end

-- Создаем спавн-точку
local spawnPoint = createSpawnPoint()

-- Функция настройки игрока при спавне
local function setupPlayer(player)
	-- Устанавливаем позицию игрока
	player.CharacterAdded:Connect(function(character)
		local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
		humanoidRootPart.CFrame = CFrame.new(0, 5, 0)
		
		-- Настраиваем камеру
		local playerGui = player:WaitForChild("PlayerGui")
		local camera = Workspace.CurrentCamera
		if camera then
			camera.CameraType = Enum.CameraType.Custom
			camera.CameraSubject = character:WaitForChild("Humanoid")
		end
	end)
end

-- Обработчик присоединения игрока
Players.PlayerAdded:Connect(function(player)
	setupPlayer(player)
	
	-- Если у игрока уже есть персонаж, настраиваем его
	if player.Character then
		local humanoidRootPart = player.Character:FindFirstChild("HumanoidRootPart")
		if humanoidRootPart then
			humanoidRootPart.CFrame = CFrame.new(0, 5, 0)
		end
	end
end)

-- Создаем декоративные элементы вокруг спавна
local function createSpawnDecorations()
	-- Создаем кольцо цветов вокруг спавна
	for i = 1, 8 do
		local angle = (i - 1) * (2 * math.pi / 8)
		local radius = 15
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius
		
		local flower = Instance.new("Part")
		flower.Name = "SpawnFlower" .. i
		flower.Size = Vector3.new(0.5, 1, 0.5)
		flower.Position = Vector3.new(x, 0.5, z)
		flower.BrickColor = BrickColor.new("Hot pink")
		flower.Material = Enum.Material.Plastic
		flower.Anchored = true
		flower.CanCollide = false
		flower.Parent = Workspace
		
		-- Лепестки
		local petals = Instance.new("Part")
		petals.Name = "Petals"
		petals.Shape = Enum.PartType.Ball
		petals.Size = Vector3.new(1, 0.5, 1)
		petals.Position = Vector3.new(x, 1.25, z)
		petals.BrickColor = BrickColor.new("Hot pink")
		petals.Material = Enum.Material.Plastic
		petals.Anchored = true
		petals.CanCollide = false
		petals.Parent = flower
	end
	
	-- Создаем декоративные столбы
	for i = 1, 4 do
		local angle = (i - 1) * (2 * math.pi / 4)
		local radius = 25
		local x = math.cos(angle) * radius
		local z = math.sin(angle) * radius
		
		local pillar = Instance.new("Part")
		pillar.Name = "SpawnPillar" .. i
		pillar.Size = Vector3.new(2, 8, 2)
		pillar.Position = Vector3.new(x, 4, z)
		pillar.BrickColor = BrickColor.new("Bright yellow")
		pillar.Material = Enum.Material.Neon
		pillar.Anchored = true
		pillar.CanCollide = true
		pillar.Parent = Workspace
		
		-- Огни на столбах
		local light = Instance.new("PointLight")
		light.Name = "PillarLight"
		light.Color = Color3.fromRGB(255, 255, 100)
		light.Range = 15
		light.Brightness = 2
		light.Parent = pillar
	end
end

-- Создаем декорации
createSpawnDecorations()

print("Player spawner setup complete!")

-- Возвращаем функцию для require
return function()
	print("PlayerSpawner module loaded")
end
