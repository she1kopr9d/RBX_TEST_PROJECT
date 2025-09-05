local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local Models = require(ReplicatedStorage.Models)
local ClickerData = require(ReplicatedStorage.ClickerData)
local PlayerDataManager = require(ReplicatedStorage.PlayerDataManager)

-- Создаем RemoteEvents
local RemoteEvents = Instance.new("Folder")
RemoteEvents.Name = "RemoteEvents"
RemoteEvents.Parent = ReplicatedStorage

local ClickEvent = Instance.new("RemoteEvent")
ClickEvent.Name = "ClickEvent"
ClickEvent.Parent = RemoteEvents

local BuyModelEvent = Instance.new("RemoteEvent")
BuyModelEvent.Name = "BuyModelEvent"
BuyModelEvent.Parent = RemoteEvents

local UpdateDataEvent = Instance.new("RemoteEvent")
UpdateDataEvent.Name = "UpdateDataEvent"
UpdateDataEvent.Parent = RemoteEvents

-- DataStore для сохранения данных
local playerDataStore = DataStoreService:GetDataStore("ClickerData")

-- Функция загрузки данных игрока
local function loadPlayerData(player)
	local success, data = pcall(function()
		return playerDataStore:GetAsync(player.UserId)
	end)
	
	if success and data then
		PlayerDataManager.setPlayerData(player.UserId, data)
		print("Loaded saved data for " .. player.Name .. ": $" .. data.money)
	else
		local newData = ClickerData.createPlayerData()
		PlayerDataManager.setPlayerData(player.UserId, newData)
		print("Created new data for " .. player.Name .. ": $" .. newData.money)
	end
	
	-- Отправляем данные клиенту
	local currentData = PlayerDataManager.getPlayerData(player.UserId)
	UpdateDataEvent:FireClient(player, currentData)
	print("Sent data to " .. player.Name .. ": $" .. currentData.money)
end

-- Функция сохранения данных игрока
local function savePlayerData(player)
	local data = PlayerDataManager.getPlayerData(player.UserId)
	local success, err = pcall(function()
		playerDataStore:SetAsync(player.UserId, data)
	end)
	
	if not success then
		warn("Failed to save data for player " .. player.Name .. ": " .. err)
	end
end

-- Обработка клика
ClickEvent.OnServerEvent:Connect(function(player)
	local userId = player.UserId
	local data = PlayerDataManager.getPlayerData(userId)
	
	-- Добавляем деньги за клик
	PlayerDataManager.addMoney(userId, data.clickPower)
	
	-- Отправляем обновленные данные клиенту
	local updatedData = PlayerDataManager.getPlayerData(userId)
	UpdateDataEvent:FireClient(player, updatedData)
	print("Click: " .. player.Name .. " earned $" .. data.clickPower .. ", total: $" .. updatedData.money)
end)

-- Обработка покупки модели
BuyModelEvent.OnServerEvent:Connect(function(player, modelName)
	local userId = player.UserId
	local data = PlayerDataManager.getPlayerData(userId)
	
	print("Purchase attempt: " .. player.Name .. " trying to buy " .. modelName .. " with $" .. data.money)
	
	-- Находим модель
	local targetModel = nil
	for _, model in pairs(Models.CLICKER_MODELS) do
		if model.model == modelName then
			targetModel = model
			break
		end
	end
	
	if not targetModel then 
		print("Model not found: " .. modelName)
		return 
	end
	
	print("Model found: " .. targetModel.name .. " for $" .. targetModel.price)
	
	-- Проверяем, достаточно ли денег
	if PlayerDataManager.removeMoney(userId, targetModel.price) then
		-- Добавляем модель
		PlayerDataManager.addModel(userId, modelName, 1)
		
		-- Пересчитываем доход
		PlayerDataManager.calculateIncome(userId, Models.CLICKER_MODELS)
		
		-- Отправляем обновленные данные клиенту
		local updatedData = PlayerDataManager.getPlayerData(userId)
		UpdateDataEvent:FireClient(player, updatedData)
		
		print("Purchase successful: " .. player.Name .. " bought " .. targetModel.name .. " for $" .. targetModel.price .. ", remaining: $" .. updatedData.money)
	else
		print("Purchase failed: " .. player.Name .. " doesn't have enough money ($" .. data.money .. " < $" .. targetModel.price .. ")")
	end
end)

-- Когда игрок присоединяется
Players.PlayerAdded:Connect(function(player)
	loadPlayerData(player)
	
	-- Запускаем автоматический доход
	spawn(function()
		while player and player.Parent do
			wait(1) -- Каждую секунду
			
			local data = PlayerDataManager.getPlayerData(player.UserId)
			if data then
				local income = PlayerDataManager.calculateIncome(player.UserId, Models.CLICKER_MODELS)
				if income > 0 then
					PlayerDataManager.addMoney(player.UserId, income)
					local updatedData = PlayerDataManager.getPlayerData(player.UserId)
					UpdateDataEvent:FireClient(player, updatedData)
				end
			end
		end
	end)
end)

-- Когда игрок покидает игру
Players.PlayerRemoving:Connect(function(player)
	local data = PlayerDataManager.getPlayerData(player.UserId)
	if data then
		savePlayerData(player)
		PlayerDataManager.removePlayerData(player.UserId)
	end
end)

-- Автосохранение каждые 30 секунд
spawn(function()
	while true do
		wait(30)
		for _, player in pairs(Players:GetPlayers()) do
			local data = PlayerDataManager.getPlayerData(player.UserId)
			if data then
				savePlayerData(player)
			end
		end
	end
end)

print("Clicker Server started!")

-- Возвращаем функцию для require
return function()
	print("ClickerServer module loaded")
end
