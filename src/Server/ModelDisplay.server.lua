local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local Models = require(ReplicatedStorage.Models)

-- Создаем папку для моделей игроков в Workspace
local playerModelsFolder = Instance.new("Folder")
playerModelsFolder.Name = "PlayerModels"
playerModelsFolder.Parent = Workspace

-- Хранилище моделей игроков
local playerModels = {}

-- Функция создания модели в мире
local function createModelInWorld(modelName, position)
	local modelFolder = ReplicatedStorage:FindFirstChild("ClickerModels")
	if not modelFolder then return nil end
	
	local modelTemplate = modelFolder:FindFirstChild(modelName)
	if not modelTemplate then return nil end
	
	-- Клонируем модель
	local newModel = modelTemplate:Clone()
	newModel.Parent = playerModelsFolder
	
	-- Устанавливаем позицию
	newModel:PivotTo(CFrame.new(position))
	
	return newModel
end

-- Функция обновления моделей игрока
local function updatePlayerModels(player, playerData)
	local userId = player.UserId
	
	-- Удаляем старые модели игрока
	if playerModels[userId] then
		for _, model in pairs(playerModels[userId]) do
			if model and model.Parent then
				model:Destroy()
			end
		end
	end
	
	playerModels[userId] = {}
	
	-- Создаем новые модели
	local xOffset = 0
	for modelName, count in pairs(playerData.ownedModels) do
		for i = 1, count do
			local position = Vector3.new(xOffset, 0, 0)
			local model = createModelInWorld(modelName, position)
			
			if model then
				table.insert(playerModels[userId], model)
				xOffset = xOffset + 15 -- Расстояние между моделями
			end
		end
	end
end

-- Подключаемся к событию обновления данных
local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
local UpdateDataEvent = RemoteEvents:WaitForChild("UpdateDataEvent")

-- Обработчик обновления данных игрока
UpdateDataEvent.OnServerEvent:Connect(function(player, playerData)
	updatePlayerModels(player, playerData)
end)

-- Когда игрок покидает игру, удаляем его модели
Players.PlayerRemoving:Connect(function(player)
	local userId = player.UserId
	if playerModels[userId] then
		for _, model in pairs(playerModels[userId]) do
			if model and model.Parent then
				model:Destroy()
			end
		end
		playerModels[userId] = nil
	end
end)

print("Model Display system started!")

-- Возвращаем функцию для require
return function()
	print("ModelDisplay module loaded")
end
