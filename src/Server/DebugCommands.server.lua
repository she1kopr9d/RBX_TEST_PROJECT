local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local PlayerDataManager = require(ReplicatedStorage.PlayerDataManager)

-- Функция для получения данных игрока
local function getPlayerData(player)
	return PlayerDataManager.getPlayerData(player.UserId)
end

-- Функция для установки баланса
local function setBalance(player, amount)
	PlayerDataManager.addMoney(player.UserId, amount - PlayerDataManager.getPlayerData(player.UserId).money)
	print("Set balance for " .. player.Name .. " to $" .. amount)
	
	-- Отправляем обновленные данные клиенту
	local RemoteEvents = ReplicatedStorage:FindFirstChild("RemoteEvents")
	if RemoteEvents then
		local UpdateDataEvent = RemoteEvents:FindFirstChild("UpdateDataEvent")
		if UpdateDataEvent then
			local data = PlayerDataManager.getPlayerData(player.UserId)
			UpdateDataEvent:FireClient(player, data)
		end
	end
end

-- Функция для показа баланса
local function showBalance(player)
	local data = getPlayerData(player)
	print("Balance for " .. player.Name .. ": $" .. data.money)
	
	-- Отправляем сообщение в чат
	player:SendMessage("Ваш баланс: $" .. data.money)
end

-- Обработчик команд
local function onChatted(player, message)
	local lowerMessage = message:lower()
	
	if lowerMessage == "/balance" then
		showBalance(player)
	elseif lowerMessage:sub(1, 8) == "/setmoney" then
		local amount = tonumber(lowerMessage:sub(10))
		if amount then
			setBalance(player, amount)
			player:SendMessage("Баланс установлен: $" .. amount)
		else
			player:SendMessage("Использование: /setmoney [количество]")
		end
	elseif lowerMessage == "/money100" then
		setBalance(player, 100)
		player:SendMessage("Баланс установлен: $100")
	elseif lowerMessage == "/money1000" then
		setBalance(player, 1000)
		player:SendMessage("Баланс установлен: $1000")
	elseif lowerMessage == "/money10000" then
		setBalance(player, 10000)
		player:SendMessage("Баланс установлен: $10000")
	end
end

-- Подключаем обработчик чата
Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(message)
		onChatted(player, message)
	end)
	
	-- Показываем доступные команды
	wait(2)
	player:SendMessage("Доступные команды:")
	player:SendMessage("/balance - показать баланс")
	player:SendMessage("/money100 - установить $100")
	player:SendMessage("/money1000 - установить $1000")
	player:SendMessage("/money10000 - установить $10000")
	player:SendMessage("/setmoney [количество] - установить произвольную сумму")
end)

print("Debug Commands loaded! Available commands: /balance, /money100, /money1000, /money10000, /setmoney")

-- Возвращаем функцию для require
return function()
	print("DebugCommands module loaded")
end
