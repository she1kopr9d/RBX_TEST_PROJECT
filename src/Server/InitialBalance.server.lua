local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ClickerData = require(ReplicatedStorage.ClickerData)
local PlayerDataManager = require(ReplicatedStorage.PlayerDataManager)

-- Функция для установки начального баланса
local function setInitialBalance(player)
	wait(3) -- Ждем загрузки всех скриптов
	
	-- Устанавливаем начальный баланс через менеджер
	local data = PlayerDataManager.getPlayerData(player.UserId)
	if data.money < 100 then
		PlayerDataManager.addMoney(player.UserId, 100 - data.money)
	end
	
	-- Отправляем данные клиенту
	local RemoteEvents = ReplicatedStorage:FindFirstChild("RemoteEvents")
	if RemoteEvents then
		local UpdateDataEvent = RemoteEvents:FindFirstChild("UpdateDataEvent")
		if UpdateDataEvent then
			local currentData = PlayerDataManager.getPlayerData(player.UserId)
			UpdateDataEvent:FireClient(player, currentData)
			print("Set initial balance for " .. player.Name .. ": $" .. currentData.money)
		end
	end
end

-- Устанавливаем начальный баланс для всех игроков
Players.PlayerAdded:Connect(function(player)
	setInitialBalance(player)
end)

-- Устанавливаем баланс для уже подключенных игроков
for _, player in pairs(Players:GetPlayers()) do
	setInitialBalance(player)
end

print("Initial Balance script loaded! All players will start with $100")

-- Возвращаем функцию для require
return function()
	print("InitialBalance module loaded")
end
