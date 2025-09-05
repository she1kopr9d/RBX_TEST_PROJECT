local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ClickerData = require(ReplicatedStorage.ClickerData)

-- Функция для принудительной установки баланса
local function forceSetBalance(player, amount)
	local userId = player.UserId
	
	-- Создаем новые данные с нужным балансом
	local newData = ClickerData.createPlayerData()
	newData.money = amount
	
	-- Сохраняем в DataStore
	local DataStoreService = game:GetService("DataStoreService")
	local playerDataStore = DataStoreService:GetDataStore("ClickerData")
	
	local success, err = pcall(function()
		playerDataStore:SetAsync(userId, newData)
	end)
	
	if success then
		print("Forced balance for " .. player.Name .. ": $" .. amount)
		
		-- Отправляем данные клиенту
		local RemoteEvents = ReplicatedStorage:WaitForChild("RemoteEvents")
		local UpdateDataEvent = RemoteEvents:WaitForChild("UpdateDataEvent")
		UpdateDataEvent:FireClient(player, newData)
	else
		warn("Failed to force balance for " .. player.Name .. ": " .. err)
	end
end

-- Команда для администраторов
local function onChatted(player, message)
	if message:lower() == "/balance" then
		forceSetBalance(player, 100)
	end
end

-- Подключаем обработчик чата
Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(message)
		onChatted(player, message)
	end)
end)

-- Принудительно устанавливаем баланс для всех игроков при загрузке
Players.PlayerAdded:Connect(function(player)
	wait(3) -- Ждем загрузки
	forceSetBalance(player, 100)
end)

print("Force Balance script loaded! Use /balance command to reset balance to $100")

-- Возвращаем функцию для require
return function()
	print("ForceBalance module loaded")
end
