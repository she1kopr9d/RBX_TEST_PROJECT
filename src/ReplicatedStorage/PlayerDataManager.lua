local PlayerDataManager = {}

-- Централизованное хранилище данных игроков
local playerData = {}

-- Функция получения данных игрока
function PlayerDataManager.getPlayerData(userId)
	if not playerData[userId] then
		playerData[userId] = {
			money = 100,
			clickPower = 1,
			ownedModels = {},
			totalIncome = 0
		}
	end
	return playerData[userId]
end

-- Функция установки данных игрока
function PlayerDataManager.setPlayerData(userId, data)
	playerData[userId] = data
end

-- Функция удаления данных игрока
function PlayerDataManager.removePlayerData(userId)
	playerData[userId] = nil
end

-- Функция добавления денег
function PlayerDataManager.addMoney(userId, amount)
	local data = PlayerDataManager.getPlayerData(userId)
	data.money = data.money + amount
	return data.money
end

-- Функция удаления денег
function PlayerDataManager.removeMoney(userId, amount)
	local data = PlayerDataManager.getPlayerData(userId)
	if data.money >= amount then
		data.money = data.money - amount
		return true
	end
	return false
end

-- Функция добавления модели
function PlayerDataManager.addModel(userId, modelName, count)
	local data = PlayerDataManager.getPlayerData(userId)
	data.ownedModels[modelName] = (data.ownedModels[modelName] or 0) + count
end

-- Функция расчета дохода
function PlayerDataManager.calculateIncome(userId, models)
	local data = PlayerDataManager.getPlayerData(userId)
	local totalIncome = 0
	
	for modelName, count in pairs(data.ownedModels) do
		for _, model in pairs(models) do
			if model.model == modelName then
				totalIncome = totalIncome + (model.income * count)
				break
			end
		end
	end
	
	data.totalIncome = totalIncome
	return totalIncome
end

return PlayerDataManager
